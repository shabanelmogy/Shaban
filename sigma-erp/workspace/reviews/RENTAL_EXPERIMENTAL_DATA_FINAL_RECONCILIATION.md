# Rental experimental data review and repair

| Item | Value |
| --- | --- |
| Status | Closed |
| Owner verification pending | yes |
| Date | 2026-12-02 |
| Scope | Hosted Sigma development ERP, subscription 1007, Rental sidebar workflow |

## Scope

Reviewed rental tariffs and cards, quotations, master agreements, bookings, planner inputs, operating agreements and driver time sheets. Checked deposits, receipts, accounting and rental invoice dependencies before making any repair. The Rental user guide was reviewed as navigation context and the Lease sidebar was outside scope. This was a data-only change. The source-backed screens and functions are mapped in the [Rental sidebar financial review](Rental/RENTAL_SIDEBAR_FINANCIAL_IMPACT_ANALYSIS.md).

## Committed repairs

| Area | Fix and evidence |
| --- | --- |
| Booking | Corrected four New records using the writer's elapsed day/hour formula and cleared incompatible vehicle assignments while preserving requested classes and existing amounts. Three of those bookings received explicit legacy demonstration numbers. Archived inactive, unlinked booking 3, which had an archived pickup and return branch, no receipt, no source agreement and contradictory unposted charge rows. |
| Booking charges | Archived 150 unowned or archived-booking charge rows after checking for live accrual use. Row contents and the booking audit/document history were retained. |
| Quotation | Recalculated independent pending quotation 5 from its stored line using the domain's legacy VAT and discount rounding rules. Gross is 131.25 and net is 65.62. Numbered pending quotations 5 and 31 with explicit demo identifiers. Archived the empty pending quotation 12 after checking it had no items or master links, and reconciled four live children under already archived quotations. |
| Rental agreements | Voided duplicate 117 and retained 116. The reservation source, customer, vehicle, branch, time window, saved amounts and eight charge snapshots matched. Duplicate 117 had no financial or operational dependencies and no issued invoice. The void kept its audit and original charge rows. |
| Tariff cards | Replaced eight placeholder titles. Existing card periods, percentages, flags and assignments were preserved. |
| Driver time sheets | Archived five entries dated outside their agreements' operating windows. There were no invoice lines or approval locks on those records. No work hours were inferred. |

## Internal demonstration records

