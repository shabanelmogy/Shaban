# Z3-20261218-09 · Hosted trial release and sign-in

Deployment started 17 December 2026 and completed on 18 December, Cairo time. [Execution tracker](../../QA_EXECUTION_TRACKER.md#wave-three-09) · [Findings](../../DEFECT_REGISTER.md#wave-three-09) · [Local baseline](../Z3-20261217-08/README.md)

## O50 · Release identity

| Project | PR | Reviewed head | Merge and target |
| --- | --- | --- | --- |
| Backend | [21](https://github.com/hhelwany/SiGma/pull/21) | 9d84887a | 1a40f2e8 on Test |
| Angular | [44](https://github.com/hhelwany/SiGmaAngularFrontEnd/pull/44) | 773f8de9 | e86aca4b on master |
| Audit book | [3](https://github.com/shabanelmogy/Shaban/pull/3) | eb4a01a | 2ee0610 on main |

Verified the expected heads, clean merge state, successful GitHub merges and identical file trees. No GitHub check runs were listed on those heads. Cycle 08 recorded 378 scoped local tests. These are not counted as hosted tests.

## O51 · HostedDevelopment publication

The first packaging process ended during the ERP Angular build before any upload. A fresh run of SiGma.PublishAll/Publish-Trial.ps1 -Deploy completed all five packages before Web Deploy started. No schema migration or trial data corrections were performed. The pre-existing NuGet build advisories from cycle 08 remain separate from Web Deploy warnings.

| Site | Package | Web Deploy changes | Web Deploy warnings |
| --- | --- | ---: | ---: |
| 81 | Security | 9 | 0 |
| 10 | SubscriptionAPI | 12 | 0 |
| 74 | ServerAPI | 18 | 0 |
| 75 | Angular ERP | 1268 | 0 |
| 14 | Customer portal | 81 | 0 |

Site 75 served main-B7YABZNL.js and site 14 served main-AVCSZYKF.js. Both HTML and JS requests returned 200 and both served main bundles matched the local hosted packages by SHA-256. Sites 74 and 75 retained their approved temporary HTTP configuration. Sites 81, 10 and 14 retained HTTPS.

## O52 · First login and subsequent login

Used the designated trial tenant. Password submissions went only to site 81 over HTTPS. The authorized site 74 requests used a trial bearer token for reads only. Sign-in updates ordinary session state. Timings measure elapsed client request time. The first login followed publication of all three APIs, without a manual warm-up request to the subscription service.

| Request | Status | Elapsed |
| --- | ---: | ---: |
| First console login | 200 | 13402 ms |
| First filtered list | 200 | 27204 ms |
| Later console login | 200 | 979 ms |
| Repeated filtered list | 200 | 654 ms |

Both sessions returned the expected tenant. Each API request allowed the site 75 origin. No 503 occurred in either direct login. The first requests remain substantially slower. No service trace was available to establish whether an internal retry occurred or isolate the historical cause. This is one post-publication sample, not a repeated idle-recycle benchmark.

## O53 · Data loaded with the trial session

Both lease list reads returned 24 distinct matches, one active agreement and zero missing branch, customer or plate labels. Filters included the demo prefix, branch 2 and 1 January 2025 through 3 February 2027. Detail reads returned 200 for agreements 50 and 45 in 1055 and 637 ms, with one charge each and matching totals of 4935.00 and 656.25.

| Invoice candidates for the same 24 IDs | Status | Elapsed | Agreements | Periods | VAT | Total |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Through 17 December 2026 | 200 | 1728 ms | 23 | 35 | 1955.00 | 41055.00 |
| Through 3 February 2027 | 200 | 981 ms | 24 | 38 | 2190.00 | 45990.00 |

The hosted results matched the previous local probe for both cutoffs. No invoice generation, approval or posting was requested.

<a id="browser"></a>
## O54 · ERP browser reads

Launched isolated Chromium Headless Shell 143 sessions at the trial root and navigated to the Angular hash route /#/LeaseAgreement. One session per viewport used the default current-month filter. Another used the same explicit filters as O53 with a page size of 50. All four form submissions issued a single login POST apiece and returned 200. No 503 in six successful logins including the two direct calls. These samples do not guarantee availability.

| Viewport | Current month, returned and rendered | Demo range, returned and rendered | Page overflow | Uncaught page errors |
| --- | ---: | ---: | --- | ---: |
| 1440 × 900 | 3 | 24 | None | 0 |
| 390 × 844 | 3 | 24 | None | 0 |

The demo label was visible in the table. Each session checked 301 script responses against local hosted output before execution. The harness used a placeholder password in the HTTP page, submitted the real credentials only through the HTTPS login request and relayed its unmodified service response. Only reads were allowed on site 74. Realtime hub negotiation was excluded. Browser dimensions emulate a desktop and phone. No physical device or printer was tested.

Earlier automation attempts in installed headless Chrome and Edge tried to upgrade site 75 to HTTPS and ended with ERR_BLOCKED_BY_CLIENT before sign-in. A separate direct /auth/login path was incorrect for this relative-base hash application. Start at [the trial root](http://hassannla-002-site75.ktempurl.com/) or use the hash route. Browser policies that require HTTPS remain a compatibility risk. No browser or hosting policy was changed for users.

Keep financial approval, physical phone and printer testing, and Arabic print review open. No previous approval is closed by this run.
