# Rental financial controls and agreement closure

| Field | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Date | 2026-12-01 |
| Scope | Rental. Lease has its own subsequent review. |
| Evidence | [Eight-screen source and financial impact review](RENTAL_SIDEBAR_FINANCIAL_IMPACT_ANALYSIS.md), including the Speed guides and dated client evidence |

## Agreed business rules

Operations records the final return at its actual time. Periodic billing continues during the rental. Closing starts the financial review. Accounting approves a positive difference or reviews a credit. Fully billed agreements can close with an unpaid receivable. For an early weekly or monthly return, use the applicable contractual terms and approved day/week settings. Use the signing-date tariff. Send missing historical prices for documented accountant review.

The following delivery sequence and controls are recommendations. Phases 1 and 2 can deliver immediate value independently of settlement posting. Start capturing signing-date pricing in phase 3 as early as possible to cover newly signed agreements. Release operational closure and the generator cutoff together once the accounting queue is available.

The [first delivery contract](RENTAL_SETTLEMENT_FIRST_DELIVERY_CONTRACT_FREEZE.md) records the posted receivable and booking deposit changes, verification, and remaining settlement fields.

## Delivery and acceptance

### 1. Correct the financial picture

- [ ] Replace the current contract-total-less-receipts figure in the agreement billing history. Show earned charges through the displayed cutoff, net invoiced, open invoice receivables and held security deposits. Display unapplied advances separately when present. Label estimates or amounts needing price review explicitly.
- [ ] Extend `RentalAgreementService.GetBillingHistoryAsync` and its typed view model and Angular billing-history view. Reuse invoice sources, posted receivable allocations/credits and deposit activity. Scope totals by debtor, branch access, currency, tax basis and as-of date. For a merged invoice with no allocation attributable to a single agreement, expose the shared invoice balance once, label its scope and link to its detail.
- [ ] Acceptance: earned and posted 1,000, unpaid invoice 1,000, held deposit 500 gives net invoiced 1,000, open receivable 1,000 and deposit 500. Allocating a receipt of 200 to that invoice reduces receivables to 800. A deposit refund changes the held figure. Neither event changes earned rent.

### 2. Carry the booking deposit into the agreement workflow

- [ ] On opening from a booking, show the original receipt, current holder, available deposit and remaining amount to collect. Adopt the existing same-customer deposit transfer action for an eligible held deposit. Preserve receipt identity and booking provenance. Show exceptions for partially used or ineligible deposits so Finance can resolve them.
- [ ] Extend the booking-to-agreement opening and `RentalAgreementService.AddDepositAsync` capacity check using `BookingService`, `RentalAgreementReceiptScope` and `CustomerDepositService`. Recheck under the same transaction/locks as collection or transfer. Prevent counting the original and transferred receipt twice.
- [ ] Acceptance: booking holds 500, agreement requires 700, an eligible transfer shows 200 remaining. Two simultaneous attempts to collect the remainder may collect a total of 200. Test partial usage, refund, void, wrong customer and a different branch with limited visibility.

### 3. Preserve the prices needed to settle a return

- [ ] Extend the agreement opening writer and tariff calculator to record the signing-date rate bands needed for daily, weekly and contracted rent, applicable settings, selected price source, currency and contractual exceptions. Preserve the source approved at signing on later edits. Surface material differences between approved quotation/master price and calculated contract price before signature.
- [ ] Apply the configured thresholds, minimum periods and agreed exceptions on the server using the actual final return. Retain original end date and invoice history. Missing or conflicting signed inputs create a review reason. Accounting records the evidence, amount, reason and approver for an exception.
- [ ] Acceptance: a signed daily alternative of 100, subsequently changed to 120, still prices four eligible days at 400 before discounts and tax. Missing historical rate leaves the amount pending. Test both sides of each configured boundary, same-day return and a contractual minimum. Preserve separate rent, one-time extras, taxes and discounts in the comparison.

### 4. Close operationally and reserve the final billing sources

