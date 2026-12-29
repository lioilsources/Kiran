#!/usr/bin/env python3
"""Build the balance CSVs from the raw output of test/balance/balance_stats_test.dart.

python3 tool/analyze.py build/balance   (reads build/balance/raw)
"""
import csv
import math
import statistics as st
import sys
from collections import defaultdict
from pathlib import Path

D = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).parent
R = D / "raw"


def load(name):
    with open(R / name) as f:
        return list(csv.DictReader(f))


def num(x, d=None):
    try:
        v = float(x)
        return v if math.isfinite(v) else d
    except (TypeError, ValueError):
        return d


nodes = {int(r["node"]): r for r in load("raw_nodes_code.csv")}
fcode = [r for r in load("raw_fleets_code.csv")]
loads = load("raw_loadouts.csv")
runs = load("raw_runs.csv")
fruns = load("raw_fleet_runs.csv")
prices = {r["item"]: [int(float(r[f"L{l}"])) for l in range(26)] for r in load("raw_prices.csv")}

SCEN = ["a", "b70", "b100", "c"]
SCEN_NAME = {"a": "(a) start", "b70": "(b) 70 %", "b100": "(b) 100 %", "c": "(c) max"}

lo = {(r["scen"], int(r["node"])): r for r in loads}


def real_dps(scen, node):
    r = lo[(scen, node)]
    return num(r["dps_sustained"]) - num(r["gen_phantom_dps"])


run = {(r["mode"], int(r["node"]), r["scen"], r["bot"]): r for r in runs}
frun = defaultdict(dict)
for r in fruns:
    frun[(r["mode"], int(r["node"]), r["scen"], r["bot"])][int(r["fleet"])] = r

BOSS = {1: dict(ttk=16, floor=2500, mul=0.4, rech=130, parts=0, under=25),
        2: dict(ttk=20, floor=5000, mul=0.6, rech=124, parts=1, under=30),
        3: dict(ttk=24, floor=9000, mul=0.8, rech=118, parts=2, under=35),
        4: dict(ttk=30, floor=14000, mul=1.0, rech=106, parts=None, under=40)}

N = sorted(nodes)


def verdict(ratio):
    if ratio is None:
        return ""
    if ratio >= 1.5:
        return "OK"
    if ratio >= 1.0:
        return "tesne"
    return "NESTACI"


# ---- fleets.csv ----
fleet_rows = []
by_node_fleets = defaultdict(list)
for fc in fcode:
    by_node_fleets[int(fc["node"])].append(fc)

