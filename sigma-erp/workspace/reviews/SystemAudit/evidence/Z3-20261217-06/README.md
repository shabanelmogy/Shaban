# Z3-20261217-06 · 17 December 2026

[Results](../../PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-06) · [Tracker](../../QA_EXECUTION_TRACKER.md#wave-three-06) · [Findings](../../DEFECT_REGISTER.md#wave-three-06) · [Data](../../DATA_CORRECTION_REGISTER.md#trial-three-06)

## O35 · Angular 823d5c29

The previous run used a temporary compiler scope. This run used the standard project configuration. Updated the balance sheet statement shape, equipment shift enum, removal response type, current branch model import and login storage tuple types. The restored branch type also exposed two obsolete object literals. Replaced stale flags with the current branch codes and retained both transaction permission variants.

- TypeScript `tsc --project tsconfig.spec.json --noEmit --pretty false` passed with no diagnostics. ESLint passed on all five changed spec files.
- ChromeHeadless first executed 526 successful cases and three failures. Supplied only the report grant to the balance sheet actor for the two report failures. Located the staff timesheet edit and delete actions by title after Approval Status changed the menu order.
- Repeated `ng test --watch=false --browsers=ChromeHeadless` with 14 include paths. **529/529 passed** across the five affected folders, rental booking, quotation and agreement, lease inquiry, quotation, master and agreement, invoice list and lease generation. No custom tsconfig, compiler exclusions or application changes. This runs selected tests and does not count as an interactive device check.

## O36 · Lease attachment replacement

The checked-in test opens a loopback Kestrel listener on an ephemeral port, reads a multipart file and calls the actual upload controller, service and private store with a test identity. The client cancels on EF SavedChanges. Kestrel must observe the disconnect before cleanup continues. The server completes the action internally and the client sees cancellation. A fresh database read and a byte comparison must match the only remaining file.

The initial selection passed 39/40. The new test hit the in-memory transaction warning, then mismatched provider options between the test and seed contexts. Shared the same fixture-only options across both. The focused retry passed. This provider cannot prove relational commit timing.

A separate one-off LocalDB probe used SQL Server session-local copies of the agreement, lease, document, document type, vehicle, log and audit tables. The source was closed, invoiced lease 7 for the isolated local trial. Only the temporary copy was opened and given a synthetic file. EF writes were restricted to temporary tables. Initial probe setup exposed a missing test identity, missing EF accessor registration and a write-target check that misparsed INSERT INTO. Corrected the probe and kept the temporary-table restriction.

On the successful run, TransactionCommittedAsync triggered HTTP client cancellation on the first SQL commit. Kestrel observed the abort before returning to the controller. Both replacement and unclaimed-file cleanup transactions committed. Exactly one file remained, with the saved name and exact replacement bytes. After disconnecting SQL the original lease was still closed and invoiced with two logs and both links matching the two archived filenames. No application tables were edited. The SQL probe used test claims and a loopback route. It did not exercise hosted middleware or IIS.

## O37–O38 · Hosted trial, read-only

Use tenant 1007, live agreements joined by ID to non-void leases with IsClosed = 0 and EndDate before 2026-12-17. For the same vehicle compare each pair once, require two positive intervals and strict intersection. Separate zero or reversed dates first. Reconcile active related rows by tenant and agreement ID. See the [review register](../../DATA_CORRECTION_REGISTER.md#trial-three-06) for IDs and hold reasons.

- Of 24 overdue contracts, 12 participate in 15 overlap pairs, 11 have nonpositive periods and one has a valid period without overlap. No matching customer, dates and amount together. No actual return, active invoice item, invoiced flag, delivery, collection, master, quotation item or audit entry matched by agreement GUID. This does not prove that no other evidence exists.
- Cross-checked 20 related tables. Receipt 94 links to lease 45. Posted journal 223 has 100 on each side. ReceiptAllocationDetail, JournalVoucherAllocation and ReceiptChargeAllocation did not establish an allocation. No credit or debit note, receivable cheque, fine, accrual line, payment instruction, vehicle replacement or additional charge supplied a missing date. No private document contents opened.
- 1,342 charge rows link to nine overlapping contracts. Grouping type, selection, rate, units, total, inclusion, allowance and excess terms gave 27 combinations per 190-row contract, including 15 combinations among 66 selected rent rows. Each of the seven large sets contained 190 distinct charge GUIDs, no booking reference and 15 distinct rent rates. The full population has 15 contracts with no selected rent line, two with seven and seven with 66. LeaseAgreementService rejects repeated input types. LeaseInvoiceSourceService requires exactly one selected rent line. Earlier validation may also block these contracts. Do not treat the sum of old lines as an approved invoice or delete rows by matching totals.
- Latest live BlackList by descending ID is blocked (0) in both conflicts with the billing flag (false). AgreementHandoverPolicy checks this decision first. For vehicle 340, branch 20, type 42, the latest live status by ID was Available. No open non-void lease or rental and no live New or Confirmed booking ending after the check. Recheck availability for the desired period. No reservation or hosted write.

## O39 · Billing safeguards and .NET verification

Backend 6be8cdea. Reproduced each observed rent count on otherwise valid synthetic lease 101. The initial run passed 24/26. EF treated the added charges with preset keys as updates. Let the test provider generate their IDs. In all three final cases search returned the skipped-agreement warning and only leases 102 and 103. Explicit selection of 101 returned validation failure. No invoice item was present. No historical records were imported.

Ran scoped .NET 10 tests on SiGma.BranchAccess.Tests with no restore. The wider selection covered Lease, Rental, Booking, agreement handover and document settings, overdue and outstanding agreement reports. It passed 465/465 before adding the three rent cases. Rebuilt the test project and repeated LeaseInvoiceGenerationTests and LeaseAgreementDocumentMediaAccessTests, passing 26/26 with no skips. Comparing TRX test IDs gives 23 repeated and **468 distinct passing cases**. Existing warnings outside the two changed tests remain. No complete solution test run or deployment.
