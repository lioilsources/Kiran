// Campaign balance probe for Kiran 3.15: flies every campaign node (and the
// endless sectors 0-19) headless with fixed bot behaviours and loadouts, and
// writes raw CSVs for the balance report:
//
//   BAL_OUT=build/balance/raw flutter test test/balance/balance_stats_test.dart
//
// Without BAL_OUT the test is skipped, so the plain suite stays fast.
// BAL_NODES=0,4 flies only those nodes, BAL_ENDLESS=0 leaves endless out.
//
// It needs TyrianGame.botInput and changes nothing else in lib/. The ship is kept alive by refilling its hull
// every frame (damage taken is measured first), so each run plays the node to
// its end and the numbers describe the node, not one lucky attempt.
//
// Outputs (in BAL_OUT):
//   raw_fleets_code.csv  fleets as authored (code): counts, HP, timing, weapons
//   raw_nodes_code.csv   per node: sector bonus, credit on offer, objectives
//   raw_loadouts.csv     loadouts (a) stock, (b) greedy shop at 100 % / 70 %
//                        kills, (c) max; DPS from the game's own formulas
//   raw_runs.csv         per run summary (measured)
//   raw_fleet_runs.csv   per run per fleet (measured)
//   raw_prices.csv       upgrade price ladders (code)
import 'dart:io';
import 'dart:math';

import 'package:flame/game.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/entities/collectable.dart';
import 'package:tyrian_mobile/entities/hostile.dart';
import 'package:tyrian_mobile/entities/projectile.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/challenge.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/services/audio_log.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_tracker.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/device.dart';
import 'package:tyrian_mobile/systems/fire_pattern.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';

/// A ship loadout: tier -1 = empty slot.
class Lo {
  final int ft, fl, lt, ll, rt, rl, gl, unlock;

  /// Steps of hull and shield bought in the ComCenter.
  final int hs, ss;
  const Lo(
    this.ft,
    this.fl,
    this.lt,
    this.ll,
    this.rt,
    this.rl,
    this.gl,
    this.unlock, [
    this.hs = 0,
    this.ss = 0,
  ]);
  Lo copy({
    int? ft,
    int? fl,
    int? lt,
    int? ll,
    int? rt,
    int? rl,
    int? gl,
    int? unlock,
    int? hs,
    int? ss,
  }) => Lo(
    ft ?? this.ft,
    fl ?? this.fl,
    lt ?? this.lt,
    ll ?? this.ll,
    rt ?? this.rt,
    rl ?? this.rl,
    gl ?? this.gl,
    unlock ?? this.unlock,
    hs ?? this.hs,
    ss ?? this.ss,
  );
  String get key => '$ft.$fl|$lt.$ll|$rt.$rl|g$gl';
  String get label {
    String g(int t, int l, List<DevType> c) => t < 0 ? '-' : '${c[t].name} $l';
    return 'F:${g(ft, fl, DevType.frontWeapons)} L:${g(lt, ll, DevType.sideWeapons)} '
        'R:${g(rt, rl, DevType.sideWeapons)} G:$gl H:$hs S:$ss';
  }
}

/// Per-hostile bookkeeping during a run.
class HRec {
  final int fleet;
  final int hpMax;
  final double tSpawn;
  final bool boss, part;
  double? tVis0, tVis1;
  double? tGone;
  int hpPrev;
  bool killed = false;
  double dmg = 0;
  HRec(this.fleet, this.hpMax, this.tSpawn, this.boss, this.part)
    : hpPrev = hpMax;
}

String _csv(List<Object?> row) => row
    .map((e) {
      if (e == null) return '';
      if (e is double) return e.isFinite ? e.toStringAsFixed(3) : '';
      final s = '$e';
      return s.contains(',') || s.contains('"')
          ? '"${s.replaceAll('"', '""')}"'
          : s;
    })
    .join(',');

