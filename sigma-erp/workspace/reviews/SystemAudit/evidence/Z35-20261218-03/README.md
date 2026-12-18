# Z35-20261218-03 · Cold sign-in and protected startup

18 December 2026. [Previous release](../Z35-20261218-02/README.md) · [Phase 3.5](../../PHASE_THREE_HALF_STARTUP_RESULTS.md)

## Contract before implementation

- Keep a single sign-in POST. Repeat only safe reads after transient transport failures. No retry for refusal, invalid credentials, invalid payload or caller cancellation. Preserve the trial tenant and branch boundaries.
- Resolve membership, active actor, signed administration role, grants, plan limits and branches as before. Reuse immutable endpoint definitions only, invalidating on MVC action version changes. No new entitlement or user cache.
- Start the existing access read concurrently with private route downloads. Keep both the child route policy and the server checks. Failed checks remain closed. Bind any delayed retry to the original session. Keep dashboard data scoped to the existing lookup cache.
- Measure startup after publication and after two independent idle periods. Use the same trial account, browser widths, filters and 24-row cohort as ST09 and ST11. Keep login, self-access, snapshot, render and list separate. No migrations or business writes.

## ST13 · Changes and local verification

- Angular starts the existing shared access request from the authenticated route match while the private shell loads. The child policy still requires the returned access state. The initial access read and dashboard snapshot GET each allow a single retry after 750 ms for network failures or 408, 502, 503 and 504. A Retry-After header, an authorization refusal or a changed session prevents replay. The dashboard cache disposes the pending subscription on a context reset.
- ERP prepares an immutable dictionary of assignable endpoint definitions, keyed by the MVC action descriptor version. Editing a returned view model cannot modify it. Actor, role, plan and branch decisions remain request-specific. The self-access controller skips the database translation lookup because it returns stable codes and the UI supplies translations.
- Security and Subscriptions prepare their EF model and open and close a SQL connection in the background for HostedDevelopment. Optional warm-up can be disabled. The two existing subscription verification GET attempts in Security now allow 20 seconds each on the trial host instead of 10. Other profiles retain 10 seconds. This gives a starting service more time and can extend a failed sign-in. Credentials and token issuance are never automatically replayed.
- Release .NET test filters passed 41/41 platform and 61/61 ERP cases. Six initial StaffTimesheet catalog failures came from assuming a single option despite document approval actions. The fixture now selects and asserts the requested operation, including the Activate mapping for HandleActivateAsync. No production staff permission change. Tests include catalog version invalidation, localization bypass, branch snapshots and subscription rejection.
- Chrome Headless passed 222/222 Angular cases including session changes, retry limits, refusal, cancellation and route ordering. The launcher printed a browser shutdown warning after completion. ESLint returned zero on the seven TypeScript files in this follow-up.

## ST14 · Release and first browser session

On 18 December 2026 the standard Publish-Trial.ps1 -Deploy ran from 14:29:51 to 14:41:59 Cairo time. The trial working trees were based on Backend 1a40f2e8 and Angular e86aca4b. Security, Subscriptions, ServerAPI, Angular ERP and the portal reported 6, 9, 13, 1271 and 81 Web Deploy changes respectively, all with zero Web Deploy warnings. Existing compiler and dependency advisories (including NU1902 and NU1903) and Angular size warnings remain separate. The ERP initial bundle was 4.99 MB. No migration, business data update, merge or new commit.

The new ERP main file is main-EBP5QAPY.js with SHA-256 D2A3F3CF74BB39BFFCC1A9F3DE46686F52DB2DA91BBD10A01DC68ADFF50272A2. The browser compared the HTML and every executable script it used against the hosted package before execution. This adds overhead and disables normal browser caching. The harness used the trial tenant with one HTTPS credential POST to site 81 per session. It allowed only approved trial reads on HTTP site 74 and blocked realtime negotiation and external assets. Anonymous preparation GETs were checked for absence of authorization, cookies and referrer. Record statuses from response events separately from canceled opaque response bodies and browser errors caused by the exclusions.

