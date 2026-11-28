# CustomerMVC retirement local release candidate review

| Item | Value |
| --- | --- |
| Date | 2026-11-27 |
| Status | Blocked |
| Owner verification pending | yes |
| Scope | Source, release archive and Phase 5 runbook review |
| Evidence | [Reported reconciliation](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_SLICE1_TO_4_FINAL_RECONCILIATION.md), [Phase 5 runbook](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md), [retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) |

## Findings

1. **Release gate — Backend source provenance is incomplete.** The backend manifest has 147 working-tree rows rather than the reported 153. Compared with the current checkout at ee9987f7dc31369f8c21bb413bf8d403a17fa0dd, 115 of the 262 modified or untracked paths are absent. Missing in-scope examples include the two EF migrations and model snapshot, the public-trial input model and MvcLegacyUrlGenerationTests.cs. The git diff HEAD fingerprint covers tracked changes. The omitted untracked build inputs require their own immutable snapshot or a versioned source reference. Record a complete source snapshot and reproduce the candidate from it, then record the new manifest and archive fingerprints. Existing matching ZIP hashes establish binary identity.
2. **P2 — The hosted renewal case needs an explicit environment prerequisite.** Phase 5 case 8 expects the experimental AED renewal to succeed. SandboxMonthlyRenewalService.IsEnabled requires both the ASP.NET Core Development environment and SubscriptionPlatform:EnableSandboxRenewals. A Staging or Production environment with the flag set will still reject the renewal. Record the target's actual environment. Keep the positive case on the approved development sandbox and verify that the action is unavailable on targets outside the sandbox contract. Sources are the Phase 5 runbook case 8, SandboxMonthlyRenewalService.cs lines 16–17 and PortalSandboxRenewalController.cs.

## Reconciliation

| Check | Result |
| --- | --- |
| MVC registration result | Closed in source. The actual /Result/{guid} route maps to the protected Angular record, the legacy query form remains supported, and the local web.config is identical to current generator output for the two localhost HTTPS origins. Both LinkGenerator and Angular route permission regressions are present. |
| Local archive integrity | All 301 portal and 620 backend manifest rows matched current files and lengths. All five ZIP archives matched the recorded file entries byte for byte, with no duplicate paths or mismatched entries. |
| Hosted candidate and rollback | Pending. The hosted origins and IIS configuration are unconfirmed. The local transitional CustomerMVC archive exists and matches its fingerprint. The host's deployed package and bindings snapshot and the compatible restore rehearsal are pending. |
| Reported prior execution | 88 .NET tests, 24 Node tests, 39 Angular tests, changed-file ESLint, 17 IIS Express cases and four Release publishes. The source review did not rerun these. The earlier SQL probe and queue inventory also remain prior evidence. |
| Next phases | Complete release provenance, clarify the renewal test environment, and confirm actual HTTPS origins and rollback evidence for the hosted candidate. Phase 5 acceptance, Phase 6 traffic switch and monitoring, and Phase 7 MVC removal remain pending. |

The approved Sigma contract and existing route shapes own this comparison. Eight recipe packets passed the drift check. The review changed this artifact only. No code change, build, test, database operation, runtime verification or deployment was performed during the review. No delegation was needed.

Suggested documentation commit message — Review CustomerMVC release provenance and hosted acceptance prerequisites
