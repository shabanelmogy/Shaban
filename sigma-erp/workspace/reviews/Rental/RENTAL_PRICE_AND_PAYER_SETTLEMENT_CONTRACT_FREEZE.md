# Signed rental pricing and payer settlement corrections

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Owner adoption | 2026-12-04, continue with the recommended options |

The confirmed booking owns hourly and half-day rate and unit. The agreement retains this rate and unit and derives rent from elapsed hours rounded up. A signed half-day covers up to 12 hours. A longer actual return needs manual review. One short-duration contract is one period for invoice eligibility. Existing Advance and Post timing applies to its boundaries.

Capture effective regular daily, weekly and monthly bands using per-type card/default selection, branch adjustment, eligible card discount, and the applicable young driver rate. Preserve the signed contract rate for manual and master agreements and the existing remainder policy. Never use today's tariff at return.

Customer and driver differences are independent. A positive difference creates a rental invoice draft for that payer and a negative difference creates a credit in that payer's name. A zero difference produces no document. Manual review supplies a gross earned total for each applicable payer. Reuse the original settlement case, transaction, period checks, accounting owners and invoice approval workflow. A case with multiple invoice drafts resolves only after all are posted.

The earlier review read Speed guides and the dated code before the pinned Odoo workflow. These references support workflow context. The user's decision and the current Sigma approved posting and pricing contracts govern the implementation. Keep the Agreement routed editor, Billing History action dialog, and current finance approval screen. No screenshots were supplied.

## Reconciliation

* The Agreement editor displays the booking unit and rate and previews the amount from the scheduled timestamps. The server reads the source booking again and validates rental type, vehicle type and short-duration limits. The same source amount feeds periodic candidates. A standalone delivery-date change cannot reschedule a short-duration agreement. Use the agreement editor to review both timestamps.
* The tariff calculator and signing snapshot share branch, card and young-driver resolution. The snapshot selects default or card tariff per rental type. Ordinary metadata edits retain the snapshot. Return repricing reads signed rates and the captured bands. No historical balances or snapshots were rewritten.
* Billing History exposes payer differences and resolution links. Settlement creates documents through the existing invoice and credit-note owners. Driver credit-note admission applies only to the settlement writer with a matching rental agreement and driver. Retries reuse the case and documents. Final invoice approval retains the case in Approved until both linked invoices are posted. Late charges and period coverage ignore both settlement invoice outputs.
* Grid, filters, routes and providers use the existing contracts. The billing history changes extend its direct operational read and action payload. No additional lookup or cache. The agreement preview reuses the route bootstrap and source booking lifecycle. The scoped source review did not establish SQL latency at volume.
* The bilingual in-app Rental guide documents short-duration pricing, manual review, split settlement and final posting. Angular and backend keep their existing shared controls, money policy, journal owners, and permissions.

## Schema and data

Migration `20261204070745_AddRentalSettlementDriverDocuments` applied by ID to the verified experimental database `db_a82a9c_sigmaoperations1` on `SQL5106.site4now.net`. The baseline was `20261203150000_AddMiscInvoiceDocuments`. Reviewed generated SQL added two nullable integer columns to `RentalSettlementCase` and recorded the migration. Independent readback confirmed the history row and both columns. Zero settlement records existed before and after. No row conversion was needed.

## Executed verification

* The scoped backend test command built ServerAPI and its dependencies. All 22 tests in `RentalSettlementPhasesTests` passed. Cases cover hourly booking through invoice candidate, frozen weekly remainder after a tariff edit, separate drafts and retries, and a posted taxable driver credit with a zero customer difference. The driver credit test uses the existing relational SQLite setup to exercise the currency snapshot and journal.
* The Angular application compiler passed with `ngc -p tsconfig.app.json --noEmit`. ESLint passed for eight changed application source, template and vocabulary files. The scoped Karma run passed all 15 Agreement source-access tests using a temporary test config.
* Scoped whitespace and documentation checks passed. All eight recipe packets were current. EF reported no pending model changes after the migration.
* A single reviewer traced both repositories and the documentation. This round retained the existing runtime ownership and shared UI components.

Mounted acceptance remains pending. Verify an hourly agreement and its invoice source, an eight-day return from a two-week agreement with a branch adjustment, and a split settlement with different outcomes on each payer. For two positive drafts, post each through the current approval workflow and verify the status resolves after the second one. Validate branch-denied and fiscal-period-denied outcomes in the running application.

Suggested commit subjects are `fix(rental): preserve signed rates and resolve settlement by payer` for the backend, `fix(rental): show hourly pricing and payer settlements` for Angular, and `docs(rental): reconcile signed pricing and payer verification` for documentation.
