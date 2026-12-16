# Changelog

## [0.6.4](https://github.com/mzglinski/kodus-helm-chart/compare/v0.6.3...v0.6.4) (2026-12-16)


### Bug Fixes

* **chart:** start workloads through the image entrypoint ([#138](https://github.com/mzglinski/kodus-helm-chart/issues/138)) ([6429c7d](https://github.com/mzglinski/kodus-helm-chart/commit/6429c7d31ce6b782691041920eeb83d857dc78f1))

## [0.6.3](https://github.com/mzglinski/kodus-helm-chart/compare/v0.6.2...v0.6.3) (2026-12-16)


### Bug Fixes

* **chart:** run hook jobs with /bin/bash ([#135](https://github.com/mzglinski/kodus-helm-chart/issues/135)) ([94eb64d](https://github.com/mzglinski/kodus-helm-chart/commit/94eb64d47bbf4e5ff46dc80d1ca77064884878d0))
* **deps:** update dependency kodustech/kodus-ai to v2.2.15 ([#129](https://github.com/mzglinski/kodus-helm-chart/issues/129)) ([bc0fa0c](https://github.com/mzglinski/kodus-helm-chart/commit/bc0fa0cb1589257e09e51e39f9e6b35938f9841a))

## [0.6.2](https://github.com/mzglinski/kodus-helm-chart/compare/v0.6.1...v0.6.2) (2026-12-09)


### Bug Fixes

* run analytics crons on the pod that owns them ([#127](https://github.com/mzglinski/kodus-helm-chart/issues/127)) ([e14ee7e](https://github.com/mzglinski/kodus-helm-chart/commit/e14ee7e8f8d5aeb22a148e2ecdbc1970f2bfda14))

## [0.6.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.6.0...v0.6.1) (2026-12-08)


### Bug Fixes

* pass BETA_FEATURES to web ([#125](https://github.com/mzglinski/kodus-helm-chart/issues/125)) ([1af070b](https://github.com/mzglinski/kodus-helm-chart/commit/1af070bed4627125e7ad988b6757d2db5f63aa30))

## [0.6.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.5.1...v0.6.0) (2026-12-08)


### Features

* wire KODUS_LICENSE_KEY from the app Secret ([#122](https://github.com/mzglinski/kodus-helm-chart/issues/122)) ([04cb156](https://github.com/mzglinski/kodus-helm-chart/commit/04cb156ddc65de77db450c5b8f28cd815fc4d79b))

## [0.5.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.5.0...v0.5.1) (2026-12-01)


### Bug Fixes

* **chart:** connect mcp-manager to the direct Postgres host ([#119](https://github.com/mzglinski/kodus-helm-chart/issues/119)) ([75fa789](https://github.com/mzglinski/kodus-helm-chart/commit/75fa7890b8dc92904ff57f290fe8ebd6281b356e))

## [0.5.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.12...v0.5.0) (2026-12-01)


### Features

* support Kodus 2.2.13 (Postgres direct connection, BYOK private hosts) ([#117](https://github.com/mzglinski/kodus-helm-chart/issues/117)) ([07f9984](https://github.com/mzglinski/kodus-helm-chart/commit/07f998487d06a8d58ec87436683b1566a41ee635))

## [0.4.12](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.11...v0.4.12) (2026-11-23)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.12 ([#115](https://github.com/mzglinski/kodus-helm-chart/issues/115)) ([bb1e946](https://github.com/mzglinski/kodus-helm-chart/commit/bb1e94696e821daffe5e89169f70866067962a52))

## [0.4.11](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.10...v0.4.11) (2026-11-17)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.11 ([#111](https://github.com/mzglinski/kodus-helm-chart/issues/111)) ([0923dca](https://github.com/mzglinski/kodus-helm-chart/commit/0923dca36f30745eaf62ecc99989bd90d9fc95a2))

## [0.4.10](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.9...v0.4.10) (2026-11-10)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.10 ([#105](https://github.com/mzglinski/kodus-helm-chart/issues/105)) ([47a4f9d](https://github.com/mzglinski/kodus-helm-chart/commit/47a4f9d9c01e01f1fcbe197f16708fec81589384))

## [0.4.9](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.8...v0.4.9) (2026-11-03)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.9 ([#102](https://github.com/mzglinski/kodus-helm-chart/issues/102)) ([deb5e2c](https://github.com/mzglinski/kodus-helm-chart/commit/deb5e2c1b6db40b2110bc583699106c78d5c5711))

## [0.4.8](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.7...v0.4.8) (2026-11-03)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.8 ([#100](https://github.com/mzglinski/kodus-helm-chart/issues/100)) ([0872a52](https://github.com/mzglinski/kodus-helm-chart/commit/0872a5284678762963661e0853b1d96cc2947abf))

## [0.4.7](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.6...v0.4.7) (2026-10-30)


### Miscellaneous Chores

* force release ([406351b](https://github.com/mzglinski/kodus-helm-chart/commit/406351b8db12d29a71a1292069920e436917f71f))

## [0.4.6](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.5...v0.4.6) (2026-10-23)


### Bug Fixes

* verify MCP session tokens with the API JWT secret ([#95](https://github.com/mzglinski/kodus-helm-chart/issues/95)) ([2b04404](https://github.com/mzglinski/kodus-helm-chart/commit/2b04404d623c86c0b7947e2dd3a04724a2928d46))

## [0.4.5](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.4...v0.4.5) (2026-10-23)


### Miscellaneous Chores

* force release ([03445e8](https://github.com/mzglinski/kodus-helm-chart/commit/03445e82c84e208d13928ccf66b0cf917e5b7d0a))

## [0.4.4](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.3...v0.4.4) (2026-10-06)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.5 ([#81](https://github.com/mzglinski/kodus-helm-chart/issues/81)) ([21bfc6f](https://github.com/mzglinski/kodus-helm-chart/commit/21bfc6f7a7c10fb53e67560ca727751959e98a90))

## [0.4.3](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.2...v0.4.3) (2026-09-27)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.4 ([#79](https://github.com/mzglinski/kodus-helm-chart/issues/79)) ([94c57e6](https://github.com/mzglinski/kodus-helm-chart/commit/94c57e60616862a29fc6216d78df852f71465262))

## [0.4.2](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.1...v0.4.2) (2026-09-17)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.3 ([#76](https://github.com/mzglinski/kodus-helm-chart/issues/76)) ([59911ba](https://github.com/mzglinski/kodus-helm-chart/commit/59911badd62a108178df2c9c05603a70bb7e9555))

## [0.4.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.4.0...v0.4.1) (2026-09-15)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.2.2 ([#74](https://github.com/mzglinski/kodus-helm-chart/issues/74)) ([28c4989](https://github.com/mzglinski/kodus-helm-chart/commit/28c498933565c0d4957a8aa86dc5f7cd03c5a186))

## [0.4.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.3.4...v0.4.0) (2026-09-05)


### Features

* **deps:** update dependency kodustech/kodus-ai to v2.2.1 ([#67](https://github.com/mzglinski/kodus-helm-chart/issues/67)) ([9978318](https://github.com/mzglinski/kodus-helm-chart/commit/99783186f9bb1e31eb35935f450d60713bd96cf6))

## [0.3.4](https://github.com/mzglinski/kodus-helm-chart/compare/v0.3.3...v0.3.4) (2026-08-20)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.33 ([#64](https://github.com/mzglinski/kodus-helm-chart/issues/64)) ([ad383b1](https://github.com/mzglinski/kodus-helm-chart/commit/ad383b15f6c54a3723ba8ac1c99247c98d3a0520))

## [0.3.3](https://github.com/mzglinski/kodus-helm-chart/compare/v0.3.2...v0.3.3) (2026-08-17)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.32 ([#60](https://github.com/mzglinski/kodus-helm-chart/issues/60)) ([8d0e079](https://github.com/mzglinski/kodus-helm-chart/commit/8d0e0798ce555711dd5cf93bc6b1a47170790079))

## [0.3.2](https://github.com/mzglinski/kodus-helm-chart/compare/v0.3.1...v0.3.2) (2026-08-13)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.30 ([#55](https://github.com/mzglinski/kodus-helm-chart/issues/55)) ([b789ed0](https://github.com/mzglinski/kodus-helm-chart/commit/b789ed04e684c81e7ca3d9ba9730921838ea9ece))
* **deps:** update dependency kodustech/kodus-ai to v2.1.31 ([#56](https://github.com/mzglinski/kodus-helm-chart/issues/56)) ([65af160](https://github.com/mzglinski/kodus-helm-chart/commit/65af160b35b24a4fe0a0d253c47d5f530101eda2))

## [0.3.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.3.0...v0.3.1) (2026-08-02)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.29 ([#52](https://github.com/mzglinski/kodus-helm-chart/issues/52)) ([6448e93](https://github.com/mzglinski/kodus-helm-chart/commit/6448e93807e0fe6992d7191b6a1f457a930b981c))

## [0.3.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.2.2...v0.3.0) (2026-07-30)


### Features

* add workflow stale job reaper env from kodus-ai 2.1.28 ([#50](https://github.com/mzglinski/kodus-helm-chart/issues/50)) ([cc67088](https://github.com/mzglinski/kodus-helm-chart/commit/cc670881afacd70ebfe8887b4ecef7f8c7190a86))

## [0.2.2](https://github.com/mzglinski/kodus-helm-chart/compare/v0.2.1...v0.2.2) (2026-07-30)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.28 ([#48](https://github.com/mzglinski/kodus-helm-chart/issues/48)) ([79ebf17](https://github.com/mzglinski/kodus-helm-chart/commit/79ebf17d2e0a7dfb3119193090e323d94acbdfe0))

## [0.2.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.2.0...v0.2.1) (2026-07-22)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.27 ([#45](https://github.com/mzglinski/kodus-helm-chart/issues/45)) ([a041542](https://github.com/mzglinski/kodus-helm-chart/commit/a041542d1fcb0bf90c3a4862ac79f9a9d3f1e157))

## [0.2.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.1.4...v0.2.0) (2026-07-21)


### Features

* add opt-in Langfuse LLM tracing configuration ([#43](https://github.com/mzglinski/kodus-helm-chart/issues/43)) ([22eb805](https://github.com/mzglinski/kodus-helm-chart/commit/22eb8053ddc5f70164aec481c6700e758d544392))

## [0.1.4](https://github.com/mzglinski/kodus-helm-chart/compare/v0.1.3...v0.1.4) (2026-07-21)


### Bug Fixes

* **deps:** update dependency kodustech/kodus-ai to v2.1.26 ([#41](https://github.com/mzglinski/kodus-helm-chart/issues/41)) ([4858940](https://github.com/mzglinski/kodus-helm-chart/commit/48589400c5ee49d08ff782c63383161194d4a213))

## [0.1.3](https://github.com/mzglinski/kodus-helm-chart/compare/v0.1.2...v0.1.3) (2026-07-16)


### Miscellaneous Chores

* force release ([1f05926](https://github.com/mzglinski/kodus-helm-chart/commit/1f059260ba6e6d02987f3be2c7b5551f38b0faa2))

## [0.1.2](https://github.com/mzglinski/kodus-helm-chart/compare/v0.1.1...v0.1.2) (2026-07-14)


### Bug Fixes

* only disable crons when dedicated cron runner is enabled ([#36](https://github.com/mzglinski/kodus-helm-chart/issues/36)) ([3659365](https://github.com/mzglinski/kodus-helm-chart/commit/36593658421bd51314266b35d54b31daac8962cd))

## [0.1.1](https://github.com/mzglinski/kodus-helm-chart/compare/v0.1.0...v0.1.1) (2026-07-10)


### Bug Fixes

* cap RabbitMQ below 4.3 and enable Renovate for chart/ci ([#27](https://github.com/mzglinski/kodus-helm-chart/issues/27)) ([4dd48e9](https://github.com/mzglinski/kodus-helm-chart/commit/4dd48e9525dd7eae5ab4a91270fbce70af2103bd))
* **chart:** default image.tag to Chart.appVersion for Renovate ([#12](https://github.com/mzglinski/kodus-helm-chart/issues/12)) ([b4032d3](https://github.com/mzglinski/kodus-helm-chart/commit/b4032d3bf98292201d2574768531cce7047f1431))
* **ci:** always run chart tests and fix operator 2.22 fixtures ([#18](https://github.com/mzglinski/kodus-helm-chart/issues/18)) ([7bd75e0](https://github.com/mzglinski/kodus-helm-chart/commit/7bd75e0f2d7eb84c6d92c46dc869a3449b0d395f))
* **ci:** wait for RabbitMQ webhook before applying deps ([#25](https://github.com/mzglinski/kodus-helm-chart/issues/25)) ([edd3c21](https://github.com/mzglinski/kodus-helm-chart/commit/edd3c21323adbe5ee6ae6b5321dfc4b482049788))
* enable MCP Manager in chart hooks, env, and CI ([#30](https://github.com/mzglinski/kodus-helm-chart/issues/30)) ([c154725](https://github.com/mzglinski/kodus-helm-chart/commit/c154725a3f0af1a527b06dd5654aa641dc77c7aa))
* **renovate:** track kodus-ai self-hosted releases only ([#15](https://github.com/mzglinski/kodus-helm-chart/issues/15)) ([15e16ce](https://github.com/mzglinski/kodus-helm-chart/commit/15e16ce2bcd14b15f03576097d104020a231ba73))

## [0.1.0](https://github.com/mzglinski/kodus-helm-chart/compare/v0.0.1...v0.1.0) (2026-07-09)


### Features

* initial commit ([0e306c0](https://github.com/mzglinski/kodus-helm-chart/commit/0e306c002ff39246ed5df4246d45729a8e9d7784))


### Bug Fixes

* release-please config ([1efd46f](https://github.com/mzglinski/kodus-helm-chart/commit/1efd46f3e08b84f44d9fbec18e1627a48a77a822))
