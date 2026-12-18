# Z35-20261218-04 · Branch and language startup reads

18 December 2026. [Previous release](../Z35-20261218-03/README.md) · [Phase 3.5](../../PHASE_THREE_HALF_STARTUP_RESULTS.md)

## Contract before implementation

- Avoid loading API message dictionaries for the four structured startup GETs. Preserve the active tenant language for branch name ordering, including fallback when the requested language is unavailable. Keep the language options controller as the owner of its own read.
- Preserve branch permissions, selected branch validation, authenticated user checks, dashboard data, UI translation lookup, normal message handling on writes and other reads. No cross-request cache or database change.
- Verify the middleware by action and verb, permission and branch regressions, then measure trial sign-in, access, branch, language, dashboard and two lists per session on independent desktop and mobile viewports. Keep simulated connection loss separate from observed errors. D12 remains indicative.

## ST18 · Implementation and regression checks

The middleware now checks the HTTP verb and the MVC controller and method. GET CurrentBranch/Mine, Language/Options and Dashboard/Snapshot skip the API localization prefetch, as does GET Authorization/me. GET CurrentBranch/Options keeps the active-language selection and culture for name sorting. It skips the two message sources. Language/Options still calls the language service in its action. PUT CurrentBranch/Mine, PUT Language/Default and GET Localization/Runtime retain the full path. The permission filter and query scopes are unchanged.

For a set of four completed startup reads this removes eight calls to ResolveSourceAsync and three middleware requests for runtime language options. This counts method calls. The two sources can share a database projection within a request. These counts do not establish how many SQL commands ran or which component caused the earlier delay.

The scoped Release run passed 76/76 with zero skipped, including ten middleware cases and one immutable permission catalog case, branch snapshots and defaults, plan access, dashboard settings, lease read contracts, operation permissions and warm-up. The tests cover Arabic selection, fallback from an inactive language, an unrelated read with a matching path, changed verbs and both write actions. No new Angular change for this release.

## ST19 · Rollout and browser protocol

The standard Publish-Trial.ps1 -Deploy completed between 16:03:00 and 16:07:49 Cairo time on 18 December. The trial working trees were based on Backend 1a40f2e8 and Angular e86aca4b with local changes. Web Deploy reported 3 changes for Security, 5 for Subscriptions, 13 for ServerAPI, 1271 for Angular and 81 for the portal, with zero Web Deploy warnings. The build still reported dependency advisories NU1902 and NU1903 and Angular size warnings. The ERP main bundle SHA-256 matched ST14. No migration, business write or new commit.

Browser scope follows [ST14](../Z35-20261218-03/README.md). Each new Chromium context checks HTML and JavaScript against the built files, sends a single credential POST to site 81 over HTTPS and permits read-only trial API traffic on site 74 over HTTP. The harness blocks realtime negotiation and external assets. It records aggregate checks of branch membership, active languages and the tenant default, with no response bodies saved. The browser times include interception overhead. A mobile viewport uses touch emulation. Gaps measure time between QA sessions and do not prove IIS recycling or exclusive use.

The first desktop session started at 16:07:53 without an earlier QA probe. Login returned 200 in 4.352 s, slower than ST14 (3.552 s). Access fell from 11.069 s to 2.703 s and submit to visible dashboard fell from 21.587 s to 10.752 s. One pending snapshot was canceled and another returned data. Both lists rendered 24 rows. The first table took 3.014 s versus 10.428 s in ST14.

## ST20 · Mobile after idle

At 16:33:29, 25 min 16 s after ST19, the 390 × 844 touch viewport showed the form after 5.773 s and the dashboard 6.125 s after submit. ST15 took 27.292 s with a longer 44 min 22 s gap. Branch options and the saved branch both took 236 ms versus 23.799 s and 23.798 s. Language options took 657 ms versus 23.310 s. The snapshot returned data without an observed cancellation. Login took 922 ms and access 354 ms, both slightly slower than ST15 (755 and 265 ms). The first and second tables took 2.173 s and 534 ms. Both showed the 24 expected agreements. Do not attribute all differences to the patch from one pair of runs.

## ST21 · Desktop after idle

At 16:59:00, 25 min 16 s after ST20, the 1440 × 900 viewport displayed the dashboard 5.858 s after submit versus 11.909 s in ST16. Login fell from 4.102 s to 512 ms, access from 308 to 268 ms and language options from 3.474 s to 1.648 s. The previous desktop trace retained only the slowest reads and has no exact branch times to compare. This run recorded options at 248 ms and the selected branch at 261 ms. Both tables showed 24 rows. No manual refresh or duplicate login.

