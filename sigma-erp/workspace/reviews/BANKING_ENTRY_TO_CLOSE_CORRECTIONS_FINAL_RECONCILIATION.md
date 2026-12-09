| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-06 |

# Banking entry-to-close corrections

[Accepted corrective contract](BANKING_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md)

[Original review and development data evidence](BANKING_ENTRY_TO_CLOSE_FEATURE_REVIEW.md)

| Finding | Change and evidence |
|---|---|
| Outgoing cheque edit | PDCPayableService.UpdateCoreAsync validates and maps the one tracked pending cheque. Original EF concurrency values and server-owned number/status remain intact. The shared maturity builder emits Payment for both actions. |
| Incoming cheque return | PDCReceivableService requires a consistent posted collection journal. The return cannot predate it, and it reverses the captured accounts, branch, partner and cost center. Unrecognized enum values from saved list URLs are discarded. |
| Active reconciliation reservation | Receipt action flags omit unapproval and void while a match is live. The mutation evaluates those flags while holding the same tenant BankReconciliation lock as completion and session void. Both use the shared reservation lookup. |
| Source clearing | Cash deposit groups clearing credits by the actual receipt debit account and amount deposited. Card settles each gross receipt against its actual debit account while retaining bank net, commission and input tax. Both operations check saved clearing credits before approval or restoration. A draft written under a different account needs editing before approval. |
| Cancellation policy | BE15/01 and the owner clarification of 2026-10-20 govern ordinary void. Existing settlement state, original-period guards, and journal retention follow that policy. The cheque bounce remains its distinct journal action. |
| Month integrity | The administrator's consistency preview and the final transactional close detect approved or posted cash and card documents and cleared outgoing cheques for the period with an invalid or absent posted journal. The reason has English and Arabic translations. |
| Operator path | Cash register uses server-owned aggregate CanRegister for all six mutation entries and reuses composedReadErrorMessage. The reconciliation selectors use the shared page lookup loading owner. Bank cheque-layout save closes its dialog without reloading unrelated grid data. The bilingual Banking guide explains the new checks. |

## Scope and remaining decisions

The change extends the existing financial workflow, keeping the current Bank modal, financial document, reconciliation workspace and report routes. No migration or data backfill is required. The approval and integrity checks use current stored evidence. The sample data recorded in the initial review was not modified. A cleared cheque without a maturity date cannot be scoped to a month by the new check.

Mandatory statement reconciliation at close still requires a decision on accounts and accepted statement dates. Cash payment source signs, round-off and general payment-source clearing retain the separate frozen accounting boundary. The numeric amount transport for very large statement balances and the existing bank-to-payment-method mapping requirements remain review findings. Live end-to-end matching, cross-request SQL locks, timings and visual acceptance remain pending.

The root integrated the scoped Payable/Receivable cheque and Banking list workstreams, reviewed their diffs, corrected fixture setup and owned the journal, month-close and guide changes. Suggested commits are `fix(banking): enforce journal clearing and close integrity` for the backend, `fix(banking): align register actions and close feedback` for Angular and `docs(banking): reconcile entry-to-close corrections` for documentation.

## Verification

| Surface | Result |
|---|---|
| Backend build | The default ServerAPI build reached copy and reported files held by the running server. The successful isolated test build compiled and produced ServerAPI and the test assembly under `bin/BankingVerification/`. |
| Backend tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -p:OutputPath=bin/BankingVerification/` with a filter for BankReceiptClearingTests, PayableChequeEditTests, BankReferenceWriteBoundaryTests, CardSettlementAggregateWriteScopeTests and MonthCloseAdministratorTests. 45 passed. |
| Angular build check | `node node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p tsconfig.app.json --noEmit` passed. |
| Angular test | `ng test --watch=false --browsers=ChromeHeadless` with a temporary spec tsconfig containing only the cash deposit list specification. One spec passed and validated all six action predicates. The default spec config also compiles unrelated tests and reported existing type errors there. |
| Lint | ESLint passed for the eleven affected Angular source, locale and specification files. |
| Database and runtime | No database write, migration or live application operation in the corrective round. The scope requires no schema change. |
