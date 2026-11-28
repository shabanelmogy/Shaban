# CustomerMVC slices 1–4 report verification

| Item | Value |
| --- | --- |
| Status | Blocked |
| Owner verification pending | yes |
| Scope | Source and artifact review of the pasted implementation report and current local release candidate |
| Contracts | [Execution review](SUBSCRIPTION_CUSTOMERMVC_SLICES1_TO_4_EXECUTION_FEATURE_REVIEW.md), [IIS redirect contract](SUBSCRIPTION_PORTAL_MVC_REDIRECTS_CONTRACT_FREEZE.md), [retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) |

## Findings

1. **Release gate. The backend candidate cannot be reconstructed from the recorded source pin.** The five local ZIPs match their saved fingerprints and contents. The backend manifest contains 147 working-tree entries, including all 60 tracked changes and 87 of 202 untracked paths. The omitted paths include both in-scope EF migrations and their model snapshot, `PublicTrialInput.cs` and `MvcLegacyUrlGenerationTests.cs`. The base commit and tracked patch cannot recover those files. Pin the complete in-scope source in an immutable revision or archive and tie the publishes and verification evidence to that snapshot. The [local RC review](SUBSCRIPTION_CUSTOMERMVC_LOCAL_RC_FEATURE_REVIEW.md) records the same release gap.
2. **P2. A contact-correction conflict can incorrectly report that a Security identity exists.** A contact correction receives HTTP 409 while the resume lease is live, including before identity creation. The Angular wizard sets `linkedConflict` for every contact-correction 409, and its bilingual message asserts that an identity already exists and the contact was restored to those linked values. The operator can be led to abandon a correction that is available once the current attempt fails. Distinguish an active write lease from a linked identity in the response and wizard feedback. Evidence: `SigmaBackend/SiGma.SubscriptionAPI/Services/TenantRegistrationService.cs:56–63,117–125`, `SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create.component.ts:332–347`, and `SiGmaCustomerPortal/src/app/modules/i18n/vocabs/operator-en.ts:107`.
3. **P2. The positive hosted sandbox renewal case needs an explicit host-environment prerequisite.** Phase 5 case 8 calls for a successful AED renewal with the sandbox setting enabled. The service additionally requires the ASP.NET Core `Development` environment. Record the actual host environment, run the positive case on the approved development sandbox, and check that a non-development host rejects the action. Evidence: [Phase 5 runbook](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md) and `SigmaBackend/SiGma.SubscriptionAPI/Services/SandboxMonthlyRenewalService.cs:16–17`.

## Reconciliation

| Claim | Result |
| --- | --- |
| Contact correction and resume compare the same fingerprint at lease claim | Confirmed in source. The failed claim reloads the record and returns 409 before the provisioning-step update and external writes. Both sequencing regressions are present in `RegistrationRecoveryAndDashboardTests.cs:321,446`. |
| MVC-generated URLs and retired POST forms | Confirmed in source. The IIS generator handles path and query IDs, uses 303 for legacy POSTs, and lets the canonical lowercase admin root reach the SPA. The current rules also cover the MVC-generated root-relative registration result route. The current generated XML exactly matches the local config for the two localhost HTTPS origins. |
| Public trial and legacy service identity | Confirmed in source. The route test asserts four public routes, and the HTTP spec covers successful anonymous intake, rate limiting, and 401 for the two protected routes. |
| Release fingerprints and test counts | The pasted config fingerprint differs from the current one. All 301 portal and 620 backend manifest rows matched current lengths and hashes. All five ZIPs matched their saved digests, and all 547 file entries matched the corresponding local outputs. The newer [reconciliation](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_SLICE1_TO_4_FINAL_RECONCILIATION.md) records 88 .NET, 39 Angular, 24 Node, and 17 IIS Express cases. These are results from prior runs. |
| Hosted release and rollback | Real HTTPS origins, target configuration and a hosted candidate fingerprint remain open. Capture and rehearse the compatible rollback before switching traffic. Phases 5–7 remain pending. |

The approved retirement plan already selects the existing routed registration wizard, shared step form, and onboarding workflow. No new screen pattern or shared control was reviewed for implementation. The Speed and Odoo references recorded in that plan do not govern package provenance, serving configuration, or lease semantics. This source review ran the read-only eight-packet drift check and inspected source, manifests, archives and generated XML. No application source, test, deployment or database was changed or run. No delegation was needed.