## ST22 · Recovery and combined evidence

The separate desktop session reset the first Authorization/me and Dashboard/Snapshot GETs in the browser. Both replacements returned 200. Recovery took one login, displayed the dashboard and rendered both tables. This simulates connection loss on the client. It does not simulate a failed subscription check or an HTTP 503.

All times are milliseconds. Form starts at navigation. Dashboard starts at submit and includes login. API durations are for successful responses. Branch columns cover CurrentBranch/Options and CurrentBranch/Mine. Runtime is the UI translation request. Table timings end after 24 rows are present and the busy flag clears. Concurrent intervals overlap.

| Run | Form | Login | Access | Options | Mine | Language | Runtime | Snapshot | Dashboard | Table | Repeat |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ST19 rollout | 4936 | 4352 | 2703 | 333 | 2282 | 2051 | 1375 | 529 | 10752 | 3014 | 825 |
| ST20 mobile | 5773 | 922 | 354 | 236 | 236 | 657 | 1060 | 676 | 6125 | 2173 | 534 |
| ST21 desktop | 5658 | 512 | 268 | 248 | 261 | 1648 | 1100 | 806 | 5858 | 2627 | 728 |
| ST22 resets | 4423 | 435 | 234 | 445 | 247 | 2438 | 1325 | 488 | 6738 | 3238 | 645 |

- Four verified trial sessions, four login POSTs and four dashboards with data. No HTTP 503, observed API 4xx/5xx, uncaught page exception or horizontal page overflow. Each run exposed 17 distinct branch choices with the selection included and eight active languages including the default. No duplicate or missing agreement IDs across the expected set in each of eight reads. Each contained one open item and no missing branch, customer or plate labels.
- All 304 script checks per session matched. After the idle tests both roots and both main bundles returned 200. The ERP and portal main bundles matched their local SHA-256 values. This verifies the portal package only. The sign-in path exercised was ERP.
- Anonymous preparation calls carried no authorization, cookies or referrer. Sites 74 and 81 returned 204 and site 10 returned 200 each time. Opaque probe bodies showed ERR_ABORTED after response headers. Recorded preflights returned 204 in 1–11 ms. The browser also logged failed requests during the deliberate realtime and external resource exclusions. The two injected resets are counted separately.
- Keep O-22 and the previous dashboard timeout under observation. The rollout login still took 4.352 s, and language options varied from 657 to 2438 ms. No worker start events, server breakdown or internal subscription timings were available. If delays return, correlate these reads with request and dependency timings before assigning a root cause. D12 remains indicative. Financial approval and external device and print checks remain open.

## ST23 · Verification of the committed release

On 18 December 2026, Backend [8bd00aaf](https://github.com/hhelwany/SiGma/commit/8bd00aafcda73ebf200c35f89d76249f2aefbe17) on Test and Angular [6392a804](https://github.com/hhelwany/SiGmaAngularFrontEnd/commit/6392a8043f28da6492e4f1150ce958eaf5623871) on master matched their remote heads. The phase evidence through ST22 was pushed as cb91b94. The standard trial deployment ran from 17:10:26 to 17:18:35 Cairo time with clean application trees. All five targets completed with zero Web Deploy warnings. Compiler, dependency and bundle size warnings remain. No database migration.

| Immediate check | Login POST | Access | Submit to dashboard | First table | Repeat |
| --- | ---: | ---: | ---: | ---: | ---: |
| Desktop 1440 × 900, first after deployment | 4989 ms | 292 ms | 10133 ms | 2868 ms | 588 ms |
| Mobile 390 × 844, following desktop | 775 ms | 236 ms | 4083 ms | 2436 ms | 747 ms |

These are consecutive smoke tests using the ST19 browser protocol. The mobile run used a fresh browser context with services already warm. Both sessions completed with one login each, all 304 script checks matched per run, and no 503 or horizontal overflow was observed. A pending desktop snapshot was canceled and the replacement returned data. Both sessions had 17 unique branch choices including the selection and eight active languages including the default. All four tables showed the expected 24 distinct leases. Both UI roots and main bundles returned 200 and the bundle hashes matched local builds. The portal check covered its package only. Keep the separate idle measurements and acceptance status above.
