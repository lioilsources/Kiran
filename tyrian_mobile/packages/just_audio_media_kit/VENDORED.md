# Vendored: just_audio_media_kit 2.1.0

Copied verbatim from pub.dev (`just_audio_media_kit-2.1.0`, Unlicense / public
domain) with three behavioural changes, all in `lib/mediakit_player.dart`.

## 1. Seeking sub-second clips

Applied in two places:

    - if (_player.state.duration.inSeconds > 0)
    + if (_player.state.duration > Duration.zero)

Upstream gates every `seek()` on the media's duration being at least one whole
second; for a shorter clip the seek is silently dropped and parked in
`_setPosition`, which is only ever applied on a `duration` event that also
passes the same whole-second test — i.e. never. Six of our ten SFX are 0.49 s
long, so on the libmpv backend (iOS < 18.4, Linux, Windows) a pool player
could not be rewound once it had played to the end: it played exactly once
and was dead for the rest of the session. `SoundService` documents the other
half of that bug (the `play()` no-op after completion).

## 2. Volume is a linear gain, mpv's volume is cubic

    - .setVolume(request.volume * 100.0)
    + .setVolume(_mpvFromGain(request.volume))      // 100 * cbrt(gain)
    - PlayerDataMessage(volume: volume / 100.0)
    + PlayerDataMessage(volume: _gainFromMpv(volume)) // (volume / 100)^3

just_audio's `setVolume` is a linear gain (0.5 = -6 dB), which is what the
native iOS/Android backends do and what every level in SoundService and
MusicService was tuned against. mpv's `volume` property is cubic: the output
amplitude is (volume / 100)^3. Upstream passes gain * 100 straight through, so
on the libmpv backend (Linux, Windows, iOS < 18.4) 0.5 came out as 0.125
(-18 dB). The shots, mixed at 0.5, vanished under the music: only the first
shot of each pool player was heard, because its setVolume had not landed yet.
Measured on the speaker monitor with libmpv 0.32 and 0.41: volume=50 peaks at
~12% of volume=100, volume=79.37 (= 100 * cbrt(0.5)) at ~50%.

## 3. `completed` when media_kit's playlist state is already empty

    - _currentIndex == _player.state.playlist.medias.length - 1 &&
    + _currentIndex >= _playlistLength - 1 &&
    + (and `_playlistLength` kept from the `playlist` stream)

With the Debian 11 libmpv 0.32 that the Steam Linux Runtime (sniper) depot
bundles, `_player.state.playlist.medias` is empty by the time media_kit reports
EOF, although the `playlist` event just before announced one media. Upstream's
test became `0 == -1`, `completed` was never reported, and a finished one-shot
stayed `ready`/`playing`. SoundService only pauses before a replay when it sees
`completed`, so its play() was a no-op on a player mpv had parked at EOF: each
pool player was heard once — two shots, then silence for the session. (With
libmpv 0.41 the state still holds the media, which is why it worked there.)
Verified on the speaker monitor inside sniper: 2 of 10 retriggers audible
before, 10 of 10 after.

Nothing else differs from upstream. To bump: replace this directory with the
new release, re-apply all three changes, update the version here.
