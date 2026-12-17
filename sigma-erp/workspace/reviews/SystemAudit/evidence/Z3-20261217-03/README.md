# Z3-20261217-03 · 17 December 2026

[Operations](../../PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-03) · [Tracker](../../QA_EXECUTION_TRACKER.md#wave-three-03) · [Historical data](../../DATA_CORRECTION_REGISTER.md#trial-three-03)

Backend 6a50be10 and Angular 1fbfd9ff. Local SQL Server used the three isolated QA copies from cycle 02, synthetic tenant 47001 and branch 1. The trial host was read only. No documents, credentials or tenant dumps are attached.

## Attempts

| Attempt | Input and expectation | Result |
| --- | --- | --- |
| O15 | Reproduce O-10 on the same exempt customer using a new vehicle. Date-to-date rent 2500, 15 Dec 2026 to 15 Feb 2027. | Authenticated lookup returned 5000 with tax 0. Lease 5 submitted with 5% and two files persisted 0% and 5000. The original closed lease 2 remained at 7875 and 5%. Zero-length handover returned 400. The original rejection text allowed equality and was replaced using the existing bilingual lease invoice date key. |
| O16 | Concurrent generate from one preview fingerprint, approve separately, close, try a later period. | One 200 and one 409. Invoices 151 and 152 split on 15 Jan with no gap or overlap. Each had 2500 net, zero tax, debit 2500 and credit 2500 in journals 200964 and 200965. Both approvals succeeded. Close returned 200, one collection was recorded and the saved amount remained 5000. Preview to 15 Mar returned 409. |
| O17 | Change the active order for two required documents in the local copy. Load both checklists. Read linked rental documents. | Both changed from 2,1 to 1,2. First file reads returned 404 because prior QA images had been archived outside the live storage root. Restored synthetic files for the run. Both rental document requests returned 200 with byte equality. Lease document list returned 200 with two links verified in SQL. No claim of lease binary download or forced interruption recovery. |
| O18 | Reverse the prior synthetic block in the local copy, extend rental 4 from three days to five at 100. | Update and readback returned 200. SQL confirmed 20 Dec, amount 500, signed rate 100. Rental 3 retained 85. No hosted adjustment. |
| O19 | Check mobile and desktop print and the January month end. | At 390×844 touch emulation and 1366×800 desktop the create and detail widths matched the viewport. The closed lease sample showed two months, 2500 per month, zero tax and 5000 total on a single A4 page. Rasterized pages at 600 px matched. Authenticated quote for 31 Jan through 31 Mar 2027 returned 5000 and zero tax. |
| O20 | Check overlap against the independent invoice item and movement tables. | 15 pairs across 12 leases, no active linked lease invoice item. No safe duplicate candidate. See the historical register. |

## Reproduction and limits

- The .NET 10 run covering LeaseWave1AuditTests, LeaseWave2AuditTests, LeaseWave3AuditTests, LeaseInvoiceGenerationTests, RentalWave2AuditTests and AgreementHandoverBindingTests passed 92/92 before final extension and message changes. Existing analyzer warnings remain.
- Seven targeted cases then yielded five passes and two failures. The new February fixtures omitted the vehicle required by the branch write check. Seeded a same-branch vehicle without changing access enforcement. The final overlapping run passed 28/28 across Lease_preview_save, Extending_a_February_end, LeaseInvoiceGenerationTests, LeaseWave2AuditTests and LeaseAgreementDocumentMediaAccessTests. Verify 2027 and 2028, both February lengths, consecutive equal charges and a March 31 end. Included customer classes are standard, zero-rated and exempt. Do not sum these runs.
- Angular development build and paired browser checks preceded the final date wording and extension edits. Final scoped Chrome Headless run passed 159/159 across Rental/Agreement, Lease/LeaseAgreement, agreement handover and print utility specs. Launcher shutdown warnings followed success. ESLint passed all 11 changed files. The runtime and physical acceptance of the last edits remains open.
- Stored original amounts, approvals and prior invoice items were preserved. Deploy both application changes together. Recheck a fresh agreement and a saved one after deployment. If rolling back, restore the matched application pair and reconcile any newly issued invoices before further posting.
