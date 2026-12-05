# Advance Tax draft cancellation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Decision | The owner approved terminal draft cancellation and release of its receipt reservation on 2026-12-04. |

- The unified invoice row offers Cancel Draft for genuine prepared Advance Tax drafts with no approval attempt or with a rejected latest attempt. A pending or approved latest attempt prevents cancellation. An unlinked draft may also be cancelled. An existing posted invoice follows the posted-document correction policy.
- The dedicated `Invoice.CancelTaxAdvanceDraft` grant requires `Invoice.GetTaxAdvance` as a prerequisite and transaction access to the saved invoice branch. Use the existing shared invoice action dialog to collect a mandatory reason up to 500 characters. The invoice ID comes from the route and the actor from the authenticated session.
- The writer takes the InvoiceBase, JournalVoucherAllocation and DocumentApprovalRun locks in that order. It rechecks draft ownership, posting state and latest approval state. It retains the invoice, prepared journal, receipt link and approval history, marking only the prepared journal as voided with the reason, actor and UTC date. A matching retry acknowledges the existing cancellation. The approval service already reads the native journal void status and blocks future submission and decisions.
- Eligibility and candidate balances exclude only the reservation of the cancelled draft. Other invoices sharing the receipt retain their reservations. The operation makes no entry in the ledger and needs no schema change, historical repair or open fiscal period.
- UI7 and UI13 own row action state and the shared reason dialog. BE8/15 own source and locking checks. Verification includes allowed and blocked states, repeat submission, preserved audit links and release of only the affected draft capacity.
