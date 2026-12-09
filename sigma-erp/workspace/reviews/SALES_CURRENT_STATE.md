# Sales — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Last recorded round | 2026-12-06, [end-to-end corrections](SALES_MENU_END_TO_END_FULL_STACK_REVIEW.md#authorized-corrective-implementation-reconciliation--2026-12-06) under the [corrective contract](SALES_MENU_CORRECTIONS_CONTRACT_FREEZE.md) |
| Full review | [SALES_FEATURE_REVIEW.md](SALES_FEATURE_REVIEW.md) (134 KB, newest at the top) |

Read this first, then open only the needed section of the full review by heading.

## Summary

- Current financial completion is in the [financial completion review](SALES_EQUIPMENT_FINANCIAL_COMPLETION_FEATURE_REVIEW.md) and its [contract](SALES_EQUIPMENT_FINANCIAL_COMPLETION_CONTRACT_FREEZE.md): used-fleet carrying value, staged tax reconciliation and actual approved collection. Older financial deferrals are superseded.
- Cycle reformulation (2026-10-27): cost guard in agreement invoicing, server-owned full/partial delivery capabilities, and the delivery dialog consuming them. Deploy the backend before the frontend because missing fields fail closed.
- Owner-approved scenario: end-of-use sale of the used fleet.
- The December round implemented seven confirmed findings and single-rate quotation VAT continuity. Exact source-invoice debit settlement now gates Close; compatible linked receipt credits match at invoicing, receipt approval and Close. Cross-branch credits stay unapplied; Sales receipt allocations to unrelated invoices are rejected.
- Quotation/agreement money follows supported base precision 0/1/2 and shared document VAT. The original three-decimal storage-loss example was withdrawn: the resolver already rejects base precision above ledger storage 2. No monetary column widening. Historical accepted VAT mismatches fail conversion explicitly.
- Terms accept 10,000 characters. Editor param/query identities reset and cancel old reads; schema errors propagate; terminal sidecar reversal is blocked; agreement list inputs/paging are bounded. Bilingual guide updated. Browser/live posting acceptance remains pending.
- Sales menu (2026-10-26): inline filter actions in quotations and agreements; Fleet filter alignment.

## Contracts and plans in force

- [Redesign plan](SALES_EQUIPMENT_RENTAL_REDESIGN_MAINTENANCE_EVOLUTION_PLAN.md).
- [Current review contract](SALES_CURRENT_REVIEW_CONTRACT_FREEZE.md) and [cycle contract](SALES_CYCLE_CONTRACT_FREEZE.md).
- [Fleet contract](SALES_FLEET_CURRENT_REVIEW_CONTRACT_FREEZE.md).

## Verification and pending acceptance

- Applied terms-only migration `20261206065230_ExpandSalesAgreementTerms` on verified experimental `db_a82a9c_sigmaoperations1` / `SQL5106.site4now.net`. History 84→85, agreement terms nvarchar(2000)→nvarchar(max), DTO/EF limit 10,000. Agreement and quotation counts stayed 7 each; no financial or business-row repair executed.
- Scoped tests: backend 78 and Angular 36 passed. Both application builds, changed-file lint, packet/reference and scoped source checks passed; exact commands are in the review. Actual journals, balances, concurrency/performance, browser, RTL/theme, print/export and UI acceptance remain pending.
- Preserve the single-rate agreement and mixed-rate conversion guard. Additional Speed finance interest, vehicle transfer/change, early settlement and cheque actions remain future extensions (R26-02). No new cross-branch transfer journal or after-sale return workflow is selected.

## Useful sections in the full review

- Complete cycle reformulation — researched scope and implemented slice, 2026-10-27
- Current Sales menu review and implementation — 2026-10-26
- Sales cycle comparison with Odoo and SAP — 2026-10-08
