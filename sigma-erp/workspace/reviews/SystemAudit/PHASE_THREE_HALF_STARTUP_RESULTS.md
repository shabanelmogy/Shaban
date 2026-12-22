# Phase 3.5 · First use after idle

18 December 2026 · Trial retest completed · monitoring and performance follow-up open · [Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Performance protocol](PERFORMANCE_AND_RECOVERY.md) · [Hosted release baseline](evidence/Z3-20261218-09/README.md)

## Scope and contract before implementation

| Concern | Owner and reference | Acceptance |
| --- | --- | --- |
| PF07 · First visible sign-in | UI1, UI26, app.routes.ts, AuthGuard, AuthService and the protected layout | Match the stored session before loading private routes. Preserve the internal destination, parameters and fragment, login behavior, explicit logout and the activation check. No change to permission checks or the form. |
| PF08 · Service start | Master5, StartupWarmupService, Program.cs and hosted ERP profile | Overlap existing one-time initialization with passive service startup. No user identity on the preparation requests, new access rights, data writes, keepalive interval or gate on sign-in. Keep profile URLs in settings. |
| PF09 · Dashboard and first read | Master7, DashboardSnapshotService, LeaseAgreementService and the previous O52–O54 sample | Separate preflight, authenticated read and render. Check counts and repeat reads. Preserve user-scoped caches and financial behavior. No tenant data in evidence. |

D12 remains indicative. Use verified local QA resources for repeated tests and small read-only samples on the shared trial host. ST01–ST05 excluded recycles, hosting settings changes, migration, merge and deployment. The separately authorized trial deployment starts at ST06. Existing acceptance gates stay open.

## Implementation and findings

- **PF07.** The protected route now matches the stored session before downloading the workspace. Activation still checks the session. Dashboard code loads on its own route. The return target retains the query and fragment. A missing session at the root returns to the dashboard after login. No change to API authorization.
- **PF08.** HostedDevelopment starts one optional GET per service on a fresh page load. Site 74 and site 81 expose an empty trial-only startup response. Site 10 uses the existing health path. Anonymous requests have a 30-second timeout, omit credentials and referrer, and cannot block the form. No timer, database migration, stored session or health payload is required. The existing ERP warm-up runs in the background only in this profile. Production and Development still wait. Scope failures are logged without exposing configuration. No change to the subscription access decision.
- **PF09.** The first hosted ERP preflight alone took 26.279 seconds. The subsequent list took 2.855 seconds. The model was the dominant stage in the separate local measurement. These observations do not establish the same cause on IIS. Dashboard snapshot already uses the existing context-aware reference cache. No new cache for permissions, tokens or tenant results.
- **Session regression.** The translation test double did not support PrimeNG configuration. After repairing it, a tenant-switch test caught a deferred RTL stylesheet removal. Remove the document head link immediately during an LTR transition. The original isolation assertion remains in place. Translation service injection follows the Angular lint rule.