- [ ] Add a close action to the Rental agreement list and its controller/service. Operations confirms the final agreement/vehicle check-in, actual time, branch, odometer and fuel. Reuse or record one verifiable final collection movement. A replacement, workshop collection or vehicle availability alone cannot qualify. Fix the returned-awaiting-close filter to include early returns.
- [ ] In one transaction record closure, effective cutoff and a durable settlement case by agreement, with identifiable payer lines and a version. Reserve the uncovered close sources for that case. Update `RentalInvoiceSourceService` and `RentalInvoiceGenerationService` to enforce the same boundary on search, preview and save, including previews prepared before close. Retain already-issued overlapping periods for reconciliation. Late documented fines/tolls keep their own source identities.
- [ ] Acceptance: an early return appears immediately, a replacement does not, and closing a partially invoiced agreement succeeds. Repeating close yields the same case. Racing a valid periodic issue against close yields a single consumption for each source. A closed fiscal period can delay accounting while the final return remains recorded.

### 5. Review and approve the difference

- [ ] Give Finance a pending-settlement queue with drill-down to signed terms, actual return, issued invoice/credit lines and any exceptions. Compare earned and net invoiced on identical service scope, payer, currency and tax basis. Calculate the difference separately for the customer and driver. Keep cash collection, refundable security and unrelated events separate.
- [ ] Positive difference produces a source-linked invoice on approval. Zero resolves the case without issuing a document. Negative difference produces a reviewed credit linked to affected sources through the credit-note owner. A cash refund or application of security follows the existing authorized action. Use the existing invoice/credit accounting and tax owners, with an atomic approval, posting and case link. Preserve source linkage for partially covered periods and delta adjustments.
- [ ] Re-read amounts, allocations, permissions, fiscal period and source version before posting. Repeated approval returns the existing result; stale approval requests refresh. An authorized reopen or correction must preserve posted history and lead to an explicit reversal/adjustment if needed.
- [ ] Acceptance: earned 800 with 600, 800 or 1,000 net invoiced produces respectively an invoice for 200, no new document, or a credit for 200 on the same tax basis. An unpaid old invoice stays collectible. Verify customer/driver splits, merged documents, tax rounding, a late fine, concurrent approval, rollback after a journal failure and a retry without duplicate email or voucher.

### 6. Complete the supporting Rental workflows

| Order | Existing owner and proposed change | Acceptance |
|---|---|---|
| Commercial | Extend Rental Tariff, Tariff Cards, Quotations and Master Agreements to make the applied card, validity, price difference and agreed exception visible. Product/Finance choose when an approved offer binds the contract and how excess units on a master are handled. | A clerk can trace a signed charge to its source and explain any variance. |
| Operations | Extend the agreement actions for extension, cut-short and replacement. Preserve each vehicle's movements, contractual changes and effective times. Evidence and separate source identities precede charges for fuel, mileage, damage, fines or tolls. | A replacement leaves the agreement open, an extension preserves billed periods, and a late event is charged once to its payer. |
| Driver hours | In Driver Time Sheet, align the guide with actual calculation, then narrow edit protection to supported consumed days. Confirm payable and customer-billable overtime rules with payroll and Finance before issuing money from time entries. | Later unbilled days remain recordable after partial billing; a billed day is protected. Payroll and customer amounts reconcile separately. |
| Planner | Keep the read-only availability view. Add a link into the existing booking editor if dispatch needs the Speed shortcut. | A single booking owner handles state and deposits. |

## Accounting and delivery decisions for implementation

Finance and operations should resolve only the affected phase's open policy before freezing its contract. For phase 2, the recommended default is an explicit transfer displayed at opening. For phase 3, document precedence where a signed minimum conflicts with a configured band. For phases 4–5, map operations and accounting roles to the existing authorization model, reconcile the existing suppress-invoice-on-close setting with the review queue, and define who can approve manual prices, credits and post-settlement reversals. The recommended setting behavior retains the case for review and suppresses unattended issuance. Product decides quote binding and payroll decides overtime independently of the core closure release.

Reuse the existing Angular agreement and voucher surfaces, .NET services and EF Core persistence. Freeze schema and transport for signing-rate evidence, final movement, versioned settlement, adjustment sources and uniqueness before changing producers or consumers. Apply the minimum scoped migration on verified experimental data during implementation. Never fabricate historical rates. Run affected backend tests with the relational provider for transaction/uniqueness scenarios, affected Angular specs, scoped builds and changed-file lint. Update the bilingual Rental and invoice guides with the delivered stages. Reconcile each monetary fixture with invoice, allocation, deposit and balanced journal details. Live workflow and SQL timing remain owner acceptance checks. Retain the 500-source cap until measured volume, duration and lock waits justify a separate change.
