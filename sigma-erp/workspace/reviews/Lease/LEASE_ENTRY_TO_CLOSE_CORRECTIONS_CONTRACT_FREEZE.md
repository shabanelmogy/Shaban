# Lease entry-to-close corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Basis | Owner requested implementation of the confirmed findings in [the entry-to-close review](LEASE_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md). |

| Decision | Contract and reference |
|---|---|
| Close amounts | Preserve the saved monthly rent basis for the scheduled contract window. Keep its amount when its rate is unchanged. If the operator changes the rate, apply it to the existing basis. Keep actual-return proration in the existing invoice source and preserve the previous closing-fee contract. Use the existing close context and shared editor dialog, as in Workshop Job close. UI7/13/19 and BE8/14. |
| Required rent | Close and both extension actions require a selected rent row. The dialogs present the choice as fixed and the corresponding service rejects an invalid request. Optional charges retain their controls. UI7/13 and BE8. |
| Extended period coverage | Keep existing customer policy periods and their weighting. Cut a partially covered period at existing live periodic invoice boundaries before apportioning charges. Emit only due uncovered slices. Preserve original invoice items and the existing re-preview, overlap and writer checks. BE8/15 and the [supplemental contract](LEASE_SUPPLEMENTAL_INVOICE_CONTRACT_FREEZE.md). |
| Source customer | Reuse the create-time inquiry/customer check on quotation update inside the existing transaction, before mapping. The routed quotation editor displays the linked customer as fixed. The existing unlinked editor retains its customer lookup. UI13/16 and BE8. |
| Data | Current-writer corrections use existing fields and indexes. Any already posted document correction needs the responsible finance workflow. The voucher for late manual charges remains an owner policy decision. |

## Source reconciliation

| Path | Implementation evidence |
|---|---|
| Agreement writes | LeaseAgreementService checks rent selection after matching the request charge IDs to the active rows. Closing retains an unchanged monthly rent amount and scales the captured amount when its positive rate is edited. The existing discount, tax, movement and fleet transaction still owns the final saved result. For a zero opening rate edited to a positive value, the estimate and writer use the scheduled month count with a minimum of one. |
| Invoice generation | LeaseInvoiceSourceService splits nominal policy windows at live periodic coverage boundaries. Date-to-date weighting retains the nominal start. The existing allocator handles rounding, and the candidate and generation overlap checks still exclude billed dates. Supplementary charge reservations retain their own source identities. |
| Quotation | LeaseQuotationService.AddAsync and UpdateAsync use the same inquiry/customer validation. AutoMapper still preserves the inquiry association. Angular uses the existing quotation detail and customer label for the fixed field. The affected Items template now uses the shared table-actions directive as a marker attribute. |
| Shared screen and access owners | The three Lease action dialogs use the existing shared EditorDialog and EditableCollectionTable. The routed quotation retains its shared editor tabs. Existing endpoint permissions, access recovery, lookup cache, routes and refresh behavior apply. The optional charge and standalone customer controls remain editable. |
| In-app guide | The bilingual `lease-guide.ts` is reached from the Lease menu under `/UserGuide/lease`. It covers the fixed inquiry customer, required rent and where to find newly billable extension dates. |
| Data and performance | No schema action. The period builder sorts existing invoice boundaries and walks them once without another database query. The quotation update performs one scoped inquiry lookup only for a linked record. Production-scale timings and SQL Server transaction acceptance remain pending. |

## Implementation verification

| Check | Result |
|---|---|
| Backend build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -p:OutDir=<temporary directory> --filter <Lease correction selection>` built the affected backend and test targets. Passed 37/37 across LeaseInvoiceGenerationTests, LeaseAgreementTerminationFeeTests, LeaseAgreementEndpointAccessTests, LeaseQuotationReadAccessTests, and the two LeaseWave1AuditTests methods for close and tariff totals. Existing unrelated compile warnings appeared. The first run needed isolated output because a running API process held the default DLLs open. |
| Angular compilation | `ngc -p tsconfig.app.json --noEmit` passed. |
| Angular tests and lint | `ng test --watch=false --browsers=ChromeHeadless --ts-config <temporary scoped config>` passed 27/27 across the two quotation details specs and Lease invoice generation spec. ESLint passed for all ten changed Angular source, template and spec files. The tests use local fixtures and a headless runner. |
| Scoped source review | Reviewed application and documentation diffs in their owning repositories. Recipe fingerprint check passed all eight packets. No app source outside Lease changed. The quotation test fixture was aligned with current EF and approval setup, and its rendered test was given the subtitle translation used in the assertion. |
| Owner acceptance | Run the agreement open/close example with unchanged and edited rent, extend an advance-billed partial month and generate one draft for its remaining dates. Compare against the original invoice and inspect the agreement history. Also check the three rent checkboxes and an editable standalone quotation in the application. SQL Server, live workflow and responsive checks remain pending. |
| Suggested commits | Backend `fix(lease): preserve rent and bill uncovered extension dates`. Angular `fix(lease): protect required rent and linked quotation customer`. Documentation `docs(lease): record entry-to-close corrections`. |
