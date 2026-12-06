# Project 10 — Source manifest

The linked GitHub paths were inspected via the connected repository on 2026-12-06. SHAs are **Git blob content SHAs**, not commit IDs. The executable SQL stores a frozen training source sample and does not refresh when the upstream files change.

| File | Blob SHA | Role |
|---|---|---|
| [`data/league_stats.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/league_stats.json) | `ef4c3d5bdec0b0a2cea22534270d1d5b7da22fe8` | Live main-data metadata checked Dec6; also source for earlier compiled stats |
| [`data/official_ladder_20261202.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/official_ladder_20261202.json) | `94b8f3a4cf4878751d1afa984ad8596ce677974e` | Historical 2026-12-02 league standings used in Day1/Day4 |
| [`data/official_ladder_20261206.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/official_ladder_20261206.json) | `286c71f5c4c34d6fd725cdfdbd703f4534145df0` | Latest inspected 2026-12-06 full standings used for "current" caveat |
| [`data/melbourne_game12_snapshot.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_game12_snapshot.json) | `080264df84a0e62756ef9aa2ae9c868a757b8bbf` | Historical 2026-11-25 12-game snapshot |
| [`data/cheltenham_preliminary_dec05_2026.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/cheltenham_preliminary_dec05_2026.json) | `615aa4c6ed60de53e81d895d668d639f2abe4988` | Historical 13-game / 12-player-batch sample and PA warning |
| [`data/fitzroy_preliminary_dec01_2026.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/fitzroy_preliminary_dec01_2026.json) | `c32840e7a4ad4f0f967867c3ff323cfca54a7ba9` | Historical 11-game source discrepancies |
| [`data/malvern_preliminary_nov24_2026.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/malvern_preliminary_nov24_2026.json) | `a7e8efad8c444257743fa0ca11678796282b86c5` | Historical 9-game pitcher-run discrepancy |
| [`data/werribee_preliminary_nov28_2026.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/werribee_preliminary_nov28_2026.json) | `e36311cad4c9903106ced84106a4f211bbc42357` | Historical player-batch anomalies |
| [`data/melbourne_fitzroy_game13_20261201.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_fitzroy_game13_20261201.json) | `6ddab7454b50d1a775c85ffb8d0f814c7c661d4b` | Game13 box now received, Nov24 Malvern game not reimported |
| [`data/melbourne_cheltenham_game14_20261205.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_cheltenham_game14_20261205.json) | `05656e168a1a7b335615c22750dc81253d91798f` | Game14 player box received Dec5, relevant to stage-change caveat |