[Timing tables and verification](evidence/Z35-20261218-01/README.md) · [Attempts](QA_EXECUTION_TRACKER.md#startup-01) · [Progress](QA_PROGRESS_DASHBOARD.md)

## Local outcome

Three alternating comparisons per path. Median time to the visible login button fell from 1,189 to 522 ms at the root and from 1,147 to 452 ms on a protected lease URL. Direct login was similar at 435 and 445 ms. Root JS requests fell from 265 to 35. The initial bundle still exceeds the configured budget. The ERP service returned from StartAsync in under 3 ms locally, while its actual preparation still took 10.6–13.2 seconds.

The final UI with the current hosted APIs showed the dashboard and all 24 filtered leases at 1440×900 and 390×844. Trial startup requests were intentionally blocked. All 181 scoped client tests and 47 scoped server tests passed. These were pre-release checks.

## ST06–ST12 · Hosted outcome

[Deployment and measurements](evidence/Z35-20261218-02/README.md) · [Tracker](QA_EXECUTION_TRACKER.md#startup-hosted)

The standard five-site publication completed at 06:51:54 Cairo time. Web Deploy reported no errors or warnings. New ERP scripts matched the locally tested build. The first login after publication returned 503 in 29.002 s. A subsequent attempt succeeded. After a separate quiet period of nearly six hours the desktop login succeeded but the dashboard timed out after a failed ERP read. No HTTP status or exact path was captured for that read.

| Complete session after QA inactivity | Login HTTP 200 | Submit to dashboard | Filtered list | Repeat |
| --- | ---: | ---: | ---: | ---: |
| Mobile emulation after 25 min | 9.213 s | 45.785 s | 15.250 s | 3.110 s |
| Desktop after 36 min | 0.655 s | 11.540 s | 4.479 s | 0.907 s |

Every completed list showed the expected 24 rows. Four out of six browser visits completed both reads. The two separate direct logins and reads passed. One mobile access check took 25.811 s. Script interception, different network conditions and unconfirmed process age prevent a controlled first-use speed comparison. Performance and reliability remain open.

## ST13–ST17 · Follow-up release and recovery

[Evidence and measurements](evidence/Z35-20261218-03/README.md) · [Tracker](QA_EXECUTION_TRACKER.md#startup-retest)

The five-site trial rollout completed at 14:41:59 Cairo time on 18 December. All 324 scoped tests passed. Security and Subscriptions now prepare their EF models in the background on trial. Security allows 20 seconds instead of 10 for each of the two bounded subscription GET attempts. This may increase the wait if the service stays unavailable. ERP reuses endpoint definitions and skips the unused message catalogs for self-access while rechecking user grants and branch scope. Angular overlaps the access read with shell loading and allows one guarded retry for transient startup GET failures.

| Attempt | Login | Self-access | Submit to dashboard | 24-row table | Repeat |
| --- | ---: | ---: | ---: | ---: | ---: |
| First desktop after deployment | 3.552 s | 11.069 s | 21.587 s | 10.428 s | 0.959 s |
| Mobile emulation after 44 min | 0.755 s | 0.265 s | 27.292 s | 2.132 s | 0.483 s |
| Desktop after 25 min | 4.102 s | 0.308 s | 11.909 s | 4.108 s | 0.833 s |

All three visits and the separate connection-reset test completed without a 503, duplicate login or dashboard timeout. The deliberately interrupted access and dashboard reads recovered without manual refresh. All eight list reads returned and rendered the expected 24 agreements.

Both idle access checks finished in under a third of a second. First access immediately after deployment still took 11.069 s. The mobile dashboard improved from 45.785 s in ST09 but remained slow during parallel branch and language reads lasting about 24 seconds. Desktop dashboard time was close to ST11. Investigate the overlapping branch and language requests with server traces before attributing the delay. No confirmed IIS recycle or formal D12 sign-off.

## ST18–ST22 · Branch and language loading

[Measurements and limitations](evidence/Z35-20261218-04/README.md) · [Tracker](QA_EXECUTION_TRACKER.md#startup-branch-language)

Removed unnecessary API message lookups from four structured GETs. The branch list keeps tenant-aware sorting. Language options load once in their controller. The change leaves branch authorization, session boundaries and writes in place. All 76 scoped backend cases passed. All five trial packages were published on 18 December at 16:07 Cairo time.

| Submit to visible dashboard | Previous | Current | Login | Access | Branch options / mine | Language |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| First desktop after rollout | 21.587 s | 10.752 s | 4.352 s | 2.703 s | 333 / 2282 ms | 2051 ms |
| Mobile after idle | 27.292 s | 6.125 s | 922 ms | 354 ms | 236 / 236 ms | 657 ms |
| Desktop after idle | 11.909 s | 5.858 s | 512 ms | 268 ms | 248 / 261 ms | 1648 ms |

Four sign-ins completed without 503 or repeat POST. Both injected GET resets recovered. All eight tables contained the 24 expected agreements. Each idle gap was about 25 minutes. The previous mobile gap was 44 minutes. First sign-in after publication was slower than ST14, and language latency still varies. The samples do not isolate the server cause or establish D12 compliance. Continue monitoring the intermittent failures and keep independent acceptance open.

## Follow-up protocol for the next build

1. Record the deployed revision and exact process start times if available. Verify that trial GETs to sites 74 and 81 return 204 and that GET /health on 10 still succeeds. Verify browser policy on 75. Do not send session material on these calls. The GETs start work and do not certify readiness.
2. Compare independent idle periods with the same filters, browser widths and known build. Capture OPTIONS and login separately, then snapshot, visible dashboard, first and repeated lease loads. Record failed requests, retries and any 503. Obtain process start, server timing and dependency logs if available. Measure the internal subscription check separately from the health probe.
3. Confirm the 24-row cohort, session isolation and authorization again. For formal thresholds follow [D12](PERFORMANCE_AND_RECOVERY.md#targets). No performance sign-off from the small samples. Financial review, physical device, printer and Arabic print acceptance remain independent.
4. To roll back, restore the matching prior UI bundle and the corresponding ERP, Security and Subscription API builds. No database rollback is necessary. StartupWarmup:Enabled controls optional ERP work independently of browser requests.

<a id="fx-recheck-19"></a>
## 19 December 2026 · FX-H11 follow-up on the trial sites

The 3.7 browser run saw a connectivity alert and a saved-translation load failure after idle. Reload recovered. The failing HTTP response was not captured. Before the bill-message deployment, startup on 74 and 81 returned 204 in 594 and 860 ms. Health on 10 and the root on 75 returned 200 in 699 and 600 ms. Language options took 848 ms. English and Arabic returned 200 in 2557 and 2866 ms.

After the site 74 publication, the first measured authenticated read of bill 14 returned 200 in 25,691 ms. Two subsequent reads of the same route took 929 and 578 ms. Warm probes on 74 and 81 returned 204 in 519 and 754 ms. Sites 10 and 75 returned 200 in 753 and 590 ms. English and Arabic both returned successful payloads in 3423 and 2830 ms with correct direction flags and the site 75 origin allowed. Decoded response sizes were 1,056,012 and 1,309,045 bytes. These samples do not measure wire compression or isolate the cause of latency. This was a post-deployment read, not an independent idle interval or a measured login. Keep FX-H11 open until an idle browser run captures the request, response and retry. No 503 was observed in these probes.

### Warm preflight on 19 December

The language bootstrap requests Language/Options before Localization/Runtime. Both keep the read during navigation. The shared HTTP error interceptor displays the offline dialog on a status-zero response even when the request opts out of normal error dialogs. The translation service separately retains existing text and surfaces the load error. Both notices can therefore have one cause. The original network event was not captured.

With site 75 as Origin and GET requesting authorization and x-skip-error-interceptor, OPTIONS on 74 returned 204 for options, English and Arabic in 559, 403 and 419 ms. All three allowed the exact origin, GET and both requested headers. These preflights sent no credentials. The next idle capture must separate both OPTIONS requests, the two GETs, any browser cancellation and the gateway response.

<a id="pf09-cold-retest-19"></a>
## 19 December 2026 · authenticated idle retest

The five hosted entry points responded during the same check. Site 74 startup returned 204 in 416 ms, site 81 startup returned 204 in 659 ms, site 10 health returned 200 in 642 ms, site 75 root returned 200 in 533 ms, and site 14 root returned 200 in 1154 ms. After a 35-second idle interval, a fresh login on site 81 returned 200 in 1014 ms. The first authenticated Dashboard/Snapshot ownership own and fleetType rental read on site 74 returned 200 in 25,338 ms. A second ownership all and fleetType all read returned 200 in 1,069 ms. Language options returned 200 in 441 ms and the English runtime dictionary returned 200 in 2,463 ms.

No 503 appeared. The first filtered snapshot remains the measured slow path. These two reads do not justify a performance sign-off. The likely warm-up effect remains a follow-up for PF09 and FX-H11.

<a id="pf09-repeat-19"></a>
## 19 December 2026 · repeated idle comparison

A second isolated run logged in after 35 seconds of inactivity and then requested the same dashboard filters. The first all/all read returned 200 in 572 ms, the following own/rental read returned 200 in 460 ms, and the repeated all/all read returned 200 in 454 ms. This run produced no 503. Together with the earlier 25,338 ms filtered read, the evidence points to an intermittent cold-path delay rather than a consistently slow filter. Keep PF09 open for process-level timing instead of adding a cache based on this small sample.

<a id="pf09-browser-19"></a>
## 19 December 2026 · Browser sign-in after session expiry

Chrome reached the dashboard route on site 75 in 3,237 ms from initiating the sign-in click after the previous session expired. This interval includes browser automation and route navigation. It does not measure the snapshot API or time to final paint. The dashboard subsequently showed 63 vehicles and 4 open agreements for Demo Branch 02 at 1440×675 and 390×844 in the same session. Document widths were 1440 and 390 CSS pixels respectively. Restored the viewport. A browser dialog interrupted the [statement follow-up](PHASE_THREE_SEVEN_CURRENCY.md#fx-workbook-19). No verified process restart or independent mobile login in this sample.

At 08:09 Cairo, sequential anonymous GET probes returned 204 on 74 startup (452 ms), 200 on 75 root (664 ms), 204 on 81 startup (797 ms), 200 on 10 health (745 ms) and 200 on 14 root (760 ms). No 503 in these probes. These requests do not exercise authenticated dashboard reads.

The ERP ErrorLogsMiddleware captures unexpected exceptions and 5xx responses. A successful 25,338 ms response does not enter that log. DashboardController.Snapshot delegates to GetSnapshotAsync without its own duration breakdown. For the next slow sample, correlate UTC request time, server process start, access and subscription reads, SQL duration and total request time. FX-H14 and FX-H16 track the same slow sample. No new evidence of a second incident or a confirmed cause. PF09 and FX-H11 remain open.

### Site 74 recycle and startup investigation · 22 December 2026

| Scope | Evidence and owner | Change boundary |
| --- | --- | --- |
| PF08 trial startup | StartupWarmupService, Program.cs, Master5 service performance | Isolate EF and mapping startup work, retain cancellation, existing access rules, EF filters and the bounded SQL open. No tenant data or keepalive. |
| Diagnostics | IIS stdout and API logging | Keep warnings, failures, aggregate process counters and startup timings. Remove successful SQL command text from hosted development logs. |
| PF09 reads | Same hosted demo and four existing voided notes | Compare browser, permission and note reads and worker continuity. Preserve demo data and posting status. No approval, financial writes or production changes. |

#### Incident reconstruction

[Sanitized time series](evidence/Z35-20261222-74/server-api.json) and [original transaction evidence](evidence/NOTES-20261222-03/cycle.json). Times are UTC. Only operational log metadata, aggregate events, measurements and test document IDs are retained.

Three concurrent reads of debit 32 returned 503 at 11:40:19 in 205–210 ms. The work immediately before this included a successful approval and detail reads, so this was during active use. The site 74 stdout for the process started at 11:36:09 ends with a graceful application shutdown message and has last-write time 11:40:19. A replacement process started at 11:40:20. The same three reads returned 200 on retry after 25.64–27.18 s. No approval was replayed. No unhandled exception signature was found in the outgoing stdout.

The correlated process transition explains the unavailability window and the subsequent cold delay. The 503 issuer and the reason the host stopped the old process are unconfirmed. The old API had no dedicated 503 marker. A process can be stopped for several reasons, and the application can separately return 503 when it cannot verify subscription access. Neither a memory limit, a provider restart nor a particular SQL query is established by these logs.

#### Mitigation deployed to the trial

Only site 74 was updated. Web Deploy reported five changes and zero warnings. The API package was prepared from the isolated previous build tree plus Program.cs and StartupWarmupService.cs. Hashes for Business, DataAccess, Helpers, Repos and ViewModels matched the previous package. No hosting pool settings, database schema, authorization or financial policy changed.

| Process started | AutoMapper | EF model | SQL open/close | Total shared preparation |
| --- | ---: | ---: | ---: | ---: |
| 11:36:09 before | 3.31 s | 14.68 s | 0.27 s | 18.42 s |
| 11:40:20 before | 3.78 s | 15.98 s | 0.26 s | 20.25 s |
| 12:22:27 after | 3.88 s | 16.89 s | 0.24 s | 17.14 s |

The trial prepares EF and mapping in parallel using separate dependency scopes, retaining cancellation and awaiting both. Model construction is still the largest stage. The combined time was 1.28–3.11 seconds lower in this sample. This is an observed difference across starts, not an SLA. Global tenant and branch filters were retained. [EF compiled model limitations](https://learn.microsoft.com/en-us/ef/core/performance/advanced-performance-topics#compiled-models) rule out dropping those filters for startup speed.

The outgoing process logged 2,839 successful SQL commands and wrote 11,187,803 bytes in roughly four minutes. This is avoidable I/O and an operational concern. There is no evidence that the log volume triggered the shutdown. HostedDevelopment now omits these successful SQL command messages, retains warning and error logs and records startup/shutdown counters, memory snapshots and application-generated 503 events. Process logs are external to the timing runner. New metrics cannot be applied retroactively to the earlier incident.

A Release run of SiGma.BranchAccess.Tests filtered to StartupWarmupTests, ErpPlanAccessTests and DatabaseLocalizationMiddlewareTests passed 12 tests with none skipped. The new test exercises simultaneous setup, separate scopes, waiting and optional failure handling. The existing non-trial startup order is unchanged.

#### Demo verification and follow-up

The runner used Chrome against hosted site 75 with its normal security endpoint on 81 and site 74 API calls. The browser blocked note mutations. Each visit checked the saved ID, void flag, party and visible name and number for credit 75/76 and debit 32/33 across 1366×768 and 390×844 emulation. It matched the served Angular entry and did not substitute local JS or inject failures. Separate authenticated GETs read the approval state, detail and voucher lines of debit 32 concurrently.

| Sample | Login click to dashboard | First access GET | Median of 12 detail visits | Longest of three parallel reads |
| --- | ---: | ---: | ---: | ---: |
| Before release, running worker | 9.22 s | 304 ms | 876 ms | 652 ms |
| Immediately after deployment, new worker | 23.49 s | 18.61 s | 777 ms | 873 ms |
| Warm repeat | 4.78 s | 243 ms | 677 ms | 578 ms |
| Same browser 250 s later | Same session | 225–243 ms during polling | No new navigation | 709 ms |
| After 304 s without runner traffic | 5.14 s | 242 ms | 664 ms | 727 ms |

All three post-deployment sign-ins succeeded. All 36 post-deployment detail navigations showed the intended record with a single detail request, and all 12 concurrent checks of the three affected routes succeeded with HTTP 200. The three measured browser runs reported no HTTP failures, navigation read interruptions or page errors. The latest available worker log was still the one started at 12:22:27 after the last check at 12:33:16. It contained no shutdown marker, no application 503 marker and zero successful EF command messages at inspection. Its size was 3,394 bytes. The pre- and post-release workloads differed, so log size is not a throughput benchmark. The build had compiler warnings, the deployment reported none. Site 74 remained slow on the first authenticated access after deployment.

The 250-second session included background permission refreshes. The separate five-minute interval closed the test browser entirely. The test runner sent no requests to the demo during that interval. Other users' traffic and the IIS idle timer were not controlled. These observations are different from a forced cold start. The POST used for authentication was never replayed automatically. No financial records, settings or customer data were changed during the investigation.

#### Remaining hosting evidence

PF08 mitigation is deployed. PF09 and the operational 503 investigation remain open for the IIS trigger and cold-login latency. No provider support request was sent. The Web Deploy account provided access to site stdout. There was no authenticated hosting panel session or host-level WAS event export in the available workspace. The [IIS recycling reference](https://learn.microsoft.com/en-us/iis/configuration/system.applicationhost/applicationpools/add/recycling/) describes recycle reasons and logging. The [provider's pool management guide](https://www.smarterasp.net/support/kb/a2440/why-use-a-dedicated-application-pool-for-each-website.aspx) describes per-site isolation where supported. These are diagnostic references, not proof of this account's limits.

For a hosting support case, request the following information for site 74 only.

> Please correlate 22 December 2026, 11:40:19 UTC (13:40:19 Cairo), plus or minus two minutes, with the WAS application pool recycle/stop event, HTTPERR reason, IIS sc-status/sc-substatus/sc-win32-status, ANCM stop event and any provider resource limit or maintenance action. The process logged a graceful shutdown during active requests, three reads returned 503, and a new process started one second later. Please identify the initiating event and whether the site's pool is shared. Check the configured thresholds and actual usage at that time before recommending a change.

After the provider confirms a cause, change only the implicated policy and repeat an authenticated sample past the relevant threshold. The previous verified site 74 package remains available for rollback. No pool change or keepalive workaround was applied.

### App Pool panel follow-up · 22 December 2026

The SmarterASP.NET customer panel was opened for a read-only follow-up. The Pool Manager view was not reached because the Edge ControlPanel tab was replaced during manual browser interaction. The deployment account also rejected read-only `appHostConfig` and `appPoolConfig` access. Therefore the site 74 pool name, idle timeout, recycle thresholds, start mode and rapid-fail settings remain unverified. No hosting setting changed. See [the panel review note](HOSTING_POOL_PANEL_REVIEW_2026-12-22.md).