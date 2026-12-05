# Excess KMs invoice generation — final reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Database migration | Applied and verified on Sigma development |
| Owner verification pending | yes |
| Scope | Closing-configured rental agreements with one matching delivery and collection |

The decision and evidence are in [the maintenance plan](EXCESS_KMS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md). The new entry in the Invoice Type menu opens the same kind of routed source-selection workspace as rental generation. UI1/4/6 owns the fixed regions, filters and table. UI13 owns the vehicle-reading detail dialog. UI26/28 owns exact grants and session-scoped read lifetimes. The English/Arabic invoice guide explains the eligible scope and where to open the generated invoice. The dropdown label, source filter, list link and saved view identify Excess KMs independently of ordinary rental invoices.

The server uses the persisted rental allowance, rate, matching dated movement readings and closed settlement revision. It revalidates the selected agreements and fingerprints under the Agreement, RentalAgreement and InvoiceBase locks. It uses the existing invoice numbering, tax, currency precision and accounting owners, credits the rental Mileage link and saves the invoice, posted journal and source evidence in one transaction. The new tenant/agreement uniqueness key protects repeat generation independently of rental periods. Generic edit/deletion and return reopen have guards. Lease, monthly and replacement-period billing are outside this delivery.

| Evidence | Source result | Pending |
|---|---|---|
| Grid contract | Agreement, customer, start date, period, vehicle detail, allowed/driven/excess distance and invoice number are backed by the source candidate VM. Amounts and tax are displayed for review in the vehicle detail. | Desktop/narrow RTL, keyboard, selection and successful generation journeys |
| Persistence | Migration `20261203120000_AddExcessKmsInvoiceSource` adds the source record, foreign keys and unique consumption index. The migration designer and snapshot model bodies match. Database schema and EF history were verified after application. | Application-level persistence and generation verification |
| Numbering | Excess KMs is a separate saved type and uses the existing Invoice sequence. | Verify the configured numbering profile, branch, posted journal and Mileage account |
| Data readiness | Missing, conflicting, multisource and unauthorized movement evidence fails candidate eligibility. No legacy backfill. | Verify sample closed agreements, matching dates, inactive customers and zero/positive distance |
| Security | Read through reviewed `Invoice.GetExcessKmsCandidates` with Invoice View and Customer Lookup. Write through reviewed `Invoice.GenerateExcessKms` with its read prerequisite and branch write protection. | Grant activation, denied branch, stale preview and direct endpoint checks |
| Performance | Direct operational reads. Customer lookup uses the existing reference cache. Source rows are bounded per search and movements and consumed invoices are read by batch; the result computes a true count of eligible rows. | Query timing, selection at the cap and per-tenant scale |

## Development database migration

On 2026-12-03, the SQL derived from migration `20261203120000_AddExcessKmsInvoiceSource` was applied to the verified hosted development database `db_a82a9c_sigmaoperations1` on `SQL5106.site4now.net`. The transaction acquired the EF migration lock, checked the expected baseline `20261202185418_TripBookingUniqueNo` and recorded the new migration in `dbo.__EFMigrationsHistory` with EF version `10.0.13`.

A separate read after commit verified the history entry and `dbo.ExcessKmsInvoiceSource` with 19 columns, its primary key, trusted foreign keys to `Invoice` and `RentalAgreement`, and unique indexes on `InvoiceId` and `(SubscriptionId, RentalAgreementId)`. The source table was empty. Invoice and rental agreement counts stayed at 60 and 26, respectively. The migration performed no backfill.

## Application verification

Source checks used scoped Git diff checks, C# syntax parsing, bilingual resource inspection and ESLint. No application build, automated tests, browser verification, commit or application deployment was run. End-to-end generation and accounting verification remain pending. Existing changes in the working trees were retained. No subagents were used because candidate identity, journal boundaries and authorization required a sequential contract.

Suggested commits: `feat(invoice): generate excess mileage invoices on rental close` (backend), `feat(invoice): add the excess mileage generation workspace` (frontend), and `docs(invoice): reconcile closing-only excess mileage invoicing` (documentation).
