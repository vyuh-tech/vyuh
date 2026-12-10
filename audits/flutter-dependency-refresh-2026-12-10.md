# Flutter dependency refresh, December 10, 2026

The Dart workspace was refreshed from the consolidation candidate's committed
lock, keeping the existing Flutter 3.50.0 minimum. The upgrade advances 25 of the
29 direct dependencies for which the baseline lock was behind the current
stable pub.dev release, and changes 54 dependency resolutions overall.

The coordinated upgrades include FlutterFire (Core 5, Auth 7, Analytics 13,
Remote Config 7, Crashlytics 6, Performance 0.12), Sentry 10, Material UI 1.13,
GoRouter 18.2 and Showcase View 5. No hosted registry or package publication
setting is changed in this follow-up.

## Newest compatible versions held by the solver

| Dependency | Selected | Newer stable | Why not select the newer version |
| --- | --- | --- | --- |
| `build_runner` | 2.16.2 | 2.17.1 | The latest `build_version` used by the CLI requires Build 4; Build Runner 2.17.1 requires Build 5. Pub.dev marks the intervening 2.17.0 release retracted. |
| `test` | 1.32.0 | 1.34.0 | Flutter 3.50.0 and 3.50.2 pin `test_api` 0.7.14; newer Test 1.33 and 1.34 require 0.7.15 and 0.7.16 respectively. |
| `equatable` | 2.1.0 | 3.0.0 | The CLI's published `cli_completion` dependency still requires Equatable 2. |
| `cupertino_icons` | 1.0.9 | 2.0.0 | The upgraded Chewie 1.18.1 package still requires Cupertino Icons 1. |

The resolution uses no new dependency override. The existing workspace
`cli_util` override remains.

## Smoke coverage

The Dart workflow enforces the lock, analyzes the transferred members, and runs
synthetic smoke tests on Flutter 3.50.0 and 3.50.2. Coverage includes immutable
analytics payloads; fake Firebase authentication, configuration and performance
clients; in-memory Sentry telemetry; routed provider/cache options; local
Sanity documents/assets; script and coachmark configuration; Shopper content,
Table Tennis scoring, Waste settings navigation, and the local content-demo
widget path.

The tests do not require real Sanity records, Firebase accounts, telemetry
endpoints, platform SDK credentials, or a deployment. Native Firebase, Sentry,
and JavaScript engine integration on mobile devices are not claimed by these
tests.