for n in N:
    pac = frun.get(("campaign", n, "b100", "pac"), {})
    fl = by_node_fleets[n]
    boss_fleet = len(fl)  # boss wave is appended after the authored fleets
    ids = sorted(pac)
    for fi in ids:
        p = pac[fi]
        fc = fl[fi] if fi < len(fl) else None
        is_boss = p["boss"] == "1"
        t0 = num(p["t_vis0"])
        t1 = num(p["t_vis1"])
        win = num(p["window_s"])
        stays = p["stays"] == "1"
        # A fleet that never leaves on its own: the time it really has is up
        # to the next fleet that appears after it (or the end of the node).
        eff = win
        if stays and t0 is not None:
            later = [num(q["t_vis0"]) for k, q in pac.items()
                     if k != fi and num(q["t_vis0"]) is not None and num(q["t_vis0"]) > t0 + 2]
            eff = (min(later) - t0) if later else win
        hp_total = num(p["hp_total"])
        if is_boss:
            hp_total = num(frun[("campaign", n, "b100", "aim")].get(fi, {}).get("hp_total"), hp_total)
        need = hp_total / eff if eff else None
        row = {
            "mise": n + 1, "node": n, "fleet": fi,
            "typ": p["type"], "boss": int(is_boss),
            "pocet": int(num(p["spawned"], 0)),
            "hp_kus": int(num(fc["hp_each"])) if fc else "",
            "hp_celkem": int(hp_total) if hp_total else "",
            "vstup_s_kod": num(fc["enter_s"]) if fc else "",
            "rozestup_s_kod": num(fc["trigger_s"]) if fc else "",
            "draha_s_kod": num(fc["path_s"]) if fc else "",
            "konec_drahy": fc["on_exit"] if fc else "stay",
            "strelba": fc["pattern"] if fc else "boss",
            "dmg_strely_kod": int(num(fc["weap_dmg"], 0)) if fc else "",
            "bonus": fc["bonus"] if fc else "shieldUpgrade",
            "prvni_viditelny_s": t0, "posledni_viditelny_s": t1,
            "okno_s": win, "zustava": int(stays), "okno_ef_s": eff,
            "nepritel_na_obrazovce_med_s": num(p["enemy_vis_med"]),
            "potreba_dps": need,
            "potreba_dps_kus_med": num(p["need_enemy_med"]),
            "potreba_dps_kus_max": num(p["need_enemy_max"]),
            "strely_za_s": (num(p["shots"], 0) / win) if win else None,
            "dmg_strel_za_s": (num(p["shot_dmg"], 0) / win) if win else None,
        }
        for s in SCEN:
            dps = real_dps(s, n)
            ratio = dps / need if need else None
            row[f"dps_{s}"] = dps
            row[f"pomer_{s}"] = ratio
            row[f"verdikt_{s}"] = verdict(ratio)
            m = frun[("campaign", n, s, "aim")].get(fi)
            if m:
                row[f"sestrely_{s}_aim"] = f'{m["kills"]}/{m["spawned"]}'
                row[f"uletelo_{s}_aim"] = int(num(m["escaped"], 0))
                w = num(m["window_s"])
                row[f"zmer_dps_{s}_aim"] = (num(m["dmg_dealt"], 0) / w) if w else None
        for bot in ("sway", "static"):
            m = frun[("campaign", n, "b70", bot)].get(fi)
            if m:
                row[f"sestrely_b70_{bot}"] = f'{m["kills"]}/{m["spawned"]}'
        fleet_rows.append(row)


def write(name, rows):
    if not rows:
        return
    keys = []
    for r in rows:
        for k in r:
            if k not in keys:
                keys.append(k)
    with open(D / name, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=keys)
        w.writeheader()
        for r in rows:
            w.writerow({k: (f"{v:.2f}" if isinstance(v, float) else v) for k, v in r.items()})


write("fleets.csv", fleet_rows)

# ---- bosses.csv ----
boss_rows = []
for n in N:
    ordn = int(nodes[n]["boss"])
    if not ordn:
        continue
    b = BOSS[ordn]
    dmg = max(30, round(9 * 5.555 * 1.0 * 1.5 * b["mul"]))
    row = {"mise": n + 1, "node": n, "boss": ordn, "ttk_kod_s": b["ttk"], "hp_floor_kod": b["floor"],
           "dmg_strely_kod": dmg, "kadence_f1_s_kod": b["rech"] / 40, "limit_bossfast_s": b["under"]}
    for s in SCEN:
        r = run.get(("campaign", n, s, "aim"))
        if not r:
            continue
        sus = num(lo[(s, n)]["dps_sustained"])
        row[f"hp_jadro_vzorec_{s}"] = max(round(max(sus, 100) * b["ttk"]), b["floor"])
        row[f"hp_celkem_zmer_{s}"] = int(num(r["boss_hp"], 0))
        row[f"dps_{s}"] = real_dps(s, n)
        row[f"ttk_teorie_{s}_s"] = num(r["boss_hp"], 0) / real_dps(s, n)
        for bot in ("aim", "sway", "static"):
            rb = run.get(("campaign", n, s, bot))
            row[f"ttk_{s}_{bot}_s"] = num(rb["boss_ttk"]) if rb and rb["boss_ttk"] else "nezabit"
        row[f"pod_hp_zbyva_pct_{s}"] = num(r.get("pod_hp_left_pct"))
        row[f"jadro_hp_zbyva_pct_{s}"] = num(r.get("boss_core_hp_left_pct"))
        ttk = num(r["boss_ttk"])
        if not ttk and num(r["boss_t_spawn"]):
            ttk = num(r["duration_s"]) - num(r["boss_t_spawn"])
        row[f"boss_strely_za_s_{s}"] = num(r["boss_shots"], 0) / ttk if ttk else None
        row[f"boss_dmg_za_s_{s}"] = num(r["boss_shot_dmg"], 0) / ttk if ttk else None
        row[f"zasahy_do_lode_za_s_{s}"] = num(r["boss_dmg_taken"], 0) / ttk if ttk else None
    # Boss built before the shop: sized on the previous node's loadout.
    if n > 0:
        prev = num(lo[("b70", n - 1)]["dps_sustained"])
        hp_prev = max(round(max(prev, 100) * b["ttk"]), b["floor"])
        row["hp_jadro_pred_obchodem_b70"] = hp_prev
        row["ttk_teorie_pred_obchodem_b70_s"] = hp_prev / real_dps("b70", n)
    boss_rows.append(row)
