# Z35-20261218-02 · Hosted trial

18 December 2026 · Cairo (UTC+2). [Phase 3.5](../../PHASE_THREE_HALF_STARTUP_RESULTS.md) · [Baseline](../Z35-20261218-01/README.md) · [Previous release](../Z3-20261218-09/README.md).

## ST06 · Release

The trial release used working changes on backend 1a40f2e8 and frontend e86aca4b. No new commit or merge. The initial attempt to narrow the release was blocked before execution. The unmodified Publish-Trial.ps1 -Deploy ran from 06:46:23 to 06:51:54. All five packages built before upload. The standard script republishes the portal and subscription service as well. No migrations, business data edits or changes to hosting policy. The build retained compiler warnings, existing NU1902/NU1903 dependency advisories and Angular size warnings. The following warnings column only counts Web Deploy.

| Site | Role | Changes | Warnings | Subsequent probe |
| --- | --- | ---: | ---: | --- |
| 81 | Security | 5 | 0 | GET /startup 204, empty, no-store |
| 10 | Subscriptions | 5 | 0 | GET /health 200, no-store |
| 74 | ERP API | 15 | 0 | GET /startup 204, empty, no-store |
| 75 | Angular ERP | 1270 | 0 | Root 200, main-25QJNS35.js matched |
| 14 | Portal | 81 | 0 | Root 200, main-AVCSZYKF.js matched |

All 711 JS files in the prepared ERP output matched the previously tested local candidate by SHA-256. The served ERP main bundle hash was 6960772529C5B6ABA2903CD29D1E3C260CBC1CCA8F63CB8AB2C4547FBD632E54. Both served main bundles were checked against local trial output. These HTTP probes followed the first login attempt.

## ST07 · Release startup and recovery

At 06:52:03 a fresh 1440 × 900 browser visited the root without manual preparation of the APIs. The form appeared in 4,965 ms. The browser issued three anonymous preparation GETs at about 1,278 ms. Security answered 204 in 8,436 ms. The ERP and subscription GETs had no observed response before their 30 s client deadlines. The login POST returned **503** after 29,002 ms. The test waited for navigation and timed out. This was one failed login, not a second server timeout. No dashboard or list was measured in that session. No body was retained.

The three probes succeeded on a subsequent direct check. At 06:54:00 a fresh desktop session signed in with one POST (200, 1,167 ms). The form took 4,418 ms. The dashboard timestamp appeared 32,349 ms after submit, including a successful snapshot response (1,061 ms). The filtered table was populated in 2,509 ms and the same search repeated in 573 ms. Both returned 24 distinct rows and rendered 24. These timings include browser automation and script verification.

The failure is consistent with a slow subscription check. Security uses two attempts for an eligible transient failure of the idempotent lookup, each with a 10 s HTTP timeout, with a default 300 ms pause. Neither the 503 alone nor the separate health endpoint establishes the cause. There is no correlated server trace of either lookup. No automatic replay of login, access bypass or timeout change was made.

## ST08–ST11 · Browser measurements

Fresh Chromium Headless Shell contexts with service workers disabled. Desktop 1440 × 900, touch mobile emulation 390 × 844. Each visit started at the site 75 root. The trial password went only to the HTTPS login endpoint on 81. Only authorized trial reads were permitted on HTTP site 74. The form contained a placeholder. A single HTTPS request per session received the actual trial credential. Verification of the served HTML and each executable script preceded execution. No script mismatch or uncaught page exception. The harness blocked realtime negotiation POSTs and external assets. Browser console network errors from these exclusions were separate from the failed ERP read below. Successful runs checked 303 scripts including 35 before the form. Intercepting scripts disables normal cache behavior and adds overhead, so these times cannot be read as normal cached user timings.

A quiet interval is measured from the end of the preceding QA browser session. No manual warm-up during the interval. Other visitors, workers and the IIS process age were unknown. The first timer returned much later than planned. The recheck initially scheduled for 25 minutes did not produce a run record. The actual later run is recorded instead. No forced restart. No claim that the application pools actually recycled.

| Attempt and Cairo start | Screen | Prior QA quiet time | Form | Login POST | Dashboard | List | Same search |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| ST08 12:54:31 | Desktop | 5 h 59 m 51 s | 5780 | 200 in 12892 | Timeout | — | — |
| ST09 13:21:22 | Mobile | 25 m 03 s | 23549 | 200 in 9213 | 45785 | 15250 | 3110 |
| ST10 13:22:57 | Desktop | Immediate retry | 15786 | 200 in 7080 | 19661 | 5370 | 888 |
| ST11 13:59:38 | Desktop | 35 m 59 s | 6346 | 200 in 655 | 11540 | 4479 | 907 |

All durations in ms. Form is navigation to visible submit. Dashboard is submit to visible snapshot timestamp and includes sign-in. List is route change to 24 rendered rows and idle state. Repeat is search submit to idle state. Do not sum overlapping columns. Each idle period has one sample. The slowest script in ST09 took 14304 ms through the verification harness and the slowest in ST11 took 4298 ms. Neither device speed nor backend speed alone explains the difference.

| Attempt | Startup 74 / 81 / 10 | Authorization/me | Snapshot | First list / repeat |
| --- | --- | --- | ---: | --- |
| ST08 | 12967 / 8139 / 7035 | Not isolated | No request | Not reached |
| ST09 | 12737 / 8221 / 6646 | 25811 | 3809 | 2922 / 1723 |
| ST10 | 707 / 5645 / 5646 | Not separately timed | 1499 | 1515 / 650 |
| ST11 | 2885 / 3218 / 3041 | 425 | 1252 | 1209 / 487 |

Network durations come from browser response events. The anonymous startup GETs carried no token, cookie or referrer and returned 204 / 204 / 200 respectively in these four sessions. The browser also reported aborted opaque response bodies after receiving the headers. This differs from the missing responses on the initial release attempt. Intercepted OPTIONS events showed 204 in 1–2 ms. These events are unsuitable for comparison to direct end-to-end preflight measurements.

ST08 signed in successfully, then an ERP read failed with net::ERR_FAILED before the dashboard requested its snapshot. The 85 s dashboard wait expired. That run logged the request category without a path or HTTP status. Subsequent runs captured the authorization timing separately. The shell waits for access state. A slow successful authorization read on ST09 does not prove the cause of ST08. Investigate both failures independently.

In ST07 recovery and ST09–ST11 the snapshot contained data. The same branch 2 demo filter covered 2025-01-01 through 2027-02-03. Each of eight browser lists returned and rendered 24 distinct expected agreements including one open item, with branch, customer and plate labels present. Both sizes showed the demo label and no horizontal page overflow on the form, loaded dashboard or list. No physical device, realtime channel, print or accounting acceptance was tested.

## ST12 · Direct, already active services

At 14:00:13, after ST11, separate direct calls measured login OPTIONS 204 in 956 ms, login POST 200 in 1143 ms, ERP list OPTIONS 204 in 582 ms and GET 200 in 645 ms. The second login and GET took 933 ms and 879 ms respectively, both 200. Both preflights and responses allowed the trial origin. Both lists matched the cohort. These were warm checks only.

## Disposition

Seven of eight total login submissions succeeded, including two direct calls. Four of six browser sessions reached the dashboard and both list reads. One failed at login and one failed after login. This is a diagnostic sample, not an availability estimate. Keep O-22 and the post-login failure open. Collect correlated IIS process timestamps, Security lookup durations, subscription service timings and the first authenticated ERP read on a later idle cycle. No performance sign-off under D12. The independent acceptance gates remain open.
