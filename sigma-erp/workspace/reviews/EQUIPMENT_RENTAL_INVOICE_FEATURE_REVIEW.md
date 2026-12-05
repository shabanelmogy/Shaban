# Equipment rental invoice generation review

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Date | 2026-12-03 |
| Mode | Source-read-only review of the Equipment generation entry, due-period behavior, and financial handoff |

## Scope and authority

The owner supplied screenshot S1, `222.png`, and asked for a document-based comparison. S1 shows the Speed Equipment Rental generation action. It supplies visible fields and actions. `EQUIPMENT_RENTAL_CURRENT_STATE.md`, `EQUIPMENT_RENTAL_DOMAIN_API_CONTRACT_FREEZE.md` (generated draft and action-only sections), and `SALES_EQUIPMENT_FINANCIAL_COMPLETION_CONTRACT_FREEZE.md` (section 4) govern the existing Sigma workflow. The newer main invoice entry is verified in current source. The Speed functional inventory is `references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/01-invoices.md`. The separate controller evidence is `C1322--tenant.views.crs.vouchers.invoices.generateEquipmentRentalModal.js`. The local pinned Odoo customer-invoices reference corroborates creating drafts from source documents and confirming them before posting. It supplies no Equipment Rental cutoff or billing-cycle rule for Sigma.

The current Sigma UI is a routed source chooser followed by a Screen 09 source action. The saved invoice is a financial document under backend pattern 3. Reviewed code is limited to the unified Invoice entry, Delivery Note chooser and billing action, and their Equipment invoice backend. Recipe fingerprint check returned `OK` for all eight packets. No application files were edited.

## Functional evidence

| S1 evidence | Current Sigma source | Assessment |
|---|---|---|
| **As of Date**, customer, master agreement, and Search | `DeliveryNote/components/list` sends a date range filtering the physical delivery date or note date. It has a customer lookup and independent agreement-number text field. | Customer criterion exists. Automatic due search and the customer-scoped agreement lookup are missing for this flow. |
| Grid with master agreement, delivery note, equipment, customer, and start date | The chooser lists these source facts, with plate number for equipment and invoicing start date available. | Partial. Rows identify delivery documents and can include sources that produce no payable period. |
| Invoicing rule, period, and invoice date per row | `EquipmentRentalInvoiceService.Billing.cs` accepts `FromDate` and `ToDate` for one delivery. It saves the billing unit as `InvoicingRule`, applies day/week/anchored month quantity calculations, and uses the UTC creation day for `InvoiceDate`. | The unit and manually provided coverage are present. Rule-driven period discovery and a proposed invoice date in the due grid are missing. |
| Checkboxes, select-all, Count, and Generate | `equipmentrentalinvoice.routes.ts` opens the delivery chooser. `EquipmentBillingRequestVM` and `/EquipmentRentalInvoice/generate` accept one `DeliveryId` and one preview token. | Batch selection and generation are missing. The current single-source preview and write action conform to the earlier frozen scope. |
| Invoice No and Generated Invoices count | The billing dialog reports one created ID with View Details. The saved record is available in the unified Invoices flow. | Single result present. Per-row generated numbers, failure outcomes, and batch count are missing. |
| Close | The chooser can return to the unified Invoice list, and the individual billing dialog can be closed. | Present for the corresponding Sigma surfaces. |

## Findings and business boundaries

1. The Invoice Type entry opens a delivery picker, not a generator of due billing periods. This is observable in `EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:8` and `EquipmentBillingRequestVM.cs:4`. Speed searches `GetEquipmentInvoicesDueToGenerate` using cutoff, customer and master agreement, plus agreement context when present, then maps generation results to selected rows. A parity batch would have to preserve each delivery and period's identity and result. Merging several deliveries into one invoice is a separate, feature-flagged Speed option and conflicts with the current frozen single-delivery invoice ownership.
2. The initial current-month filter applies to `DeliveryDate`, falling back to `DeliveryNoteDate`, so an item delivered last month and still billable this month is excluded until the operator changes the filter. A source chooser can support lookup, but this is not an as-of eligibility read. The chooser uses `DeliveryNote/components/list/list.component.ts:134` and `DeliveryNoteService.cs:342`. Selecting a dated delivery only starts preview; agreement and coverage guards apply on the server later.
3. Speed explicitly distinguishes Date-to-Date, Calendar Month and Thirty Days, and its due rows already carry invoice dates. Sigma's `EquipmentRentalInvoiceService.Billing.cs:29` saves the UTC creation day and `:31` stores Hour/Day/Week/Month as the rule. The reference does not settle which cutoff cycle and proposed date Sigma should adopt for newly discovered periods. Those are separate from the existing pricing formulas and fiscal-period rules.
4. Server controls reviewed and present: approved open agreement and actual delivery boundaries, approved and unconsumed time sheets for hourly billing, positive pricing under the saved contract, duration overlap prevention, and preview-token validation inside the write lock. The generated state is a priced draft. Financial approval, journal posting, receipt collection and permissible void are owned by Equipment invoice finance. Odoo's comparable draft-to-post flow agrees with this separation. The screenshot provides no basis to change the current accounting or posting decision.

## Integration and evidence limits

- Route entry remains the unified Invoice list with Equipment as a source/type and a dedicated create route. The current guide says to choose a delivery before billing. Financial actions proceed through the equipment invoice details/finance owner.
- The delivery grid is server-paged and uses the shared table and cached customer references. Preview, generate, and financial reads are direct operational calls. Component guards and cancellation were inspected in source. No runtime, concurrency, SQL plan, or performance assertion is made.
- A parity decision would confirm due-period calculation and the source of the proposed invoice date. A separate decision would be required for merged invoices. Existing draft creation and posting should continue to use their financial owners and safeguards under either entry route.
- Application build, tests, lint, browser verification, database execution and migrations were not run. No subagents were used. The review contains findings and evidence only.