write("bosses.csv", boss_rows)

# ---- economy.csv ----
eco_rows = []
cum100 = cum70 = 0
for n in N:
    nd = nodes[n]
    l100, l70 = lo[("b100", n)], lo[("b70", n)]
    inc100 = num(l100["income_after"])
    inc70 = num(l70["income_after"])
    cum100 += inc100
    cum70 += inc70
    unlock = int(l70["unlock"])
    ft = int(l70["ft"])
    fl_ = int(l70["fl"])
    front_names = ["Bubble Gun", "Vulcan Cannon", "Blaster", "Laser"]
    front_prices = [2000, 16000, 60000, 175000]
    nxt_tier = ft + 1 if ft + 1 <= 3 else None
    nxt_up = prices[f"F:{front_names[ft]}"][fl_]
    gen_up = prices["G:Falcon Basic"][int(l70["gl"])]
    r = run.get(("campaign", n, "b70", "aim"))
    eco_rows.append({
        "mise": n + 1, "node": n,
        "kill_kredit_kod": int(num(nd["kill_credit"])), "pickup_kredit_kod": int(num(nd["pickup_credit"])),
        "bonus_sektoru_kod": int(num(nd["sector_bonus"])),
        "prijem_100": int(inc100), "prijem_70": int(inc70),
        "kumul_100": int(cum100), "kumul_70": int(cum70),
        "zmer_kredit_b70_aim": int(num(r["credit_gain"], 0)) if r else "",
        "kredit_pred_obchodem_70": int(num(l70["credit_before"])),
        "utraceno_70": int(num(l70["spent"])), "zbylo_70": int(num(l70["credit_after"])),
        "vybava_70": l70["label"], "povinne_nakupy_ok_70": l70["req_ok"],
        "vybava_100": l100["label"], "povinne_nakupy_ok_100": l100["req_ok"],
        "dps_70": real_dps("b70", n), "dps_100": real_dps("b100", n),
        "odemceny_stupen": unlock,
        "cena_dalsi_uroven_predni": nxt_up,
        "cena_dalsi_uroven_gen": gen_up,
        "dalsi_stupen_predni": front_names[nxt_tier] if nxt_tier is not None else "",
        "cena_dalsi_stupen": front_prices[nxt_tier] if nxt_tier is not None else "",
        "mise_na_dalsi_stupen_70": (front_prices[nxt_tier] / inc70) if nxt_tier is not None else "",
    })
write("economy.csv", eco_rows)

