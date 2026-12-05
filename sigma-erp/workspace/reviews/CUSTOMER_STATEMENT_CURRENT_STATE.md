# Customer Statement current state

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Latest round | 2026-12-02 Customers module source and demo data review |
| Route | `/StatementOfAccount` |
| Report endpoint | `Customer/Statement` |

The [full review](CUSTOMER_STATEMENT_FEATURE_REVIEW.md) records the existing
report and its owner decisions. The latest [module data review](CUSTOMERS_MODULE_DATA_READINESS_FULL_STACK_REVIEW.md)
checked source and ran a read-only ledger control in development subscription
1007. It made no application or database change.

## Contracts in force

- [Backend contract](CUSTOMER_STATEMENT_BACKEND_CONTRACT_FREEZE.md). Ledger
  and outstanding use a date cutoff and posted eligible receivables. Displayed
  ageing is based on the backend's current date. Current balance, deposits and
  pending PDCs have their separately approved whole-customer scopes.
- [Frontend contract](CUSTOMER_STATEMENT_FRONTEND_CONTRACT_FREEZE.md). The
  routed report consumes one DTO, with mode-specific tabs, independent local
  pagers, full-report printing and active-section Excel.
- [Module contract](CUSTOMERS_MODULE_DOMAIN_API_CONTRACT_FREEZE.md). Preserve
  access, request, lookup, currency and accounting owners.

## Pending checks

Customers 355 and 499 are candidate controls for the zero and debit examples.
Confirm allocations and effective branch scope in the screen before comparing
amounts. Verify the two report modes, current versus cutoff figures, printing,
and each section's export. A historical ageing basis or a historical
deposit/PDC view would require an approved change to the frozen scope.

The full review's “Final loading, cache and performance evidence” and “Source
arithmetic and verification evidence” sections hold the detailed source
findings. Interactive acceptance remains pending.
