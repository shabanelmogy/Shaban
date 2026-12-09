# Customer Deposits cycle contract

| Item | Decision |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Authority | Owner requested an end-to-end register review and implementation of confirmed fixes on 2026-12-08. Customer Deposits screen/access and Payment source-workflow freezes remain the baseline. |

## Review and decisions

| Stage | Source evidence and disposition |
| --- | --- |
| Collect | Keep the existing booking, rental and lease agreement Add Deposit flows and the standalone Deposit Receipt writer. Link from the register to its existing Receipt Create route with Deposit Receipt preselected and a known return route. Receipt approval and posting remain Receipt-owned. |
| Find and report | Keep the source-date register and applied-search reports. The grid remains deposit no, method/type, date, hold days, customer, customer code, agreement no, status, amount, used, refunded and balance. Action identity and status remain on the existing row contract. Printed and exported data still uses the applied search. Clear the date range for earlier source deposits. |
| Use | The Speed deposit list and extracted row-action code expose Use Deposit. Sigma already has an atomic Use writer and the shared JV allocator. The old outstanding-invoice read is customer-wide and based on document totals. Replace its unused route with deposit-scoped `UseContext/{depositId}`, retaining the `GetOutstandingInvoices` authorization operation. Show one invoice per action with its actual receivable amount, allocated total and outstanding balance. Submit the existing Use payload with the whole amount allocated to the selected invoice and its journal identity. Existing API callers without that identity still require one unambiguous eligible journal. |
| Extend and transfer | Preserve the frozen duration and whole-deposit, same-customer transfer contracts. No journal is posted for either action. |
| Refund | Keep the Refund action and exact money, bank and branch checks in the existing transaction. Each partial or final refund already records a journal and a refund event. |
| Trace | The existing GetVoucherDetails read misses prior refund events when a deposit has multiple refunds. Include every saved refund journal and expose the existing journal read in the shared document-journal dialog. No new audit entity or schema. |

## Interface and ownership

- Use context resolves a scoped deposit, validates its posted live source and positive balance, resolves the customer receivable account and returns its identity, balance as decimal text, company money scale and eligible invoice rows. Rows are scoped to the source branch and customer, a posted approved nonvoid base-currency journal and a single matching debit line with an effective outstanding amount. The write reuses the same eligibility inside the existing allocation lock. Journal and invoice IDs disambiguate independent invoice number spaces.
- The Use and Refund actions require transaction scope on the saved deposit. Context and voucher journal reads use view scope. Existing named operations remain individually grantable. Use requires View, SearchDeposits and GetOutstandingInvoices. Open journal requires View, SearchDeposits and GetVoucherDetails. Creating a receipt uses Receipt.Create and its existing backend rules. The register uses the route access policy for its return.
- Extend uses the existing hold transition, Transfer changes the eligible source agreement only, Use debits the original deposit liability and credits customer receivables, Refund debits that liability and credits the configured disbursement account. Receipt and journal ownership remain unchanged. No AutoMapper or EF schema changes are needed.
- Keep the list, shared action cycle and source permissions. UI shape 09 and UI13 use the existing Customer Deposit action dialog, with the Workshop close-job reference for its controlled editor and record subtitle. Credit Note supplies the UI13 shared DocumentJournal reference. UI26 and BE9 own action prerequisites and branch scope. BE15 owns the existing financial boundary.
- Speed guide and extracted code provide workflow evidence. The pinned Odoo rental deposit guide corroborates separate collection and refund stages. Sigma's existing receipt, JV and approval rules govern accounting. No UI from these references is copied.

## Acceptance scenario

Use an eligible customer and branch with a configured base currency, deposit liability, receivables, cash account, open fiscal period and an approved posted invoice with at least 300 outstanding. Save and approve a Deposit Receipt for 1,000. Find the deposit by number. Use 300 on the invoice and verify that the invoice and deposit balances fall by 300. Refund 200 then 500. Check Used 300, Refunded 700, balance zero and Refunded status. Inspect the journal for the source entry, use entry and both refund entries. Verify the used report includes it. Prior source dates require a matching date filter. Representative access cases are view-only journal, denied writes, and another branch's invoice excluded.
