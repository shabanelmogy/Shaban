# Excess KMs invoice generation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-03 |
| Owner decision | Immediate invoice and journal generation approved. The owner asked to continue after the closing-first recommendation. |

## Frozen implementation scope — 2026-12-03

- Deliver rental closing only. The saved rental excess invoicing rule must be Agreement Closing. One tenant-scoped delivery and one collection must be visible and agree on the customer and vehicle. The collected reading and timestamp must match the closed agreement. Multiple-vehicle and monthly accrual require a separate boundary-reading contract.
- Use the rental settlement day basis of at least one calendar day from agreement start to actual return. Use the single selected, customer-billed saved mileage allowance and excess rate. Amount is positive distance above that allowance times the saved rate, rounded under the base-currency policy. Resolve customer VAT through the existing tax policy. Treat invalid or ambiguous sources as skipped, with a search notice.
- Generate one standalone invoice per selected agreement and post it immediately. Use the established Invoice numbering sequence. Post Mileage revenue with the invoice and journal under the saved agreement branch. Keep ordinary rent sources separate, and save the closed settlement revision and authoritative odometer values in a unique tenant/agreement source record. Void, general edit and deletion cannot reopen consumption.
- The candidates endpoint accepts cutoff, customer and agreement filters. Generation accepts cutoff, agreement IDs and server-generated fingerprints. It re-reads sources under the existing agreement and invoice transaction locks. The authorized invoice branch and exact reviewed endpoint grants gate access. The cutoff is also the invoice date, matching existing generation.
- Use the routed financial generation workspace pattern, with vehicle-reading detail, result count, selection, a fixed Generate action and access-controlled saved invoice links. The detail uses the core invoice viewer and prints the saved measurements.
- Migration `20261203120000_AddExcessKmsInvoiceSource` adds the source table and independent unique key without backfill. It was applied and verified on Sigma development on 2026-12-03. See [the final reconciliation](EXCESS_KMS_INVOICE_FINAL_RECONCILIATION.md#development-database-migration).

## Scope and source evidence

Add Excess KMs to the Invoices type menu and open a rental source-selection and generation workspace. Keep the ordinary rental, lease, and return workflows in place. The attached screenshot supplies the workflow and content. Use Sigma's existing rental generation workspace for the routed layout and its shared FilterPanel, DataTable, selection, state messages, and fixed actions. The financial write belongs to backend pattern 3 and the existing invoice accounting owner. PLAN-00 recipe drift check passed for all eight packets. No application source, database, or financial records changed in this review.

| Evidence | Classification | Requirement or implication |
|---|---|---|
| 123.PNG, request of 2026-12-03 | Explicit | As of Date, Customer, Agreement No, Search, Count, row selection, Generate and Close |
| 123.PNG grid | Explicit | Agreement, Customer, Start Date, Excess Invoicing Period, Vehicle Wise Detail, Allowed KMs, Driven KMs, Excess, Invoice No |
| Speed Vouchers / Invoices guide, then controller C1323 | Confirmed reference behavior | Searches by as-of date, customer and agreement number. Returns agreement-period rows and vehicle readings. Selects uninvoiced rows and displays generation results. |
| Speed C0569, separate from C1323 | Confirmed reference scope | Agreement category 1 opens rental close. Do not interpret the Speed numeric category through Sigma's different enum. |
| Odoo 19 pinned Fleet odometer documentation | Complementary | Odometer records support historical mileage reporting. The documentation supplies no rental allowance, excess rate, or billable source-period rule. |

## Existing-state inventory

| Concern | Current owner and behavior | Constraint |
|---|---|---|
| Invoice menu and saved documents | Angular Invoice list, route registry and `InvoiceAccessScope`. Saved source routes depend on invoice classification. | `EKM` exists in `InvoiceTypeCode`. The enum value alone supplies no generation route, authorization, saved classification, or posting. |
| Generation | `InvoiceController` and `IInvoiceService` expose rental and lease candidates, preview and generation. `RentalInvoiceGenerationService` owns source revalidation, branch scope, a transaction, and posting. | No excess-specific candidates, preview, generation action, or consumption identity. Ordinary rental overlap rules cannot be reused as the excess deduplication key. |
| Meter and contract | `Agreement.KMs`, `RentalAgreement.ActualKMs`, saved rental mileage `BookingCharge.AllowedPerDay` and `ExcessRate`, delivery/collection movements with vehicle, agreement and date. | `Vehicle.KMs` is a current value. No invoice source projects a reliable reading at each monthly boundary. Multiple vehicles require complete and attributable intervals. |
| Billing settings | `SettingsCommonModel.MonthlyExcessKmsInvoicingRule` contains `Monthly` and `AgreementClosing`. | The setting has no corresponding excess generation consumer. |
| Financial mapping | `InvoiceAccountingService`, `RentalInvoicePostingPolicy`, existing rental Mileage account link, customer tax policy and document numbering. | Ordinary rental sources map to rent revenue. The new type needs explicit Mileage mapping and verification that its numbering configuration resolves the existing excess category. |
| Neighboring owner | Lease close can add a Mileage settlement line. | This task targets rental agreements. The lease settlement stays outside the new source and its charges cannot be imported into it. |

### Override and forwarding review

Use a focused source/generation service through the established invoice controller/facade. Keep the generic list and editor owners. A generation entry point has independent financial invariants and needs explicit routing. Additional overrides and forwarding methods need an identified consumer and behavior at contract freeze.

## Logic ambiguity and decision review

| Decision | Evidence | Status | Owner action |
|---|---|---|---|
| Standalone invoice and journal at Generate | User answered yes to an independent invoice, immediate journal, Mileage revenue and existing customer tax policy. | Confirmed | None |
| First eligible billing scope | Rental has saved initial and return readings. The monthly setting exists, but the generator has no authoritative period-end read contract. | Confirmed by continuation after recommendation | Limit the first release to closed rental agreements configured for closing, with complete verified readings. Keep the saved monthly setting intact. |
| Multiple vehicle segments | Speed exposes reading details by vehicle. Sigma saves vehicle-specific movements, but this review has not proven gap-free source coverage for every rental transition. | Derived for complete matched segments, unverified otherwise | Validate source coverage before admitting a candidate. A current odometer value or an interpolated date is insufficient. |
| Allowance and price | Saved allowance and rate on the selected mileage charge. Rental settlement uses elapsed calendar days with a one-day minimum. | Derived and frozen for closing | Verify real delivery and return evidence in development. |
| Invoice numbering and access | Core Invoice sequence, Mileage account mapping, reviewed candidate/generation actions and branch enforcement. | Source frozen, deployment configuration pending | Verify the numbering profile and grant the new actions through the existing permission catalog. |

## Options and gap decisions

| Option | Correctness and compatibility | Decision |
|---|---|---|
| Start with closing-configured rental agreements | Uses saved delivery/return readings. Leaves monthly policy intact and avoids inventing a reading. | Selected first release |
| Enable monthly generation upfront | Needs verified agreement and vehicle readings at each period boundary, interval ownership, and duplicate prevention across closing. | Follow-up once the reading contract is confirmed |
| Put excess into ordinary rent invoices | Changes ordinary rent consumption and conflicts with the approved standalone invoice and journal. | Excluded |

Keep the existing invoice hub, rental generation workflow, account mapping owner and partner tax policy. Extend the invoice type menu, saved invoice source classification, routing, numbering and journal metadata. Create a focused excess candidate and posting workflow and durable source-period identity. Reuse shared filters, typed columns, selection, busy states, retry, and protected navigation. Preserve existing invoice types and translations.

## Impact map and proposed target contract

| Area | Producer and consumers | Contract to freeze |
|---|---|---|
| Discovery | Rental agreement, posted movements, saved mileage charge, settings → excess candidate service → routed workspace | Tenant and permitted branch scoped search with as-of date, optional customer and agreement number. Stable agreement/period key, true count and bounded reads. Results show the eight screenshot columns plus the identity needed to select, inspect and generate. |
| Measurement | Server-side source owner → candidate and saved invoice source | Capture source vehicle IDs and dated start/end readings. Reject missing, ambiguous, reversed or discontinuous readings. Calculate driven distance from matched segments, deduct the saved period allowance once, and bill only a positive excess at the saved rate. Expose measurements and source errors in vehicle detail. |
| Financial generation | Focused generator → invoice aggregate, document numbering, journal and saved invoice routes | Client submits source identities and a stale-data fingerprint. Server re-reads, reprices and verifies the open fiscal period and posting accounts. Approved standalone invoice credits linked Mileage revenue, with existing customer VAT and receivable treatment. Invoice, journal and source consumption commit atomically. |
| Duplicate prevention and lifecycle | Persisted agreement/period consumption → concurrent generators, history, view and print | Keep unique source identity independent of ordinary rental items. Use agreement and invoice write locks plus a database uniqueness boundary. Existing void behavior cannot silently reset billed excess; fix or credit through the approved financial workflow. |
| Access and failures | Invoice route/access policy and server endpoint prerequisites → menu, data, validation messages | Verify independent search and write grants with branch access, actor/session lifetime and server enforcement. Fail closed on unavailable source data, account links, numbering, fiscal period or policy. The existing Invoice No is a result of a saved invoice, never a preassigned placeholder. |
| Integration and guide | Invoice list source mapping, detail and print, localization and bilingual Vouchers guide | Show the excess type and saved source details through normal list, view and print entry points. Preserve current sources, filters and results. |

## Migration, data readiness and correction

| Data or configuration | Evidence and action | Verification and rollback |
|---|---|---|
| Meter inputs | Verify saved delivery/return identifiers, readings, times, vehicle agreement attribution and segments in the verified Sigma development database before accepting a dataset. No database evidence collected in this source review. | Flag incomplete rows and repair only from original readings through their owner. Keep existing readings and invoice rows intact. |
| Rate, allowance and billing rule | Check selected saved mileage charge, pricing snapshot and actual setting. Do not reprice historical rows from current tariffs or replace missing values with zero. | Candidate eligibility and negative cases before rollout. No historical backfill inferred. |
| Posting and numbering | Verify required Mileage link, partner receivable, VAT policy, fiscal period and excess numbering in the authorized target. | Missing configuration blocks generation; no automatic link or number setup. |
| Excess consumption | Scoped EF migration for the persisted period and vehicle evidence was applied to the verified development database. Existing invoices retain their source classification. | Reviewed the migration and model snapshot and verified schema, uniqueness and EF history after application. Retain evidence after any posted invoice. |

## Dependency-ordered implementation and verification

| Slice | Depends on | Expected evidence |
|---|---|---|
| Freeze first eligible scope, date basis, numbering, and permission/branch contract | Source discovery and owner scope decision | Contract freeze and data readiness checklist |
| Implement candidate completeness, charge computation and period identity | Frozen domain and data rules | Source diff plus cases for zero excess, missing readings, shortened period, multiple vehicles and excluded monthly contracts |
| Implement invoice source record and accounting write | Candidate identity, linked accounts and approved posting | In one transaction, invoice number, journal, source record and server-side duplicate rejection. Verify concurrent generation, stale data, denied branch and failed posting. |
| Wire the workspace and saved document paths | Verified producer/consumer shapes | Source-checked routes, filters, selection, count, result and bilingual guide. Browser acceptance for RTL, narrow width and keyboard remains owner-run unless authorized. |
| Reconcile migration, permissions and regression scope | Implementation and target authorization | Scoped diff per repository, build/tests/lint outcomes and manual verification reported separately. User requested no build or tests in this session. |

## Open decisions

- Monthly and replacement-period billing are outside the authorized first release. A later scope needs recorded period-end readings and a gap-free assignment interval history.