double _median(List<double> xs) {
  if (xs.isEmpty) return double.nan;
  final s = [...xs]..sort();
  return s.length.isOdd
      ? s[s.length ~/ 2]
      : (s[s.length ~/ 2 - 1] + s[s.length ~/ 2]) / 2;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  audioBackendAvailable = false;

  testWidgets(
    'balance stats',
    (tester) async {
      platform.mobileOverride = true;
      platform.mobileLandscape = false;
      PadSettings.scheme = PadScheme.classic;
      addTearDown(() => platform.mobileOverride = null);
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 2;

      final outDir = Directory(
        Platform.environment['BAL_OUT'] ?? 'build/balance',
      );
      outDir.createSync(recursive: true);
      final only =
          Platform.environment['BAL_NODES']; // e.g. "0,4" for a quick run
      final nodes = only == null
          ? List.generate(Campaign.nodeCount, (i) => i)
          : only.split(',').map(int.parse).toList();
      final doEndless = Platform.environment['BAL_ENDLESS'] != '0';

      final game = TyrianGame();
      var action = (dx: 0.0, dy: 0.0, fire: false);
      await tester.runAsync(() async {
        game.onGameResize(Vector2(400, 800));
        await game.load(); // ignore: invalid_use_of_internal_member
        game.mount(); // ignore: invalid_use_of_internal_member
        await game.ready();
        game.botInput = () => action;
        expect(game.sigilsEnabled, isFalse);
        expect(game.duelEnabled, isFalse);

        final mods = ModsState.instance;
        Vessel v() => game.vessel;
        mods.reset();
        for (final r in v().racks.values) {
          r.fitted.clear();
        }
        v().setHull(HullSpec.falcon);

        final w = config.gameWidth;
        double h() => config.gameHeight;
        stdout.writeln('BAL field=${w}x${h()} out=${outDir.path}');

        // ── Prices (code) ──
        final priceTab = <String, List<int>>{};
        for (final t in [
          ...DevType.frontWeapons,
          ...DevType.sideWeapons,
          DevType.generatorBasic,
        ]) {
          final d = Device.fromType(t, WeaponSlot.frontGun);
          final ps = <int>[d.price];
          for (var l = 0; l < Device.maxLevel; l++) {
            d.upgrade();
            ps.add(d.price);
          }
          priceTab['${t == DevType.generatorBasic ? 'G' : (DevType.frontWeapons.contains(t) ? 'F' : 'S')}:${t.name}'] =
              ps;
        }
        {
          final f = File('${outDir.path}/raw_prices.csv').openWrite();
          f.writeln(_csv(['item', ...List.generate(26, (l) => 'L$l')]));
          priceTab.forEach((k, ps) => f.writeln(_csv([k, ...ps])));
          await f.close();
        }
        int upPrice(DevType t, int level) {
          final k =
              '${t == DevType.generatorBasic ? 'G' : (DevType.frontWeapons.contains(t) ? 'F' : 'S')}:${t.name}';
          return priceTab[k]![level];
        }

        // ── Loadouts and DPS (code) ──
        void applyLo(Lo lo) {
          v().newGame(returnMods: false);
          final slots = [
            (WeaponSlot.frontGun, lo.ft, lo.fl, DevType.frontWeapons),
            (WeaponSlot.leftGun, lo.lt, lo.ll, DevType.sideWeapons),
            (WeaponSlot.rightGun, lo.rt, lo.rl, DevType.sideWeapons),
          ];
          for (final (s, t, l, cat) in slots) {
            if (t < 0) {
              v().removeWeapon(s);
              continue;
            }
            final d = v().equipWeapon(cat[t], s);
            for (var i = 0; i < l; i++) {
              d.upgrade();
            }
          }
          final g = v().getDevice(WeaponSlot.generator)!;
          for (var i = 0; i < lo.gl; i++) {
            g.upgrade();
          }
          for (var i = 0; i < lo.hs; i++) {
            v().upgradeDefence(Defence.hull);
          }
          for (var i = 0; i < lo.ss; i++) {
            v().upgradeDefence(Defence.shield);
          }
          v().nextWeaponLevel = lo.unlock;
          v().resetVessel();
        }

        // How much the greedy shop minds its defence (Prompts/45 §F): 1 puts a
        // tenth of hull and shield level with a tenth of the DPS, 0 buys guns
        // only, and the difference is what defence costs them.
        final defWeight =
            double.tryParse(Platform.environment['BAL_DEFENCE'] ?? '') ?? 0.5;
        final buyDefence = defWeight > 0;
        final defLadder = <int>[];
        {
          final d = Vessel()..newGame();
          for (var i = 0; i < Device.maxLevel; i++) {
            defLadder.add(d.defencePrice(Defence.hull));
            d.upgradeDefence(Defence.hull);
          }
        }

        final dpsCache = <String, List<double>>{};
        // [sustained, powered, raw (no power limit), genPerSec, needPerSec, generator's share, 0 since Prompts/45 D]
        List<double> dpsOf(Lo lo) => dpsCache.putIfAbsent(lo.key, () {
          applyLo(lo);
          var raw = 0.0, need = 0.0;
          for (final d in v().devices) {
            if (d.slot == WeaponSlot.generator) continue;
            raw += v().effectiveDps(d);
            final p = v().planFor(d);
            if (p.cooldown > 0) need += p.pwrNeed / p.cooldown;
          }
          return [
            Campaign.sustainedDps(v()),
            Campaign.poweredDps(v()),
            raw,
            v().genPower * config.originalFps,
            need,
            0.0,
          ];
        });

        // What the guns really deal: the game's sustained DPS, less the
        // generator's share. The column stays so old measurements read alike.
        double realDps(Lo lo) => dpsOf(lo)[0] - dpsOf(lo)[5];

        const stock = Lo(0, 0, -1, 0, -1, 0, 0, 0);
        // Max: every tier combination at level 25, generator 25.
        var maxLo = stock;
        for (var ft = 0; ft < 4; ft++) {
          for (var st = -1; st < 4; st++) {
            for (var st2 = -1; st2 < 4; st2++) {
              final lo = Lo(ft, 25, st, 25, st2, 25, 25, 3);
              if (realDps(lo) > realDps(maxLo)) maxLo = lo;
            }
          }
        }
        stdout.writeln('BAL max ${maxLo.label} dps=${dpsOf(maxLo)}');

        // ── Node content (code) ──
        final nodeInfo = <int, Map<String, num>>{};
        {
          final f = File('${outDir.path}/raw_fleets_code.csv').openWrite();
          f.writeln(
            _csv([
              'mode',
              'node',
              'fleet',
              'caption',
              'type',
              'count',
              'hp_each',
              'hp_total',
              'enter_s',
              'trigger_s',
              'spawn_span_s',
              'path_s',
              'on_exit',
              'extra_path',
              'weap_dmg',
              'weap_charge',
              'pattern',
              'shots_per_s_code',
              'bonus',
              'bonus_money',
            ]),
          );
          final fn = File('${outDir.path}/raw_nodes_code.csv').openWrite();
          fn.writeln(
            _csv([
              'node',
              'caption',
              'level',
              'boss',
              'fleets',
              'hostiles',
              'kill_credit',
              'pickup_credit',
              'sector_bonus',
              'structures',
              'structure_hp',
              'req_kills',
              'objectives',
            ]),
          );
          for (var i = 0; i < Campaign.nodeCount; i++) {
            final s = Campaign.buildNodeContent(i);
            var kill = 0, pick = 0, cnt = 0;
            for (final fl in s.fleets) {
              final hp = fl.hpOverride ?? Hostile.getHpMax(fl.hostType);
              kill += hp * fl.count;
              cnt += fl.count;
              if (fl.bonus == CollType.bonusCredit) pick += fl.bonusMoney;
              final pathS = fl.path.nodes.length * config.frameDelay / 1000.0;
              final pat = fl.pattern;
              final perShot = switch (pat) {
                FirePattern.spread => 3.0,
                FirePattern.burst => 3.0,
                _ => 1.0,
              };
              final cad =
                  fl.weapCharge *
                  (pat == FirePattern.volley ? FirePattern.volleyCadence : 1.0);
              f.writeln(
                _csv([
                  'campaign',
                  i,
                  fl.id,
                  fl.caption,
                  fl.hostType.name,
                  fl.count,
                  hp,
                  hp * fl.count,
                  fl.enterTime,
                  fl.triggerInterval,
                  fl.count * fl.triggerInterval,
                  pathS,
                  fl.defaultPathAction.name,
                  fl.extraPath != null ? 1 : 0,
                  fl.weapDamage,
                  fl.weapCharge,
                  fl.weapCharge > 0 ? pat.name : '',
                  fl.weapCharge > 0 ? perShot * config.originalFps / cad : 0,
                  fl.bonus.name,
                  fl.bonusMoney,
                ]),
              );
            }
            var shp = 0;
            for (final st in s.structures) {
              shp += st.hpMax;
            }
            final node = kCampaignNodes[i];
            final req = node.objectives
                .where((o) => o.required && o.kind == ObjectiveKind.killsTotal)
                .map((o) => o.amount)
                .fold(0, max);
            nodeInfo[i] = {
              'kill': kill,
              'pick': pick,
              'bonus': s.sectorBonus,
              'count': cnt,
              'boss': node.bossOrdinal ?? 0,
              'parts': node.bossParts.length,
            };
            fn.writeln(
              _csv([
                i,
                node.caption,
                node.level,
                node.bossOrdinal ?? 0,
                s.fleets.length,
                cnt,
                kill,
                pick,
                s.sectorBonus,
                s.structures.length,
                shp,
                req,
                node.objectives
                    .map(
                      (o) =>
                          '${o.required ? '*' : ''}${o.id}${o.amount > 0 ? o.amount : ''}'
                          '${o.weaponName != null ? '(${o.weaponName})' : ''}',
                    )
                    .join(' '),
              ]),
            );
          }
          await f.close();
          await fn.close();
        }

        // ── Economy: greedy shop per node at 100 % and 70 % kills (code) ──
        double income(int i, double rate) {
          final n = nodeInfo[i]!;
          final ord = n['boss']!.toInt();
          final boss = ord == 0
              ? 0
              : 5000 + 5000 * ord + 500 * n['parts']!.toInt();
          return rate * n['kill']! +
              (rate >= 1 ? n['pick']! : 0) +
              n['bonus']! +
              boss;
        }

        final loads = <String, List<Lo>>{};
        final loadRows = <List<Object?>>[];
        for (final (tag, rate) in [('b100', 1.0), ('b70', 0.7)]) {
          var lo = stock;
          var credit = 0.0;
          // owned[slot][tier] = level (fitted or hangar)
          final owned = [
            <int, int>{0: 0},
            <int, int>{},
            <int, int>{},
          ];
          final list = <Lo>[];
          for (var i = 0; i < Campaign.nodeCount; i++) {
            final before = credit;
            int tierOf(int s) => [lo.ft, lo.lt, lo.rt][s];
            int levelOf(int s) => [lo.fl, lo.ll, lo.rl][s];
            Lo setSlot(Lo base, int s, int t, int l) => switch (s) {
              0 => base.copy(ft: t, fl: l),
              1 => base.copy(lt: t, ll: l),
              _ => base.copy(rt: t, rl: l),
            };
            List<DevType> cat(int s) =>
                s == 0 ? DevType.frontWeapons : DevType.sideWeapons;
            // Candidate actions: (new loadout, cost, apply-owned-bookkeeping)
            List<(Lo, int, void Function())> candidates() {
              final out = <(Lo, int, void Function())>[];
              for (var s = 0; s < 3; s++) {
                final t = tierOf(s), l = levelOf(s);
                if (t >= 0 && l < Device.maxLevel) {
                  out.add((
                    setSlot(lo, s, t, l + 1),
                    upPrice(cat(s)[t], l),
                    () => owned[s][t] = l + 1,
                  ));
                }
                for (var nt = 0; nt <= min(lo.unlock, 3); nt++) {
                  if (nt == t) continue;
                  final have = owned[s][nt];
                  final cost = have != null ? 0 : cat(s)[nt].price;
                  out.add((
                    setSlot(lo, s, nt, have ?? 0),
                    cost,
                    () => owned[s][nt] = have ?? 0,
                  ));
                }
              }
              if (lo.gl < Device.maxLevel) {
                out.add((
                  lo.copy(gl: lo.gl + 1),
                  upPrice(DevType.generatorBasic, lo.gl),
                  () {},
                ));
              }
              if (buyDefence) {
                if (lo.hs < Device.maxLevel) {
                  out.add((lo.copy(hs: lo.hs + 1), defLadder[lo.hs], () {}));
                }
                if (lo.ss < Device.maxLevel) {
                  out.add((lo.copy(ss: lo.ss + 1), defLadder[lo.ss], () {}));
                }
              }
              return out;
            }

            // Hull plus shield, as bought.
            double pool(Lo l) =>
                125 * pow(config.defenceStep, l.hs).toDouble() +
                100 * pow(config.defenceStep, l.ss);

            var reqOk = true;
            void force(
              bool Function(Lo) ok,
              List<(Lo, int, void Function())> Function() opts,
            ) {
              if (ok(lo)) return;
              final o = opts().where((c) => ok(c.$1) && c.$2 <= credit).toList()
                ..sort((a, b) => a.$2.compareTo(b.$2));
              if (o.isEmpty) {
                reqOk = false;
                return;
              }
              credit -= o.first.$2;
              o.first.$3();
              lo = o.first.$1;
            }

            // Required shopping tasks of the node, first.
            if (i == 2) force((l) => l.lt >= 0 || l.rt >= 0, candidates);
            if (i == 6) force((l) => l.ft == 1, candidates);
            if (i == 11) force((l) => l.lt == 2 || l.rt == 2, candidates);
            if (i == 8) {
              while (lo.gl < 3 && reqOk) {
                force((l) => l.gl >= lo.gl + 1, candidates);
              }
            }
            // Greedy: best gain per credit until nothing affordable helps. A
            // gun's gain is its share of the DPS, a defence step's its share
            // of hull and shield: a fight is won by the product of the two.
            for (var guard = 0; guard < 400; guard++) {
              final cur = realDps(lo);
              (Lo, int, void Function())? best;
              var bestScore = 0.0;
              for (final c in candidates()) {
                if (c.$2 > credit) continue;
                final gain =
                    (realDps(c.$1) - cur) / cur +
                    defWeight * (pool(c.$1) / pool(lo) - 1);
                if (gain <= 1e-9) continue;
                final score = gain / max(c.$2, 1);
                if (score > bestScore) {
                  bestScore = score;
                  best = c;
                }
              }
              if (best == null) break;
              credit -= best.$2;
              best.$3();
              lo = best.$1;
            }
            // Keep the owned map honest for the fitted guns.
            for (var s = 0; s < 3; s++) {
              if (tierOf(s) >= 0) owned[s][tierOf(s)] = levelOf(s);
            }
            list.add(lo);
            final d = dpsOf(lo);
            loadRows.add([
              tag,
              i,
              lo.label,
              lo.ft,
              lo.fl,
              lo.lt,
              lo.ll,
              lo.rt,
              lo.rl,
              lo.gl,
              lo.unlock,
              before,
              before - credit,
              credit,
              reqOk ? 1 : 0,
              d[0],
              d[1],
              d[2],
              d[3],
              d[4],
              d[5],
              income(i, rate),
            ]);
            credit += income(i, rate);
            // Boss unlocks the next tier for the following nodes.
            final ord = kCampaignNodes[i].bossOrdinal;
            // Boss 1 leaves a Vulcan Cannon in the hangar (Prompts/45 §C).
            if (ord == 1) owned[0][1] ??= 0;
            // Boss 2 a Star Gun for the left side.
            if (ord == 2) owned[1][2] ??= 0;
            if (ord != null)
              lo = lo.copy(
                unlock: max(lo.unlock, Campaign.tierForBossOrdinal(ord)),
              );
          }
          loads[tag] = list;
        }
        for (var i = 0; i < Campaign.nodeCount; i++) {
          for (final (tag, lo) in [('a', stock), ('c', maxLo)]) {
            final d = dpsOf(lo);
            loadRows.add([
              tag,
              i,
              lo.label,
              lo.ft,
              lo.fl,
              lo.lt,
              lo.ll,
              lo.rt,
              lo.rl,
              lo.gl,
              lo.unlock,
              null,
              null,
              null,
              1,
              d[0],
              d[1],
              d[2],
              d[3],
              d[4],
              d[5],
              null,
            ]);
          }
        }
        {
          final f = File('${outDir.path}/raw_loadouts.csv').openWrite();
          f.writeln(
            _csv([
              'scen',
              'node',
              'label',
              'ft',
              'fl',
              'lt',
              'll',
              'rt',
              'rl',
              'gl',
              'unlock',
              'credit_before',
              'spent',
              'credit_after',
              'req_ok',
              'dps_sustained',
              'dps_powered',
              'dps_raw',
              'gen_per_s',
              'need_per_s',
              'gen_phantom_dps',
              'income_after',
            ]),
          );
          for (final r in loadRows) {
            f.writeln(_csv(r));
          }
          await f.close();
        }

        // ── Runs (measured) ──
        final runsF = File('${outDir.path}/raw_runs.csv').openWrite();
        runsF.writeln(
          _csv([
            'mode',
            'node',
            'scen',
            'bot',
            'dps_sustained',
            'duration_s',
            'done',
            'capped',
            'deaths',
            'spawned',
            'kills',
            'escaped',
            'credit_gain',
            'dmg_dealt',
            'combat_s',
            'idle_gaps_s',
            'max_gap_s',
            'enemy_shots',
            'enemy_shot_dmg',
            'dmg_taken',
            'taken_peak5',
            'potential_peak5',
            'hp_max',
            'shield_max',
            'boss_hp',
            'boss_core_hp',
            'boss_t_spawn',
            'boss_ttk',
            'boss_shots',
            'boss_shot_dmg',
            'boss_dmg_taken',
            'req_met',
            'req_detail',
            'sector_s',
            'pod_hp_left_pct',
            'boss_core_hp_left_pct',
            'hp_start',
            'shield_start',
            'regen_start',
          ]),
        );
        final fleetF = File('${outDir.path}/raw_fleet_runs.csv').openWrite();
        fleetF.writeln(
          _csv([
            'mode',
            'node',
            'scen',
            'bot',
            'fleet',
            'type',
            'boss',
            'spawned',
            'kills',
            'escaped',
            'parts_with_core',
            'hp_total',
            't_spawn0',
            't_vis0',
            't_vis1',
            'window_s',
            'enemy_vis_med',
            'enemy_vis_min',
            'need_enemy_max',
            'need_enemy_med',
            'dmg_dealt',
            'shots',
            'shot_dmg',
            'stays',
          ]),
        );

        final shotMark = Expando<bool>();

        // What earlier missions' pickups made of the ship, per loadout line, as
        // factors on hull, shield and recharge. The aiming bot's haul counts.
        final carried = <String, List<double>>{
          for (final t in ['b70', 'b100']) t: [1, 1, 1],
        };
        Future<void> run(
          String mode,
          int idx,
          String scen,
          Lo lo,
          String bot,
        ) async {
          final campaign = mode == 'campaign';
          action = (dx: 0.0, dy: 0.0, fire: false);
          game.mode = campaign ? GameMode.campaign : GameMode.endless;
          game.resetForNewGame();
          applyLo(lo);
          final had = campaign ? carried[scen] : null;
          if (had != null) {
            v().hpMax = (v().hpMax * had[0]).round();
            v().shieldMax *= had[1];
            v().shieldRegen *= had[2];
            v().resetVessel();
          }
          final hp0 = v().hpMax, sh0 = v().shieldMax, rg0 = v().shieldRegen;
          if (campaign) {
            game.campaignTracker = CampaignTracker();
            game.campaign = CampaignState(
              vessel: v().toSaveMap(),
              challenge: Challenge.normal,
              currentNode: idx,
            );
            game.lastNodeResult = null;
          } else {
            game.campaign = null;
            game.campaignTracker = null;
          }
          game.currentSectorIndex = idx;
          final dps = Campaign.sustainedDps(v());
          game.startGame();
          await Future<void>.delayed(Duration.zero);
          final sector = game.currentSector!;
          final fleets = sector.fleets;
          final recs = Map<Hostile, HRec>.identity();
          final fleetShots = List.filled(fleets.length + 1, 0);
          final fleetShotDmg = List.filled(fleets.length + 1, 0.0);
          final takenSec = <double>[];
          final potSec = <double>[];
          var shots = 0, shotDmg = 0.0, taken = 0.0, deaths = 0;
          var combat = 0.0, gaps = 0.0, maxGap = 0.0, curGap = 0.0;
          var bossShots = 0, bossShotDmg = 0.0, bossTaken = 0.0;
          double? bossSpawn, bossDie;
          var bossHp = 0, bossCore = 0;
          final credit0 = v().credit;
          var prevHp = v().hp, prevShield = v().shield;
          const dt = 1 / 60;
          var n = 0;
          var capped = false;
          var podLogged = false;
          Boss? lastBoss;
          final pac = bot == 'pac';
          final cap = pac ? 400.0 : 600.0;
          double? pacStop;
          while (true) {
            final t = n * dt;
            // Bot
            final vx = v().position.x, vy = v().position.y;
            var tx = bot == 'sway'
                ? w / 2 + 0.35 * w * sin(2 * pi * t / 12)
                : w / 2;
            var gain = 60.0;
            if (bot == 'aim') {
              // Line up under the lowest visible hostile, as a player would.
              Hostile? tgt;
              for (final f in fleets) {
                for (final ho in f.hostiles) {
                  if (ho.isDead || ho.y2 <= 0 || ho.position.y > vy) continue;
                  if (!Hostile.inPlayField(
                    ho.position.x,
                    ho.position.y,
                    ho.size.x,
                    ho.size.y,
                  ))
                    continue;
                  if (tgt == null || ho.y2 > tgt.y2) tgt = ho;
                }
              }
              if (tgt != null) tx = tgt.position.x + tgt.size.x / 2;
              // A shielded boss: the pod is the target, and only the part of it
              // that sticks out of the core's box can be hit (the core takes
              // the shot first).
              for (final f in fleets) {
                for (final ho in f.hostiles) {
                  if (ho is! Boss || ho.isDead || !ho.shielded) continue;
                  for (final pt in ho.parts) {
                    if (pt.isDead || pt.kind != PartKind.shieldPod) continue;
                    if (pt.x2 > ho.x2) {
                      tx = (ho.x2 + pt.x2) / 2;
                    } else if (pt.position.x < ho.position.x) {
                      tx = (pt.position.x + ho.position.x) / 2;
                    } else {
                      tx = pt.position.x + pt.size.x / 2;
                    }
                    if (!podLogged && bossSpawn != null && t > bossSpawn + 20) {
                      podLogged = true;
                      stdout.writeln(
                        'BAL pod core=[${ho.position.x.toStringAsFixed(0)},${ho.x2.toStringAsFixed(0)}]x'
                        '[${ho.position.y.toStringAsFixed(0)},${ho.y2.toStringAsFixed(0)}] '
                        'pod=[${pt.position.x.toStringAsFixed(0)},${pt.x2.toStringAsFixed(0)}]x'
                        '[${pt.position.y.toStringAsFixed(0)},${pt.y2.toStringAsFixed(0)}] hp=${pt.hp} ship=${vx.toStringAsFixed(0)},${vy.toStringAsFixed(0)} tx=${tx.toStringAsFixed(0)} parts=${ho.parts.map((q) => '${q.kind.name}:${q.hp}@${q.position.x.toStringAsFixed(0)},${q.position.y.toStringAsFixed(0)}').join(' ')} mounted=${pt.isMounted}',
                      );
                    }
                  }
                }
              }
              gain = 15;
            }
            final ty = h() * 0.85;
            action = (
              dx: ((tx - vx) / gain).clamp(-1.0, 1.0),
              dy: ((ty - vy) / 60).clamp(-1.0, 1.0),
              fire: !pac,
            );
            game.update(dt);
            await Future<void>.delayed(Duration.zero);
            n++;
            final tn = n * dt;
            if (game.state == GameState.gameOver) {
              deaths++;
              v().hp = v().hpMax;
              v().shield = v().shieldMax;
              game.state = GameState.playing;
            }
            // Damage taken, then keep the ship alive.
            final bossOnly = bossSpawn != null && bossDie == null;
            final dmg =
                max(0, prevHp - v().hp) + max(0.0, prevShield - v().shield);
            taken += dmg;
            if (bossOnly) bossTaken += dmg;
            final sec = tn.floor();
            while (takenSec.length <= sec) {
              takenSec.add(0);
              potSec.add(0);
            }
            takenSec[sec] += dmg;
            v().hp = v().hpMax;
            prevHp = v().hp;
            prevShield = v().shield;

            // Hostiles
            final live = <Hostile>[];
            for (var fi = 0; fi < fleets.length; fi++) {
              for (final ho in fleets[fi].hostiles) {
                live.add(ho);
                final r = recs.putIfAbsent(
                  ho,
                  () => HRec(fi, ho.hpMax, tn, ho is Boss, ho is BossPart),
                );
                if (ho is Boss) lastBoss = ho;
                if (r.boss && bossSpawn == null) {
                  bossSpawn = tn;
                }
                final hpNow = max(0, ho.hp);
                // A path end zeroes hp without a weapon: an escape, not damage.
                final escaping = hpNow == 0 && ho.deathFamily == null;
                if (hpNow < r.hpPrev && !escaping) r.dmg += r.hpPrev - hpNow;
                if (!escaping) r.hpPrev = hpNow;
                if (Hostile.inPlayField(
                  ho.position.x,
                  ho.position.y,
                  ho.size.x,
                  ho.size.y,
                )) {
                  r.tVis0 ??= tn;
                  r.tVis1 = tn;
                }
              }
            }
            final liveSet = Set<Hostile>.identity()..addAll(live);
            for (final e in recs.entries) {
              final r = e.value;
              if (r.tGone != null || liveSet.contains(e.key)) continue;
              r.tGone = tn;
              r.killed = e.key.deathFamily != null;
              if (r.killed) {
                r.dmg += r.hpPrev;
                r.hpPrev = 0;
                if (r.tVis0 != null) r.tVis1 = tn;
              }
              if (r.boss && r.killed) bossDie = tn;
            }
            final anyVis = live.any(
              (ho) => Hostile.inPlayField(
                ho.position.x,
                ho.position.y,
                ho.size.x,
                ho.size.y,
              ),
            );
            if (anyVis) {
              combat += dt;
              if (curGap > 0) {
                if (curGap >= 3) gaps += curGap;
                maxGap = max(maxGap, curGap);
              }
              curGap = 0;
            } else if (fleets.any((f) => !f.started || f.active) &&
                recs.isNotEmpty) {
              curGap += dt;
            }

            // Enemy shots, attributed to the nearest muzzle.
            for (final Projectile p in game.enemyProjectiles) {
              if (shotMark[p] == true) continue;
              shotMark[p] = true;
              shots++;
              shotDmg += p.damage;
              potSec[sec] += p.damage;
              var best = fleets.length; // unknown
              var bd = 120.0;
              for (final ho in live) {
                final d =
                    (ho.position.x + ho.size.x / 2 - p.position.x).abs() +
                    (ho.y2 - p.position.y).abs() * 0.5;
                if (d < bd) {
                  bd = d;
                  best = recs[ho]!.fleet;
                }
              }
              fleetShots[best]++;
              fleetShotDmg[best] += p.damage;
              if (best < fleets.length && fleets[best].bossSpec != null) {
                bossShots++;
                bossShotDmg += p.damage;
              }
            }

            final done = sector.isComplete;
            if (done) {
              // Let the node be graded.
              for (
                var k = 0;
                k < 5 && campaign && game.lastNodeResult == null;
                k++
              ) {
                game.update(dt);
                await Future<void>.delayed(Duration.zero);
              }
              break;
            }
            if (pac) {
              final allStarted = fleets.every((f) => f.started);
              final allGone = allStarted && fleets.every((f) => !f.active);
              if (allGone) break;
              if (allStarted) pacStop ??= tn + 30;
              if (pacStop != null && tn >= pacStop) {
                capped = true;
                break;
              }
            }
            if (tn >= cap) {
              capped = true;
              break;
            }
          }
          final dur = n * dt;
          if (curGap >= 3) gaps += curGap;
          maxGap = max(maxGap, curGap);

          double peak5(List<double> xs) {
            var best = 0.0;
            for (var i = 0; i + 5 <= xs.length; i++) {
              var s = 0.0;
              for (var k = i; k < i + 5; k++) {
                s += xs[k];
              }
              best = max(best, s / 5);
            }
            return best;
          }

          var spawned = 0, kills = 0, dealt = 0.0;
          for (final r in recs.values) {
            if (!r.part) spawned++;
            if (r.killed && !r.part) kills++;
            dealt += r.dmg;
            if (r.boss || r.part) bossHp += r.hpMax;
            if (r.boss) bossCore = r.hpMax;
          }
          final res = game.lastNodeResult;
          runsF.writeln(
            _csv([
              mode,
              idx,
              scen,
              bot,
              dps,
              dur,
              sector.isComplete ? 1 : 0,
              capped ? 1 : 0,
              deaths,
              spawned,
              kills,
              spawned - kills,
              v().credit - credit0,
              dealt,
              combat,
              gaps,
              maxGap,
              shots,
              shotDmg,
              taken,
              peak5(takenSec),
              peak5(potSec),
              v().hpMax,
              v().shieldMax,
              bossHp,
              bossCore,
              bossSpawn,
              bossSpawn != null && bossDie != null ? bossDie - bossSpawn : null,
              bossShots,
              bossShotDmg,
              bossTaken,
              res == null ? '' : (res.requiredMet ? 1 : 0),
              res == null
                  ? ''
                  : res.objectives
                        .where((o) => o.spec.required)
                        .map((o) => '${o.spec.id}:${o.progress}/${o.target}')
                        .join(' '),
              sector.elapsed,
              () {
                final pod = lastBoss?.parts
                    .where((q) => q.kind == PartKind.shieldPod)
                    .firstOrNull;
                return pod == null ? null : 100.0 * max(0, pod.hp) / pod.hpMax;
              }(),
              lastBoss == null
                  ? null
                  : 100.0 * max(0, lastBoss.hp) / lastBoss.hpMax,
              hp0,
              sh0,
              rg0 * config.originalFps,
            ]),
          );
          if (had != null && bot == 'aim') {
            had[0] *= v().hpMax / hp0;
            had[1] *= v().shieldMax / sh0;
            had[2] *= v().shieldRegen / rg0;
          }
          for (var fi = 0; fi < fleets.length; fi++) {
            final rs = recs.values.where((r) => r.fleet == fi).toList();
            final core = rs.where((r) => !r.part).toList();
            final vis = rs.where((r) => r.tVis0 != null && !r.part).toList();
            final visT = [for (final r in vis) r.tVis1! - r.tVis0! + dt];
            final needE = [
              for (final r in vis) r.hpMax / (r.tVis1! - r.tVis0! + dt),
            ];
            double? t0, t1, ts;
            for (final r in rs) {
              ts = ts == null ? r.tSpawn : min(ts, r.tSpawn);
              if (r.tVis0 == null) continue;
              t0 = t0 == null ? r.tVis0 : min(t0, r.tVis0!);
              t1 = t1 == null ? r.tVis1 : max(t1, r.tVis1!);
            }
            final stays = rs.any((r) => r.tGone == null) ? 1 : 0;
            var hpT = 0;
            for (final r in rs) {
              hpT += r.hpMax;
            }
            fleetF.writeln(
              _csv([
                mode,
                idx,
                scen,
                bot,
                fi,
                fleets[fi].hostType.name,
                fleets[fi].bossSpec != null ? 1 : 0,
                core.length,
                core.where((r) => r.killed).length,
                core.where((r) => !r.killed).length,
                rs.where((r) => r.part && !r.killed).length,
                hpT,
                ts,
                t0,
                t1,
                t0 == null ? null : t1! - t0 + dt,
                _median(visT),
                visT.isEmpty ? null : visT.reduce(min),
                needE.isEmpty ? null : needE.reduce(max),
                _median(needE),
                rs.fold<double>(0, (a, r) => a + r.dmg),
                fleetShots[fi],
                fleetShotDmg[fi],
                stays,
              ]),
            );
          }
          stdout.writeln(
            'BAL $mode $idx $scen $bot dur=${dur.toStringAsFixed(1)} '
            'kills=$kills/$spawned done=${sector.isComplete} capped=$capped dps=${dps.toStringAsFixed(0)} '
            'boss=$bossHp ttk=${bossSpawn != null && bossDie != null ? (bossDie - bossSpawn).toStringAsFixed(1) : '-'} '
            'req=${res?.requiredMet}',
          );
        }

        final sw = Stopwatch()..start();
        for (final i in nodes) {
          final b100 = loads['b100']![i];
          final b70 = loads['b70']![i];
          await run('campaign', i, 'b100', b100, 'pac');
          for (final (scen, lo) in [
            ('a', stock),
            ('b70', b70),
            ('b100', b100),
            ('c', maxLo),
          ]) {
            await run('campaign', i, scen, lo, 'sway');
            await run('campaign', i, scen, lo, 'static');
            await run('campaign', i, scen, lo, 'aim');
          }
          stdout.writeln('BAL node $i done t=${sw.elapsed.inSeconds}s');
        }
        if (doEndless) {
          for (var i = 0; i < 20; i++) {
            await run(
              'endless',
              i,
              'b100',
              loads['b100']![min(i, Campaign.nodeCount - 1)],
              'sway',
            );
          }
        }
        await runsF.close();
        await fleetF.close();
        stdout.writeln('BAL finished in ${sw.elapsed.inSeconds}s');
      });
    },
    timeout: Timeout.none,
    // A measurement, not a check: several minutes long, so the suite
    // leaves it out unless a directory for its output is named.
    skip: Platform.environment['BAL_OUT'] == null,
  );
}
