# Loan report corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authority | Owner implementation request following the 2026-12-06 Loan review |

Keep the existing routes, filters, active-schedule ordering, report grants, completeness and local paging. The Bill owns financial actions. Reports remain read-only. The open decision about a first due date preceding Bill.Date is outside this correction.

The three reports expose the document currency Code, Id and display precision for each row. Resolve an absent Bill.CurrencyId through exactly one active tenant base currency, consistent with Bill reads. An explicit unresolved currency stays unknown. Unknown rows remain visible and exportable, with no inferred currency or subtotal. SQL groups effective schedule amounts and counts by plan in the summary reader. The service groups the resulting complete report rows by currency for count and output consistency. Return an array in the existing totals field. Amounts on rows and totals travel as decimal strings using the common currency amount converters. Counts and identities remain numbers. No exchange-rate conversion or aggregate across currency identities. Report cards display server subtotals with the currency code. Print and Excel retain the currency column and exact row amounts. Deploy the producer and Angular consumer together because the response shape changes.

Implementation order: (1) exercise the stale Bill-link regression and the reader scenarios; (2) implement backend projections and per-currency totals; (3) reconcile Angular models, table, cards, bilingual messages and in-app guide; (4) verify the affected builds, tests, lint and diffs. No schema, migration, backfill, account, permission or workflow changes.
