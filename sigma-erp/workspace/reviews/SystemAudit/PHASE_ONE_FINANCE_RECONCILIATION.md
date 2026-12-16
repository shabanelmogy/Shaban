# Phase one · Voucher reconciliation for Finance

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Run | [Z1-20261215-08](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · V73 · 15 December 2026 |
| Scope | Synthetic restored LocalDB copy, base currency, two branches. No hosted data. |
| Decision | Open until independent financial acceptance |

[Pilot cases](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05) · [Accounting matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

## Posted movement

All identifiers are local to this copy. Dates are in 2026. Each row gives the debit and credit accounts in that order. For grouped transactions, read the identifiers and amounts from left to right in matching order. All transactions belong to branch 1 except R30269.

| Date | Source | Journal IDs | Dr | Cr | Amounts |
| --- | --- | --- | --- | --- | --- |
| 5 Nov | Opening cash | 922 | 1701 | 1704 | 200 |
| 5 Nov | Customer invoice | 923 | 1700 | 1702 | 100 |
| 5 Nov | Supplier bill | 926 | 1706 | 1705 | 100 |
| 7 Dec | R258 | 924 | 1701 | 1700 | 60 |
| 7 Dec | P228 | 928 | 1705 | 1701 | 60 |
| 15 Dec | R260, R261 | 927, 929 | 1701 | 1700 | 23.75, 19.25 |
| 15 Dec | Incoming 35, R30265 | 200935 | 1703 | 1700 | 201 |
| 15 Dec | Return of 35 | 200939 | 1700 | 1703 | 201 |
| 15 Dec | Incoming 36–39, R30266, R30270–30272 | 200937, 200947, 200950, 200951 | 1703 | 1700 | 202, 203, 204, 205 |
| 15 Dec | Outgoing 1, 2, 4, 5, 6, 7 | 200934, 200936, 200946, 200942, 200948, 200949 | 1705 | 1703 | 101, 102, 104, 105, 106, 107 |
| 15 Dec | R30267 and R30268, separate test references | 200943, 200944 | 1701 | 1702 | 31, 31 |
| 15 Dec | R30269, branch 2 | 200945 | 1701 | 1702 | 32 |

Both journal entries for the returned cheque remain posted. Removing the original because R30265 is voided would understate bank debits by 201. Incoming 40–42 (206, 207, 208), cancelled outgoing 3 (103) and pending outgoing 8 (108) have no posted effect. Drafts R259, R30273 and R30274 correspond to unposted journals 925, 200952 and 200953 for 37, 38.18 and 38.19. The final two came from separate disconnect tests.

## Control totals through 15 December

| Ledger | Debit movement | Credit movement | Closing debit | Closing credit |
| --- | ---: | ---: | ---: | ---: |
| 1700 · Customer 280 | 301 | 1,118 | 0 | 817 |
| 1701 · Cash | 397 | 60 | 337 | 0 |
| 1702 · Revenue | 0 | 194 | 0 | 194 |
| 1703 · Bank | 1,015 | 826 | 189 | 0 |
| 1704 · Capital | 0 | 200 | 0 | 200 |
| 1705 · Supplier 281 | 685 | 100 | 585 | 0 |
| 1706 · Expense | 100 | 0 | 100 | 0 |
| **Total** | **2,498** | **2,498** | **1,211** | **1,211** |

22 of 25 journals posted, each balanced. Branch 1 contributed 2,466 per side and branch 2 contributed 32 per side. Bank movement is 1,015 collected less 201 returned and 625 paid. Compare 189 to the independent bank movement when repeating this case with source evidence. Keep the 100,000-row performance test and other restored copies separate.

## Statement checks

The read-only comparison used posted, non-voided journals with non-deleted headers and lines in the same subscription. Opening uses dates before the start. Movement runs from the start to the end of the final day. A ledger with no period rows carries its opening forward. A blank final line in that case was checked using the opening balance.

- Six periods covered 5 Nov–15 Dec, 7–15 Dec and single days 4 Nov, 6 Dec, 14 Dec and 15 Dec. For each, compare the seven accounts in branch 1, branch 2 and the combined authorized scope. All 126 general ledger reads matched the SQL line count, opening, debit, credit and resulting close.
- For each period in branch 1, compare both party ledgers to the control accounts, then compare Outstanding closing balance, open total and line count to the posted activity and allocations. All 12 ledger and 12 Outstanding reads matched those controls. This comparison excludes unrelated display fields and ageing.
- On 4 Nov balances were zero. On 6 Dec the invoice and bill were still open for 100 each. The 7 Dec postings reduced the ledger balances to 40 debit for the customer and 40 credit for the supplier by 14 Dec. Allocations 71 and 72 were dated **15 Dec**. On 14 Dec the customer showed 100 and an unapplied credit of 60. Supplier Outstanding showed the full bill of 100. This difference follows the allocation date.
- On 15 Dec allocations 71 and 72 applied 60 each to journals 923 and 926. Each source retained 40 even when the report started that day. Customer open items totaled 40 − 43 − 814 = −817 across nine lines including the offsetting return pair. Supplier Outstanding showed one bill for 40. The six cheques for 625 had no bill allocation, leaving the supplier ledger 585 debit. The large advances reflect deliberately repeated instrument tests. Do not use the ledger balance to mark the bill settled.
- The [customer statement scope](../CUSTOMER_STATEMENT_CURRENT_STATE.md) treats pending cheques separately. The current pending amounts 206, 207 and 208 also appeared for 4 Nov. They are excluded from historical ledger and allocation totals.

Both read sessions rolled back. Local SHA-256 prefixes for the first five windows are 9E1F9252447B for tie.log and 46CA38BA1184 for expected.txt. The 14 Dec supplement is 643651FE34B7 for mid.log.

[Cycle 10 · V83](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) repeated all 150 reads after the ledger changes. The two logs matched the earlier hashes. [Arabic review sheet](PHASE_ONE_FINANCE_REVIEW_AR.md) · Awaiting the independent decision.

## Independent review record

Repeat on the acceptance build and record redacted evidence references. Match each target transaction by its own source reference. Local identifiers above apply only to the synthetic run.

| Review | Evidence required | Reference and differences |
| --- | --- | --- |
| Payouts, receipts and balances | Supplier bill, customer invoice, cash record, voucher authorization, allocation dates and both party statements | Pending |
| Bank and cheques | Bank statement, collection, return advice, maturity, cancellations and bank reconciliation | Pending |
| Other [pilot examples](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05) | Card fees, tax and net settlement, cash deposit, customer deposit, credit and debit notes, payroll and reversals | Pending |
| Reporting and controls | Signed trial balance, branch and role, cost centre, printed or exported copy, acceptance build and device | Pending |

| Independent reviewer | Build and scope | Evidence reference | Exceptions and owner | Decision and date |
| --- | --- | --- | --- | --- |
| Unassigned | Pending | Pending | Pending review | Open |
