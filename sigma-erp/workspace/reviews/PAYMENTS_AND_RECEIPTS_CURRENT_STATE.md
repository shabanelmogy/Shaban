# Payments and Receipts current state

| Status | Implemented — source-only |
|---|---|
| Owner verification pending | yes |
| Latest round | 2026-12-15 · phase one, cycle 10 · local retest passed, independent review pending |
| Scope | Receipt and Payment routes, financial documents, lifecycle actions, allocations, lists, filters, output and directly related access/read owners |
| Canonical shapes | UI08 financial document, UI09 action dialog, UI01 routed list, BE15 financial-effect document, BE09 filtered list/read |
| Contracts in force | `RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md`, `PAYMENTS_LIST_CONTRACT_FREEZE.md`, `PAYMENT_ACTION_FLAGS_RECONCILIATION.md`, `PAYMENTS_SOURCE_WORKFLOWS_CONTRACT_FREEZE.md`, `Authorization/RECEIPT_ACCESS_ADOPTION_CONTRACT_FREEZE.md`, `Authorization/PAYMENT_ACCESS_ADOPTION_CONTRACT_FREEZE.md`, currency selection freezes |

## Implemented findings

- [Center checks and open reviews](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#centers-05) · Inactive centers block posting. Priority changes deferred.

- [Cycle 05](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) · Receipt options exclude cheques. Collection requires maturity. Returns recheck linked sales. Card fees use configured tax. Released batches retain history and allow eligible Void.

- General Receipt net posting accepts one-sided debit/credit lines and calculates credit minus debit.
- Payment saved-document actions require `Payment.View`, editor grants cover required references, and customer writes reuse branch-visible scope.
- `Receipt.GetAllocations` requires `Receipt.View` and `Receipt.Receivables`, and counts only effective approved posted settlements.
- Receipt approval provenance uses unique journal ownership.
- Payment omitted paging is bounded, payroll-owned void status is used by direct and grid filtering, and `stockPurchaseOnly` is accepted by the list allow-list.
- Receipt agreement filters trim input.
- Historical Receipt register lookup and Payment configured method lookup remain unchanged under their frozen contracts.

## Verification boundary

- [Cycle 04](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) · Six bank matches and 15 cumulative local voucher passes. [Open findings](SystemAudit/DEFECT_REGISTER.md#banking-review) cover early cheque dates, a synthetic sale link, card source cancellation and the receipt net when tax differs.

- [Cycle 03](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-03) · SQL-backed samples matched 16 workbooks across Payment, Receipt and trial balance. Local component checks covered RTL, two viewport sizes, print preparation and Receipt legacy navigation. Follow-up in cycle 06.

- 2026-12-14 · [Cycle 02](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02) traced the original ten failures to request scope and provider differences. Local SQL confirmed paging, supplier allocation, deposit refund, card and cash settlement. [Cheque recognition and card reversal](SystemAudit/DEFECT_REGISTER.md#wave-one-follow-up) were retested in cycle 05.

- 2026-12-14 · [Phase one SQL pilot](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md) verified the main account movements, settlement limits and eligible Void. The automated selection passed 71/81. [Ten failures and the cheque routing question](SystemAudit/DEFECT_REGISTER.md#voucher-triage) were retested in cycle 05.

- ServerAPI scoped build passed with 0 errors and 13 existing warnings.
- 2026-12-14 · [Focused retest](SystemAudit/PHASE_ZERO_AUDIT_RESULTS.md#tests) cleared the missing migration type and payment fixture blockers. Both Payment scope tests and all eight Receipt remediation tests passed.
- [Cycle 06](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) · Six roles, approval refresh, language, four print captures and seven workbooks. Device, load and independent reviews pending.
- [Cycle 10](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · Mobile actions and ledger retested. Finance pending.
