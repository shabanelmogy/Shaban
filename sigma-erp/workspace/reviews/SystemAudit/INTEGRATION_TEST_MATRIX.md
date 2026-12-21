# Integration tests for the five hosted sites

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-14 · phase zero evidence linked |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

The [profile comparison](PHASE_ZERO_AUDIT_RESULTS.md#profiles) covers configuration and local artifacts for I01, I09 and I12. The [second cycle](PHASE_ZERO_AUDIT_RESULTS.md#runtime) records effective local stores and hosted HTTP responses. The [trial follow-up](QA_EXECUTION_TRACKER.md#hosted-runs) confirms hosted access. [Cycle 04](QA_EXECUTION_TRACKER.md#close-runs) records I07 workbook comparisons, I08 browser results and I09 on Edge. I12 is deferred for this trial only, with the failed artifact check retained. I06 and I11 were not exercised in phase zero. The [hosted upgrade check](FINAL_ACCEPTANCE_REVIEW.md#zg03-hosted) covered both builds for I10. The [real inactivity check](FINAL_ACCEPTANCE_REVIEW.md#zg03-real-idle) completed I08 on the demo.

Start with the [single start checklist](EXECUTION_READINESS.md#start). Use the [platform ledger](PLATFORM_QA_MATRIX.md) to expand the 12 integration checks at route level. Follow [RC05 and RC06](PERFORMANCE_AND_RECOVERY.md#recovery) for registration and interrupted reads.

## Environment record

| Site | HostedDevelopment baseline | Required connection |
| --- | --- | --- |
| 14 · Customer portal | HTTPS | Login to 81. Public and protected data to 10. No direct browser call to 74. |
| 81 · Security | HTTPS | Accept configured 14 and 75 origins. Resolve entitlement through 10. |
| 10 · SubscriptionAPI | HTTPS | Accept 14. Validate portal access with 81. Use the configured trial ERP address for provisioning and usage. |
| 74 · ServerAPI | HTTP temporarily | Accept 75. Use HTTPS for 81 and 10. |
| 75 · Angular ERP | HTTP temporarily | Use 74 for ERP data and HTTPS on 81 for login and renewal. |

Record the profile and actual origins for each build. The [deployment guide](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGmaCustomerPortal/DEPLOYMENT-AR.md) describes the intended routing. This trial requires synthetic accounts and non-sensitive fixtures. Use isolated doubles for outage, expiry, replay and fault injection. The mixed scheme cannot establish production readiness. Re-run against HTTPS everywhere before production acceptance.

## Independent checks

| ID | Journey and setup | Expected result and evidence |
| --- | --- | --- |
| <a id="i01"></a>I01 | Build and origin check | Compare each API package, environment name and client build with its selected profile. Verify required integration settings by presence and equality locally without logging their values. Missing or inconsistent settings block the run before upload. |
| <a id="i02"></a>I02 | Portal login | From 14 open /admin/login and sign in normally as a test operator. Verify the login request targets 81, then the overview request targets 10. Record method, sanitized path, response class and displayed data. A public catalogue response cannot prove operator access. |
| <a id="i03"></a>I03 | Portal data | Seed one known company, a plan and a provisioning step. Compare /admin/overview, /admin/catalogue and /admin/provisioning-steps with expected counts on 10. Check session validation on 81 in the application evidence. An approved preflight alone is insufficient. |
| <a id="i04"></a>I04 | Identity dependency unavailable | Simulate an unavailable validation service after successful login. Protected data shows an unavailable state for 503, separate from an empty list, 401 reauthentication or 403 denial. Recover and retry without duplicate writes. |
| <a id="i05"></a>I05 | Entitlement unavailable | Run [T26](END_TO_END_TEST_SCENARIOS.md#t26) for active, expired and unavailable subscription checks. Show distinct outcomes and no unintended grant. Restore availability and compare ERP access with the approved resource map. |
| <a id="i06"></a>I06 | Registration to ERP | Start a synthetic tenant from the portal, follow the saved registration reference through 10, identity on 81 and provisioning on 74, then sign in from 75. Confirm a single company, owner, plan and matching branch. Resume an interrupted run from the same reference. |
| <a id="i07"></a>I07 | Company isolation | Use two authorized test accounts with separate tenant and branch fixtures. Switch through normal UI paths. Verify directory, reports, exported totals and cached results always belong to the current scope. Denied operations leave state unchanged. |
| <a id="i08"></a>I08 | ERP session | Login from 75 through 81 and read a known record on 74. Verify renewal through 81 over HTTPS with Web Locks and with the IndexedDB fallback, including two tabs rotating once. Confirm the same company and branch, active work beyond 30 minutes, warning five minutes before idle expiry, continuation, draft protection and sign-out after a clean reload. See [ZG-03](FINAL_ACCEPTANCE_REVIEW.md#zg03-session). |
| <a id="i09"></a>I09 | Browser and service routing | Check application-issued preflight and actual response for each allowed origin. Compare effective client addresses and server links. No loop on 74 or 75, no HTTPS downgrade on 14, 81 or 10. A transport failure is distinct from an HTTP status. |
| <a id="i10"></a>I10 | Upgrade and cache | Use a prior cached build, then revisit root and deep links after an authorized deployment in an isolated environment. Compare entry document validation, bundle names and targets in a warm tab and a clean profile. Both must load compatible assets without manual cache repair. |
| <a id="i11"></a>I11 | Recovery and retries | Simulate an outage of 74 during a registration and a lost reply during a save. Preserve a resumable status, prevent duplicate companies and verify one result after recovery. Check usage reads fail visibly without inventing a zero. |
| <a id="i12"></a>I12 | Profile isolation | Compare the trial with local and production build outputs. Check no trial-only HTTP destination in production and no private integration settings in browser packages. Record separate results per profile. |

For each hop keep the build, time, responding site, sanitized route, expected and actual status, correlation reference and matching user-visible state. Do not attach raw traffic, authorization headers, passwords, tokens or connection strings. Use [defect triage](DEFECT_REGISTER.md) for mismatches. Stop at the failed dependency and mark downstream cases Blocked.