At 14:42:12, without any preceding manual probes, the first desktop visit completed. The three preparation GETs returned 204 on 74 and 81 and 200 on 10. The single login returned 200 in 3.552 s. The earlier release had returned 503 in 29.002 s on this attempt. The self-access GET began about 7 ms after the login response event, before the remaining shell scripts finished. It still took 11.069 s. A dashboard request was canceled before a subsequent successful snapshot. No failed HTTP status or uncaught page error was recorded. Successful completion in one session cannot establish a general availability improvement.

## ST15 · Mobile after idle

The mobile browser started at 15:27:22 Cairo, 44 min 22 s after ST14 ended. The timer resumed later than the planned minimum of 25 minutes. This measures the gap between QA sessions. Other visitors, IIS worker age and recycle events were unknown.

At 390 × 844 the form appeared in 4.585 s. Login and self-access returned 200 in 755 ms and 265 ms. The access request started about 4 ms after the login response event. ST09 had measured 25.811 s for self-access on a different idle cycle. The browser showed the dashboard timestamp 27.292 s after submit, compared with 45.785 s in ST09. The longest parallel requests were CurrentBranch/Options (23.799 s), CurrentBranch/Mine (23.798 s) and Language/Options (23.310 s). A pending snapshot was canceled and replaced. The successful snapshot took 514 ms. The table took 2.132 s to render and 483 ms to repeat. Both responses contained the expected 24 distinct leases and both rendered 24 rows without horizontal overflow.

The lookup cache resets on an owner or language change. The dashboard cancels its prior subscription and reacquires on a context reset. The cancellation timing is consistent with those changes. No server trace attributes the 23-second delay to SQL or an individual service. The three durations overlap and must not be added. Prioritize this shared period when profiling the next slow session.

## ST16 · Desktop after idle

A fresh 1440 × 900 session started at 15:53:14 Cairo, 25 min 17 s after ST15. Login, access and snapshot all returned 200. The table showed 24 of 24 expected leases on both reads. Compared to ST11, self-access was 308 ms versus 425 ms, but login took 4.102 s versus 655 ms. Submit to dashboard was 11.909 s versus 11.540 s. Desktop end-to-end performance did not materially improve in these isolated samples.

## ST17 · Simulated transport loss

At 15:53:55 the browser aborted only the first GET to each of Authorization/me and Dashboard/Snapshot with a simulated connection reset. No changes were made to hosting, other users or live responses. A fresh access GET started about 788 ms after the first failure and a new snapshot GET about 768 ms after the second. They returned 200 in 332 and 495 ms. The dashboard and both filtered lists rendered successfully with one login POST and no manual reload. This is a recovery test, separate from ordinary startup timings.

## Reconciliation

| Attempt | Form | Login POST | Access GET | Snapshot GET | Submit to dashboard | First table | Same search |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ST14 desktop after rollout | 13984 | 3552 | 11069 | 1168 | 21587 | 10428 | 959 |
| ST15 mobile after idle | 4585 | 755 | 265 | 514 | 27292 | 2132 | 483 |
| ST16 desktop after idle | 5151 | 4102 | 308 | 1507 | 11909 | 4108 | 833 |
| ST17 desktop with injected resets | 5442 | 703 | 332 | 495 | 7416 | 2898 | 609 |

Times in ms. Form starts at navigation, dashboard starts at submit and includes login, and table timings end with all rows rendered and the busy flag cleared. Network columns use successful responses. Do not add overlapping durations. For each run all 304 script checks matched. Both roots also returned 200 on a separate check and the two main bundles on sites 75 and 14 matched local output by SHA-256. Each of four sessions had one login POST, a verified trial identity, dashboard data and two successful list reads. All eight lists matched all 24 expected IDs, had one open item and no missing branch, customer or plate labels. No horizontal page overflow, uncaught page error or 503. Browser interception blocks realtime negotiation and external assets. Timings include script checks. A touch viewport emulates mobile. No physical phone or printer was exercised.

The previous failures did not recur, including in the controlled recovery test. Monitor future idle cycles rather than infer availability from four sessions. The intraprocess subscription check, process age and production load were not measured. D12 remains indicative. Independent financial and external acceptance remain open.
