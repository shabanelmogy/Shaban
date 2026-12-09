# Direct job purchase payment

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-07 |
| Scope | Stock Purchase Payment (For Job), UI08 / backend pattern 3 |

The owner asked to choose and implement the best workflow after reviewing Speed.
The selected case is an immediately paid purchase for direct use on a job.
This supersedes the GRN selection amendment for new stock purchase payments.
Purchases received into inventory use the Stock GRN, Item Issue, and normal
supplier bill/payment workflow. Purchases on credit use the Job bill workflow.
An external supplier bill reference is supporting evidence for the direct payment.

Speed Vouchers/Payments R0328, C1376 (subtype 59, lines 707, 1345 and
1729) and the editor screenshot show editable items, quantities and prices
on the voucher. The workshop/purchasing walkthrough documents the independent
GRN/Issue/Bill flow. The Odoo payments reference confirms the distinction
between direct payment and settlement of a bill. Speed server posting is unknown.
The approved Sigma structured-expense journal is the owner for direct job costs.

- Keep one type with existing Customer/Supplier roles and base currency. One
  same-branch job is required, and the Customer must be that job's customer.
  Cancelled jobs are ineligible. Closed jobs may receive a late cost.
- The existing posting-lines snapshot holds item, the item's configured unit,
  quantity (up to six decimals), unit price in the voucher precision, Job and
  selected expense account. All rows have the same job. Item, unit and job
  references must be eligible. The server computes rounded quantity times price,
  uses supplier tax and supporting bill requirements already owned by structured
  expenses, and persists the gross aggregate and line values. Input amounts are
  server-owned. The GRN is excluded from this workflow.
- Save is Pending. Approval debits the posting expense account with Job, debits
  configured Tax Paid for positive input VAT and credits the payment method.
  The existing Payment approval transaction and journal guards govern reversal and
  void. There is no stock movement or supplier bill allocation in this workflow.
- Require the existing item, unit, job and posting-account lookup grants during
  draft writes and respect branch access. Detail uses persisted line values.
  Existing experimental GRN-only drafts cannot be approved as direct purchases.
  The previous receipt relation remains in the schema pending a separately scoped
  cleanup. No synthetic item rows or classified historical cost are backfilled.

Implementation order is draft snapshot and journal guards, routed editor and
bilingual guide, then scoped migration and source/build/test reconciliation.
