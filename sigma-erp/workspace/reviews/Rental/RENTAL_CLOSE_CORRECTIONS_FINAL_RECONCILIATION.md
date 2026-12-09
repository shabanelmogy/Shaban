# Rental close corrections

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-06 |

This delivery implements the confirmed actual-return, odometer and user guide corrections from the [entry-to-close review](RENTAL_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md). The contracts are [actual return and guide](RENTAL_ACTUAL_RETURN_AND_GUIDE_CONTRACT_FREEZE.md) and [odometer correction](RENTAL_UNCLOSE_MILEAGE_CONTRACT_FREEZE.md).

| Decision | Producer and consumer reconciliation |
|---|---|
| Reject future actual return | The PrimeNG action dialog keeps the current request fields and shared local date transport. It uses the shared field-error presentation. The server checks the return against its local clock before making changes and retains the agreement-start check. |
| Correct the odometer on reopen | Close snapshots the preceding vehicle reading in the active case. Unclose restores it when the return still supplies the current reading and the shared authority reports no newer evidence. Both use the existing agreement lock and shared vehicle write lock. The agreement branch and settlement guards still apply. |
| Correct operating instructions | The bilingual guide at `/UserGuide/rental` describes the approved quotation rate, the timesheet save behavior and the actual-return and odometer rules. |

The routed list and dialog retain their grids, filters, DTOs, paging, providers, branch grants, loading and request feedback. AutoMapper and financial calculations were outside these corrections. Close continues to save one tracked aggregate. Unclose checks the vehicle history only when the active case owns the current reading. View, creation, ordinary edits and delete keep their existing query paths. No index change was needed for the nullable snapshot. Runtime latency and permission checks with mounted dialogs remain pending.

## Migration

EF generated `20261206131356_PreserveRentalReturnOdometer` with its designer and snapshot. The reviewed SQL from baseline `20261206111248_UnifyWorkshopLabourCatalogue` adds only the nullable `float` field to `RentalSettlementCase` and inserts its migration-history row. Applied by exact ID to the verified experimental database `db_a82a9c_sigmaoperations1` on `SQL5106.site4now.net`. Readback confirmed the history row and nullable column. The settlement count was zero before and after. EF found no pending model change.

## Open policy decisions

| Finding | Decision requested |
|---|---|
| Periodic invoice reversal after settlement | Refuse reversal of a settlement's periodic basis after approval, or define the financial effects and workflow for returning the settlement for review. Include merged periodic invoices. |
| Billing before vehicle assignment | Require the assigned vehicle before the first invoice, or require it when opening the agreement. |
| Independent collection followed by Close | Allow the closing operator to identify and preserve an existing final collection explicitly, or keep operational Close as the exclusive way to record final return. |

## Executed checks

- `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path ../.codex-build/rental-close --no-restore --filter 'FullyQualifiedName~RentalSettlementPhasesTests' --verbosity minimal` built the API and passed 28 tests. Before implementation, the focused future-return and immediate odometer restoration regressions reproduced their respective bugs. The ordinary output path was locked by the running API, so the final build and tests used isolated output.
- `ngc -p tsconfig.app.json --noEmit` passed. Targeted Karma with the isolated spec config passed one dialog test covering an invalid future entry, revalidation at the actual time and an unchanged request shape. ESLint checked the component, its spec, the guide and both vocabulary files.
- The scoped repository diffs and bilingual resources passed their checks. All eight recipes passed the drift check. The application was not started or operated for manual acceptance. No full test suite, commit, release or deployment was run.

Mounted owner acceptance covers the wall-clock alignment between browser and deployment, the refused write for a future return, and a corrected second close with and without a later confirmed reading. The original settlement policy cases remain pending. A single reviewer integrated the bounded shared changes in the current working trees.

Suggested commits are `fix(rental): validate actual return and restore the prior odometer` for the backend, `fix(rental): validate return time and correct the operator guide` for Angular, and `docs(rental): reconcile confirmed close corrections` for the documentation repository.
