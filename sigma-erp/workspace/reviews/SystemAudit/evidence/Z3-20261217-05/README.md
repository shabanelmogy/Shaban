# Z3-20261217-05 · 17 December 2026

[Operations](../../PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-05) · [Tracker](../../QA_EXECUTION_TRACKER.md#wave-three-05) · [Findings](../../DEFECT_REGISTER.md#wave-three-05) · [Data](../../DATA_CORRECTION_REGISTER.md#trial-three-05)

Local Chrome against three isolated LocalDB copies, tenant 47001 and branch 1. Started with Backend 46d72405 and Angular acaf4f2f. Retested on 66f49c2a and 2678f19a. Two authenticated browser sessions. All document transitions below used visible controls. SQL verified the persisted results and scoped temporary grants. No hosted writes.

## T41 · Quotation through return

| Attempt | Check | Local evidence |
| --- | --- | --- |
| O27 | Create inquiry 1 through the list dialog. Use its action to create quotation 2. | The editor fixed the customer and carried over the model, type and one unit. Monthly rates entered for years 1–5 were 2175.50, 2075, 1975, 1875 and 1775. The initial pending status changed to internally approved, then customer approved, through two separate confirmation actions. The approval for the customer was recorded by the authorized trial editor. |
| O28 | Create master 2 for 17 Dec 2026 to 17 Dec 2027. Approve it and open the vehicle item. | All five prices appeared on the master. The 12-month selection priced rent at 2175.50 × 12 = 26106.00. Customer tax resolved to 0. Missing files initially blocked handover. Two synthetic PNG files allowed lease 7 to save. SQL confirmed inquiry 1 → quotation 2 → master 2 → lease 7, item 2. Creating another master was disabled and the inquiry no longer offered quotation creation. |
| O29 | Search by master to 17 Feb 2027, select both periods, preview and generate. | The preview warned that the synthetic credit limit of 100 was exceeded. Generation succeeded under the existing policy. Invoices 155 and 156 covered 17 Dec–17 Jan and 17 Jan–17 Feb, 2175.50 each, zero tax. The first detail showed the correct rate. The unified list showed 0.00 and blank plate and period. |
| O30 | Open Approval Status as the editor, then approve each level through the assigned approver session. | The editor could not decide. The separate approver recorded both decisions. Journals 200968 and 200969 posted, each with 2175.50 on both sides. February ledger entries JV0033 and JV0034 moved account 1700 from 16198.00 to 18373.50 then 20549.00. |
| O31 | Reopen the used item and compare the corrected register after rebuilding the applications. | Before correction a second editor accepted inputs despite zero available units. After correction it displayed the exhaustion message, no upload fields and disabled Save even after Retry. Page widths 390 and 1366 matched the viewport. Dialog widths 364 and 1338 had no horizontal overflow. Both posted rows showed Z302-1, 2175.50 and the exact saved periods. |
| O32 | Close early from the list on 17 Feb 2027 at 21:33, customer initiated, mileage 400 → 840. Search to 17 Mar. | One collection movement, closed status and no further eligible period. The billing history at both widths distinguished estimated annual contract charges 26106.00 from posted invoices and open receivables 4351.00. Drafts, unbilled closing fees, receipts and deposits were zero. Closing preserved both postings. No third invoice, credit adjustment or collection of money was needed for this test. |

## T11 · Price variants

| Attempt | Failure and correction | Retest |
| --- | --- | --- |
| O33 | A confirmed three-day booking at 85 per day kept GPS at 30 when converted to five days. An independent one-day UI fixture showed 435 instead of 475 after the same duration change. Both reused the original extra quantity. | At five days the service kept 85 against requested 100, GPS became 50, discount 15 and 5% tax produced 483.00. Deselecting GPS yielded 430.50. At two days with the GPS rate omitted it used 10 per day and yielded 183.75. The UI returned 475 then 190 before discount and tax. |
| O34 | Extend the browser unit fixture with weekly 7, monthly 22, mileage 10 units/day at 0.50, and a single fee of 19. Check customer rules separately. | Five days = 548, 31 days = 3198, two days = 248. Service checks covered an active card at 150/day versus fallback 200/day on expiry, a 10% customer discount on 100 versus manual 7, day bands, included and unselected charges. These pricing variants used automated fixtures. |

## Verification

- Scoped dotnet test on SiGma.BranchAccess.Tests, .NET 10, no restore. RentalWave2AuditTests, unified invoice source visibility, LeaseWave2AuditTests, lease invoice generation, master and quotation filters. First run 100/101 with GPS at 30 instead of 50. Corrected and added a shortening case. Final result 102/102.
- Angular CLI test in ChromeHeadless. Selected rental agreement, booking, rental quotation, lease inquiry, quotation, master and agreement, invoice list and lease generation specs. Default TypeScript discovery also compiled unrelated balance sheet, equipment, attendance and login specs with five type errors. A temporary scoped configuration isolated these tests. First scoped run 483/484. Both the GPS correction and expanded quantities passed 484/484. No changes to unrelated specs or committed build configuration.
- Angular development build passed. ESLint passed all ten changed TypeScript and template files. A cold local sign-in returned 503 once before retry succeeded. No application timeout asserted. No production benchmark or full suite run.
- Invoice projection uses existing columns on the same filtered page. No additional round trip or schema change. Lease quota uses the existing source response and server transaction. Rental quantities recalculate in the form and writer without changing tariff selection. Physical device, printer, hosted pair and independent accounting acceptance remain separate.
