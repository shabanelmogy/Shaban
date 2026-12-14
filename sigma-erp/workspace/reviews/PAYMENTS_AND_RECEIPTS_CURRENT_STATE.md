# Payments and Receipts current state

| Status | Implemented — source-only |
|---|---|
| Owner verification pending | yes |
| Latest round | 2026-12-11 implementation follow-up |
| Scope | Receipt and Payment routes, financial documents, lifecycle actions, allocations, lists, filters, output and directly related access/read owners |
| Canonical shapes | UI08 financial document, UI09 action dialog, UI01 routed list, BE15 financial-effect document, BE09 filtered list/read |
| Contracts in force | `RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md`, `PAYMENTS_LIST_CONTRACT_FREEZE.md`, `PAYMENT_ACTION_FLAGS_RECONCILIATION.md`, `PAYMENTS_SOURCE_WORKFLOWS_CONTRACT_FREEZE.md`, `Authorization/RECEIPT_ACCESS_ADOPTION_CONTRACT_FREEZE.md`, `Authorization/PAYMENT_ACCESS_ADOPTION_CONTRACT_FREEZE.md`, currency selection freezes |

## Implemented findings

- General Receipt net posting accepts one-sided debit/credit lines and calculates credit minus debit.
- Payment saved-document actions require `Payment.View`, editor grants cover required references, and customer writes reuse branch-visible scope.
- `Receipt.GetAllocations` requires `Receipt.View` and `Receipt.Receivables`, and counts only effective approved posted settlements.
- Receipt approval provenance uses unique journal ownership.
- Payment omitted paging is bounded, payroll-owned void status is used by direct and grid filtering, and `stockPurchaseOnly` is accepted by the list allow-list.
- Receipt agreement filters trim input.
- Historical Receipt register lookup and Payment configured method lookup remain unchanged under their frozen contracts.

## Verification boundary

- ServerAPI scoped build passed with 0 errors and 13 existing warnings.
- Focused test execution reached compilation but remains blocked by the pre-existing missing `updateauth` migration type in `RequiredExecutionBranchMigrationTests.cs`.
- Browser, responsive/RTL, live output parity, timing/SQL plans and owner acceptance remain pending.
- No database write, migration, commit, push or deployment was performed.
