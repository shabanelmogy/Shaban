# Z35-20261218-01 · First-use observations

18 December 2026, Cairo. [Results](../../PHASE_THREE_HALF_STARTUP_RESULTS.md) · [Tracker](../../QA_EXECUTION_TRACKER.md#startup-01). Release baseline at Backend 1a40f2e8 and Frontend e86aca4b. Candidate means local working changes on these revisions. Values are milliseconds unless otherwise labelled.

## ST01 · Deployed baseline

A quiet interval of about 40 minutes since the previous QA exercise. Other traffic and process age were unknown. No forced restart. HTTPS sign-in on site 81 and authorized trial GET on site 74. Session state changes at sign-in only. Site 10 answered GET /health with 200. That check alone says nothing about subscription lookup latency.

| Request | First HTTP | First ms | Repeat HTTP | Repeat ms |
| --- | --- | --- | --- | --- |
| Security OPTIONS | 204 | 2380 | — | — |
| Session POST | 200 | 10020 | 200 | 1051 |
| ERP OPTIONS | 204 | 26279 | — | — |
| Filtered LeaseAgreement GET | 200 | 2855 | 200 | 741 |

Both reads contained the expected 24 distinct demo rows including one open agreement. No 503 in these observations. The preflight was measured separately and did not execute the list query. It is insufficient to attribute the full delay to hosting, EF, Security or SQL. No live change in this run.

## ST02 · Fresh local processes

Release build, .NET 10, trial environment, real dependency injection and a verified LocalDB QA database. Run the same isolated service in three new processes per revision. Start the clock immediately before StartAsync and wait for the background task to finish before disposing the provider. Connection open and close only. Excludes booting the whole application, network transfer, tenant reads and IIS. Values rounded except the candidate return time.

| Run | StartAsync return | Mapper | EF model | SQL open | Completion |
| --- | ---: | ---: | ---: | ---: | ---: |
| Baseline 1 | 9847 | 53 | 9363 | 417 | 9847 |
| Baseline 2 | 9416 | 41 | 9021 | 344 | 9416 |
| Baseline 3 | 9262 | 39 | 8908 | 306 | 9262 |
| Candidate 1 | 2.61 | 45 | 9548 | 2344 | 11958 |
| Candidate 2 | 2.89 | 34 | 9876 | 634 | 10565 |
| Candidate 3 | 2.44 | 30 | 12750 | 447 | 13247 |

Preparation still costs time. Some builds ran concurrently, so the completion numbers cannot establish a speed gain. Early requests using the model can still wait. A separate in-memory HTTP test used both applications with local connection overrides, temporary keys and warm-up disabled. GET /startup gave 204, empty body and Cache-Control no-store in both trial applications. With the Production profile ERP returned 404 and Security returned 401. An initial probe linked stale binaries and was discarded after verifying build dates and rerunning with the tested assemblies. No external listener was needed.

## ST03 · Browser before session restoration

Chromium, fresh context per path, no service worker. Alternate the old local trial output and the candidate build three times. Use a loopback static server, intercept external traffic, delay the trial probes by 3 s and abort them. Record performance.now when the submit button becomes visible. Count requested JS files and raw script bytes served by then, excluding styles, fonts and compression. These are form timings only.

| Signed-out entry | Baseline ms | Candidate ms | Median before → after | JS requests | JS bytes |
| --- | --- | --- | --- | --- | --- |
| Root | 1188, 1189, 1240 | 556, 499, 522 | 1189 → 522 | 265 → 35 | 6,684,473 → 4,738,878 |
| Direct sign-in | 435, 438, 435 | 445, 448, 441 | 435 → 445 | 35 → 35 | 4,738,115 → 4,738,878 |
| Lease link with branch filter | 1147, 1134, 1175 | 452, 457, 450 | 1147 → 452 | 301 → 35 | 7,443,508 → 4,738,878 |

No page exceptions. Direct sign-in showed no speed improvement. Every candidate context attempted the three preparation GETs without an authorization header or cookie. An earlier prototype combined no-cors with redirect error and emitted no network requests. The final browser checks observed all three with redirect follow. All return targets matched the baseline. Router tests independently cover the fragment and stored-session match.

## ST04 · Candidate UI, deployed trial APIs

Serve candidate HTML, JS and styles locally through browser interception at the trial origin. Abort each preparation GET, check it has no credentials or referrer, and allow one HTTPS login and read-only ERP access per viewport. Block realtime negotiation POSTs and all other writes. Measure elapsed times from submit to route, snapshot response and visible dashboard timestamp. Restart the clock when navigating to filtered leases. These single observations include network and browser work. They are not a cold vs warm comparison between devices.

| Chromium viewport | Signed-in route | Snapshot HTTP 200 | Dashboard visible | First visible lease row | Rendered / total |
| --- | ---: | ---: | ---: | ---: | ---: |
| 1440 × 900 | 2652 | 4742 | 4799 | 1599 | 24 / 24 |
| 390 × 844 | 1940 | 2871 | 3168 | 1158 | 24 / 24 |

Both logins and both list responses returned 200. Both screens showed demo labels, no page exceptions and no horizontal page overflow on the list. Three clean startup requests and four blocked realtime negotiations per context. Realtime connectivity was excluded from these read-only tests. This is browser emulation using the existing hosted services. The new backend has only been exercised locally.

## ST05 · Regression

- Release test filters passed 6/6 for trial start behavior, disabled warm-up, failure containment, synchronous startup in other profiles and lease projection boundaries. Platform passed 41/41 covering Security, subscription access, trial endpoints and hardening.
- Angular headless run passed 181/181 for auth, translation session cleanup, dashboard and lease agreements. The first run had four translation test setup failures. After adding the missing PrimeNG mock method, the remaining test caught a deferred RTL link removal during a company switch. The final run kept the original assertion.
- ESLint passed for the seven changed TypeScript files. The hosted-development build completed with existing size warnings for the initial bundle and six stylesheets. Keep this separate from the route download savings. Further work should start with profiling the initial bundle.
- No migration, business writes, production rollout or forced idle cycle. Physical phone, printer, financial and Arabic print acceptance remain open. D12 is indicative. No percentile, general availability or hosted improvement claim.