# ---- missions.csv ----
mis_rows = []
for n in N:
    nd = nodes[n]
    pac = run.get(("campaign", n, "b100", "pac"))
    fr = [r for r in fleet_rows if r["node"] == n]
    needs = [r["potreba_dps"] for r in fr if r["potreba_dps"] and not r["boss"]]
    total = int(num(nd["hostiles"]))
    req = int(num(nd["req_kills"]))
    row = {
        "mise": n + 1, "node": n, "nazev": nd["caption"], "level": nd["level"], "boss": nd["boss"],
        "vln": int(num(nd["fleets"])) + (1 if int(nd["boss"]) else 0),
        "nepratel": total, "hp_celkem_kod": int(num(nd["kill_credit"])),
        "povinne_sestrely": req, "povinne_pct": req / total if total else None,
        "ukoly": nd["objectives"],
        "delka_prirozena_s": num(pac["duration_s"]) if pac else None,
        "delka_pac_omezena": pac["capped"] if pac else "",
        "mrtva_mista_s": num(pac["idle_gaps_s"]) if pac else None,
        "nejdelsi_pauza_s": num(pac["max_gap_s"]) if pac else None,
        "potreba_dps_max": max(needs) if needs else None,
        "potreba_dps_med": st.median(needs) if needs else None,
    }
    for s in SCEN:
        row[f"dps_{s}"] = real_dps(s, n)
        ratios = [r[f"pomer_{s}"] for r in fr if r.get(f"pomer_{s}") and not r["boss"]]
        row[f"min_pomer_{s}"] = min(ratios) if ratios else None
        row[f"vln_nestaci_{s}"] = sum(1 for x in ratios if x < 1)
        r = run.get(("campaign", n, s, "aim"))
        if r:
            sp = int(num(r["spawned"], 0)) - (1 if int(nd["boss"]) else 0)
            k = int(num(r["kills"], 0)) - (1 if int(nd["boss"]) and r["boss_ttk"] else 0)
            row[f"sestrely_{s}_aim"] = f"{k}/{sp}"
            row[f"povinne_ok_{s}_aim"] = r["req_met"]
            row[f"delka_{s}_aim_s"] = num(r["duration_s"])
            row[f"zmer_dps_{s}_aim"] = num(r["dmg_dealt"], 0) / max(num(r["combat_s"], 1), 1)
            row[f"dokonceno_{s}_aim"] = r["done"]
    for bot in ("sway", "static"):
        r = run.get(("campaign", n, "b70", bot))
        if r:
            row[f"sestrely_b70_{bot}"] = f'{r["kills"]}/{r["spawned"]}'
            row[f"povinne_ok_b70_{bot}"] = r["req_met"]
            row[f"zmer_dps_b70_{bot}"] = num(r["dmg_dealt"], 0) / max(num(r["combat_s"], 1), 1)
            row[f"dokonceno_b70_{bot}"] = r["done"]
    # Threat: pacifist (every enemy lives its full path) and the aiming b70 pilot.
    if pac:
        d = num(pac["duration_s"])
        row["nepr_strely_za_s_pac"] = num(pac["enemy_shots"], 0) / d
        row["nepr_dmg_za_s_pac"] = num(pac["enemy_shot_dmg"], 0) / d
        row["nepr_dmg_peak5_pac"] = num(pac["potential_peak5"])
    r = run.get(("campaign", n, "b70", "aim"))
    if r:
        # As the ship launched, with what earlier missions left on it; the
        # shield puts its recharge against the hits.
        hpm = num(r["hp_start"]) + num(r["shield_start"])
        rg = num(r["regen_start"])
        d = num(r["duration_s"])
        taken = num(r["dmg_taken"], 0) / d
        peak = num(r["taken_peak5"], 0)
        row["zasahy_dmg_za_s_b70_aim"] = taken
        row["zasahy_peak5_b70_aim"] = peak
        row["smrti_b70_aim_bez_nesmrt"] = r["deaths"]
        row["hp_plus_stit"] = hpm
        row["vydrz_s_prumer"] = hpm / (taken - rg) if taken > rg else "nekonecno"
        row["vydrz_s_peak5"] = hpm / (peak - rg) if peak > rg else "nekonecno"
    e = run.get(("endless", n, "b100", "sway"))
    c = run.get(("campaign", n, "b100", "sway"))
    if e:
        row["endless_sestrely_b100_sway"] = f'{e["kills"]}/{e["spawned"]}'
        row["endless_delka_s"] = num(e["duration_s"])
        row["kampan_sestrely_b100_sway"] = f'{c["kills"]}/{c["spawned"]}' if c else ""
    mis_rows.append(row)
write("missions.csv", mis_rows)
print("ok", len(mis_rows), len(fleet_rows), len(boss_rows), len(eco_rows))