- `DEMO-RENTAL-BOOKING-01` reserves `DEMO-RENTAL-01` at Default Branch 20 from 2026-12-03 at 09:00 to 2026-12-05 at 09:00. The booking remains New and has a creation history entry, a daily rent line of 500, net charge of 1,000 and estimated total of 1,050. Its advance, deposit and linked receipt count are zero. `DEMO-RENTAL-02` is a second vehicle under the same active internal class and has no booking in this fixture.
- The demonstration uses two BMW 3 Series sedans and a fictional driver attached to the existing demo corporate customer. Both vehicles use synthetic identifiers. Their class is hidden from the external booking plugin. A separate default demo tariff copies the existing same-class daily rate for one to ten days. [BMW 3 Series](https://www.bmw-dubai.com/models/the-new-3//) · [ACRISS matrix](https://www.acriss.org/car-codes/expanded-matrix/)
- `DEMO-RENTAL-QUOTE-01` is a pending one-month quote for one standard sedan. It uses the existing approved test quote's 1,000 monthly unit rate and the tenant's configured VAT. Its stored gross and discounted total both equal 1,050. No agreement was opened from it.

## Verification and remaining decisions

All three operations passed a rollback rehearsal before commit and produced no additional changes on replay. Independent SQL returned six non-deleted bookings and six non-deleted quotes. It found zero live booking charges with an archived or absent owner in the checked booking scope, zero bookings with a deleted pickup or drop-off branch, zero live items under archived quotations and zero active time sheets outside contract dates. The booking's selected charge, no-payment state, demo fleet link, plugin visibility and draft quotation totals were verified directly. Fifteen before and after controls matched for invoices, accounting, receipts, deposits, notifications, master agreements, existing tariffs and rates, settings and existing card commercial rules.

The initial review found three overlapping open rental agreements (14, 21 and 22), two master agreements that disagree with their linked quotation customer and three legacy tariffs without a daily rate. The follow-up decisions and verification are recorded below.

This change required no application build, lint or schema action. Database verification completed. The internal Rental screen and planner path remains for interactive acceptance. Suggested documentation commit message is `docs(rental): record demo data repair and verified exceptions`.

[Legacy data and quotation identifiers SQL](RENTAL_EXPERIMENTAL_DATA_REPAIR.sql) · [Internal demo scenario SQL](RENTAL_EXPERIMENTAL_DEMO_SCENARIO.sql)

## Follow-up decision for the internal demo

The owner asked to apply the suitable decisions to the remaining data. Tariffs 3, 8 and 9 were marked inactive. Their vehicle classes were already inactive and the exact lookup found no rate rows, including archived rows. Existing prices and card rules were preserved.

Legacy master agreement 3 was archived as an unapproved draft with a mismatched quote customer and no live operating agreement or approval lock. Approved master agreement 2 was expired, had no operating child and linked to the same unapproved quote for a different customer. Its active flag was cleared using the existing activation contract. The original approvals, customer and quotation links were preserved for both records.

The independent demonstration quotation `DEMO-RENTAL-QUOTE-MASTER-01` is explicitly fictional and pre-approved so the internal operator can practice approving the matching pending master agreement `DEMO-RENTAL-MASTER-01`. The rehearsal copied the amount and one valid line from the existing pending training quote, which still supports the quotation approval exercise. The new master covers 2026-12-03 through 2027-01-02. None of these examples created an operating agreement, invoice, movement or payment.

The rollback rehearsal and the commit agreed on the affected rows, and replay affected zero. SQL confirmed zero active default tariffs without a regular daily rate and zero active master agreements with a mismatched quote customer. The new master and quote have the same customer and the quote retains its demonstrated total of 1,050. All 13 independent content controls matched across bookings, operating agreements, receipts, debit notes, delivery and collection movements, invoices, journals, payments, deposits and tariff rate rows. Interactive screen verification remains pending.

[Follow-up SQL, defaulting to rollback](RENTAL_EXPERIMENTAL_DATA_FOLLOWUP.sql). Suggested documentation commit message is `docs(rental): record follow-up demo data decisions`.

## Overlapping agreements and connected movements

Agreements 14, 21 and 22 were created on 29 and 31 October 2025 and were
assigned to vehicle 2. They predate the December 2026 changes. Reproduction
against the current source also identified a write gap in the Rental workflow.
Creation, batch creation, edits, delivery-date changes, reopening and
administrative imports of open agreements use the same tenant-scoped open
schedule and writer locks. An agreement may start at the exact return time of
another agreement. A conflicting import fails its affected chunk under the
existing import persistence contract.

The authorized cleanup archived all three agreements using the normal
soft-delete flags. It also archived 182 charge rows, seven debit notes without
posted journals, four collection movements, one delivery movement, two
receipts and one unlinked receipt allocation. The original identifiers and
values remain available in the archived rows.

Receipt 2 contributed 3 to the shared cash deposit 11. Its detail was archived.
The remaining receipt 5 still contributes 200. Deposit 11 and both sides of
posted journal 56 were reconciled from 203 to 200. Receipt 5, its own journal
and the surviving deposit line matched their before-cleanup controls.

Independent queries found zero overlapping pairs of open Rental agreements
and zero live charges, receipts, debit notes, collection movements and delivery
movements for the three archived agreements. The six unaffected-row checksum
controls matched. A repeat rehearsal found zero additional changes. No schema
migration was required. [Verified cleanup SQL, defaulting to rollback](RENTAL_LEGACY_OVERLAP_CLEANUP.sql)

The scoped Server API build and all seven focused regression cases passed.
The cases cover overlapping and adjacent times for delivery changes and
imports, and rejection on reopening. ESLint passed for the changed English and
Arabic Rental guide content. Publishing the writer changes, interactive screen
verification and concurrent SQL Server request testing remain pending.

## Demo data checks by Rental screen

| Screen | Demonstration and data check | Recorded disposition |
| --- | --- | --- |
| Default Tariff / Tariff Cards | Select the active demo vehicle class with a daily rate. Review card names against their branches, date ranges and adjustment settings. | Demo tariff and title repairs verified in SQL. Interactive review pending. |
| Quotation | Open the pending demo quote with its one matching line and verify displayed totals and the approval prerequisites. | Pending quote and amounts verified in SQL. Interactive approval pending. |
| Master Agreement | Open the pending demo master and check that the approved quote, customer and coverage dates match. | Links, approval state and dates verified in SQL. Interactive approval pending. |
| Booking / Planner | Find the named demo booking and vehicle during 3–5 December 2026, alongside the second available demo vehicle. | Booking dates, status, charge and vehicle links verified in SQL. Planner display pending. |
| Rental Agreement | Use the agreement form to exercise an available vehicle and a time conflict. Check the saved contract dates, action eligibility and linked movements. | Historical overlaps cleaned and independently checked. Interactive exercise pending. |
| Driver Time Sheet | Use an eligible agreement and enter a date within its operating period. Review the linked contract and driver labels. | Out-of-window rows archived and reconciled. Interactive exercise pending. |

Suggested commit messages by repository:

- Backend: `fix(rental): reject overlapping vehicle assignments`
- Frontend: `docs(rental): explain vehicle schedule conflicts`
- Documentation: `docs(review): require screen data readiness evidence`
