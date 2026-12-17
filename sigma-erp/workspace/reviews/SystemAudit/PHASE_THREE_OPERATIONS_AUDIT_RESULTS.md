# Phase three · Fleet, partner and contract operations

16 December 2026 · Z3-20261216-01 · Open. Baselines eb91a95a, 7104abf3 and 637a7ac. The first two phases retain their separate approval records.

## Execution contract

| Scope | Decision and evidence target |
| --- | --- |
| T11 · D04 | Owner confirmed a warning on a quote, a stop on new bookings, handover and extension for a blacklisted customer. Allow return and settlement. Preserve the confirmed price across a tariff change. Compare new pricing and historical terms separately. |
| T12 · D05 | Required active documents gate handover only. Permit a draft. Document printing changes deferred. Check rental and lease separately, including tenant, missing files and order. |
| T22, T41 · R05 | Exercise booking, lifecycle, settlement, quotation and billing boundaries. Record partial results and unresolved variants separately. |
| Settings | Trace all 51 entries from the screen tracker to settings and distinguish proposed links, source evidence, executed checks and missing decisions. |
| Test harness | Fleet service operations require the shared nullable Result.entity. Rental master fixture permissions must accept the actor's string array. Preserve the tested access decisions. |

Use [rental](../RENTAL_CURRENT_STATE.md), [lease](../LEASE_CURRENT_STATE.md), [quote](../LEASE_QUOTATION_CURRENT_STATE.md), the existing lifecycle and pricing owners, UI22 and UI26. Isolate new scenarios, retain posted history, compare stored settings with UI and server reads and record demo exceptions separately. No deployment authorized.

<a id="policy"></a>
## Applied rules and settings · 17 December

- **D04 · Customer status.** Use the highest visible live BlackList ID for the customer in the current subscription. Fall back to PartnerBillingInfo.IsBlacklisted only when no decision exists. CustomerService.SelectAsync sends the flag to the two quotation editors. A warning allows the quote. BookingService checks creation and confirmation, including the common CreateNewBookingAlwaysAsConfirmed setting. Agreement services recheck at creation and on relevant changes, including extension. DeliveryMovementService checks again. No new stop was added to return or settlement.
- **Price.** In RentalAgreementService a single selected rent line from the linked booking supplies the rate and unit when no approved master rate applies. Check type and unit compatibility. Multiple selected rents and incomplete hourly terms fail. A legacy non-hourly booking without a selected rent retains the tariff fallback. Recalculate quantities for the contract dates. New bookings still use current pricing. The isolated case converted three days at 85 to rent of 255 against an available tariff of 100 per day. Verify discount, extra selections and customer-specific cards separately before sign-off.
- **D05 · Draft.** The existing create service activates an agreement. Save the form in the running Angular application, keyed by agreement type and source within the current access context. One snapshot per key. A new save for that key replaces the earlier one. No contract number, vehicle reservation, document upload or posting. Reloading or changing the identity or access context discards it. Restore re-reads pricing or booking sources and requires fresh files. Recheck manually selected extras before submission. No new persisted status or migration. No retroactive edits to existing agreements. Printing changes deferred.
- **D05 · Handover.** Query active required AgreementDocument entries for the current subscription, excluding closed and explicitly inactive rows. Sort by display order with missing order last, then name and ID. On both agreement controllers GET handover-documents supplies the checklist. If empty, use normal JSON creation. Otherwise POST handover submits one typed payload and a document-{id} file per requirement. The binding step precedes conditional permission checks. Creation requires the appropriate branch and create grants. Upload checks include view, upload document and rental document access. Private file validation accepts PDF, JPEG and PNG up to 5 MiB each. Client-provided paths are ignored. On failed creation the controller attempts cleanup of unclaimed uploads.
- **Vehicle.** Existing validation runs again on submission. Rental checks active vehicle and branch compatibility and overlapping open rental and lease intervals for a supplied vehicle. Lease checks vehicle status and master capacity. Rental delivery movements recheck required files even on an existing contract. The dispatcher may differ from the employee who uploaded a file already linked to that agreement. A new upload still requires the original uploader. A missing file must be resolved before a new delivery, without backfilling historical rows.
- **Additional fixes.** Vehicle navigation now uses the booking list plate filter, customer alerts avoid duplicate option loads, supplier view stays disabled, driver rows and lease deposits retain dirty state, and the quote routes validate positive IDs.

[51 settings entries](PHASE_THREE_SCREEN_SETTINGS.md) · [Decisions](BUSINESS_RULES_DECISION_REGISTER.md#d04) · [Trial data](DATA_CORRECTION_REGISTER.md#trial-three) · [Findings](DEFECT_REGISTER.md#wave-three-01)

<a id="checks"></a>
## Execution and remaining work

The main .NET selection passed 551/551 after the initial 78 failures in 547 cases. The later targeted selection on d66816d3 passed 46/46 including the employee handoff fix. These runs overlap. The larger selection was not repeated after the final change. Angular passed 918/918 on c8e558ac. ESLint passed for 42 files. See the [attempts and per-suite evidence](evidence/Z3-20261216-01/README.md) for the filters, warnings and fixture changes.

| Case | Local evidence | Outstanding acceptance |
|---|---|---|
| T11 | Booking conversion and stored rate, blacklist precedence and customer lookup path | Change the tariff and block decision mid-session. Compare new, confirmed and extended contracts, then return and settle |
| T12 | Required document policy, session isolation, multipart form and typed request binding | Authenticated upload through both real controllers, storage readback, interrupted write cleanup, order changes and a separate physical print check |
| T22 | Selected rental, booking, movement and settlement tests | Concurrent handover of the same vehicle and the full invoice, credit and collection chain with a ledger comparison |
| T41 | Selected quote, negotiated lease, quota and schedule tests | Accepted quote edited after acceptance through billing, close and comparison of postings |
| Screen and access | Angular component tests in headless Chrome | Desktop and mobile visual and keyboard checks against the paired deployment. Run individual K variants before changing their status |

[Execution tracker](QA_EXECUTION_TRACKER.md#wave-three-01) · [Regression evidence](evidence/Z3-20261216-01/README.md) · [Backend PR](https://github.com/hhelwany/SiGma/pull/21) · [Frontend PR](https://github.com/hhelwany/SiGmaAngularFrontEnd/pull/44)

Release both applications together after review. Deploying just the API would leave the old create form unable to provide required files. Deploying just Angular would leave the checklist unavailable. Roll back the pair together if verification fails. Retain the existing private documents and database history. No release, merge, financial approval or real-device acceptance is recorded in this cycle.

<a id="cycle-02"></a>
## Second cycle · 17 December 2026 · Open

[O06–O14](QA_EXECUTION_TRACKER.md#wave-three-02) · [Steps and observed results](evidence/Z3-20261217-02/README.md) · [Five balanced entries](evidence/Z3-20261217-02/postings.csv) · [Historical review](DATA_CORRECTION_REGISTER.md#trial-three-02)

The local rental journey covered linked handover, delivery, invoice approval, receipt allocation, blocked extension, early return and a resolved 85 credit. Duplicate submissions produced no second rental, invoice, return movement or settlement. Lease handover, two-period billing and close succeeded. The source-change check was a separate service test. Chrome rendered both sample contracts on one A4 page at both tested widths.

| Case | Next verification |
| --- | --- |
| T11 | Check quote warning and blocked new booking in the browser, then a successful authorized extension and its effect on price. |
| T12 | Change document order between requests, interrupt storage and verify cleanup and authenticated file content. Keep attachment printing deferred. |
| T22 | Repeat with successful extension and a closed-period adjustment. Compare posted balances in the rendered ledger. |
| T41 | Exercise accepted quotation through the UI and follow that same agreement through billing and posting. Resolve the billing presentation question below. |

**Financial review.** A direct lease from 15 December to 15 February showed two months. The tariff counted three calendar months touched at 2500 each, then billing allocated 3750 to each of two periods. The print showed 5% contractual tax while the exempt customer invoices carried none. No tariff, tax rule or historical balance was changed. Confirm both bases before acceptance.

The earlier phases retain their separate external approvals. Hosted paired execution, physical phone and printer, Arabic print review and independent accounting sign-off remain open. No merge or deployment occurred.

<a id="cycle-03"></a>
## Third cycle · 17 December 2026 · Scope and decisions

| Concern | Reference and owner | Contract for the correction |
| --- | --- | --- |
| Monthly rent | Master4, BE5/8, LeaseInvoiceSourceService.BuildPeriods, LeaseAgreementService and existing entry-to-close freeze | For date-to-date billing use the original start day to anchor each contracted monthly unit. Use the tariff effective at its start. Keep day mileage separate. Retain the existing calendar tariff fallback for other settings. Keep partial last units at entry and actual early return proration at billing. Preserve original scheduled amounts on close. |
| Tax | BE3/8, LeaseInvoiceSourceService, TaxPolicyService, LeaseAgreement details | Use the same tenant customer classification for preview and writes. Exempt and zero-rated customers pay zero. Standard customers retain settings validation. No historical repricing or tax migration. |
| Preview | UI13/14, BE6, TariffController.GetBookingChargesAsync and the typed lease editor | Use existing lookup and branch scope. Pass selected customer and driver as optional query parameters. Derive branch from the vehicle. A saved read-only form retains its values. |
| Dates and data | LeaseAgreementService.ValidateHeader, BuildPeriods, T41 and historical gate | Require a strictly positive agreement interval on write. Review overdue pairs read-only. Never infer a return from a missing movement. |

### Outcome

[O15–O20](QA_EXECUTION_TRACKER.md#wave-three-03) · [Sample, evidence and limits](evidence/Z3-20261217-03/README.md) · [Historical pairs](DATA_CORRECTION_REGISTER.md#trial-three-03)

The new exempt lease agreed at 5000 in preview, stored contract, print and two invoices. The old contract stayed unchanged. Date-to-date proration now uses the end of the nominal period anchored to the original start. Both extension writers restore the original day after a short February when the current end is the expected monthly anniversary. An individually adjusted end retains its existing offset. The two extension contexts expose the customer zero-tax flag. The ordinary rental extension succeeded after removal of the synthetic block.

Still open are the browser warning and blocked new booking variants, interrupted upload recovery, closed-period credit and ledger UI checks, a single quote-to-posting UI journey, physical and Arabic print verification, external finance acceptance and hosted paired retesting. Review other tariff policies separately. No retrospective adjustment was applied to saved documents.

<a id="cycle-04"></a>
## Fourth cycle · Lease documents and operations · 17 December 2026

| Scope | Governing contract and reference | Expected check |
| --- | --- | --- |
| T12 private documents | Lease agreement access freeze, Master4, BE3/6/8, MediaController.ReadRentalAgreementDocument and the rental documents dialog | Existing LeaseAgreement.View and GetDocuments authorize a linked private file. Only an accessible live agreement, tenant, active document type and saved link qualify. No URL for a public or unclaimed file. Preserve upload and attachment printing rules. |
| T12 interrupted write | FileStore.UploadCoreAsync and AgreementHandover | Cancel after partial bytes, retain unrelated and claimed files, and remove unclaimed uploads. No cleanup through a canceled client token. |
| Dialog lifetime | UI14/26, shared FileLinkComponent and LeaseAgreementDialogSession | End a private read on grant loss or document change. Avoid showing a previous file after replacement. |
| Operations | T11, T22 and T41 | Reconcile the remaining available local scenarios and document any external dependencies. |

### Results and acceptance

[O21–O26](QA_EXECUTION_TRACKER.md#wave-three-04) · [Checks and retests](evidence/Z3-20261217-04/README.md) · [Document fixes](DEFECT_REGISTER.md#wave-three-04) · [Fixture restoration](DATA_CORRECTION_REGISTER.md#trial-three-04)

- T12 passed private content comparison and mobile preview. Rental and lease both rejected a bad second file without additional saved files. The store removed a partially written file on cancellation. Verify a real disconnect after a successful replacement separately.
- T11 showed a block warning in the quote form and rejected a validly taxed new booking. Retain the outstanding discount, extra selection and customer rate variants.
- T22 matched the customer ledger and rejected a settlement credit in a closed month. The latter used SQLite. The separate browser and service runs are recorded independently.
- T41 kept 2300 monthly on lease 6 after the accepted source was edited to 3200. Approval posted 4600 in two balanced journals. The browser ledger matched. Closing prevented further periods. The source began as an approved local fixture.

**Open.** Complete the UI path from initial quotation and approvals, repeat against a paired hosted build, review historical exceptions, verify physical devices and Arabic printing, and obtain independent financial acceptance. Attachment printing remains deferred. No merge or deployment.

<a id="cycle-05"></a>
## Fifth cycle · Quotation and pricing · 17 December 2026

| Concern | Contract, reference and shared owner | Verification target |
| --- | --- | --- |
| T41 source and approvals | LeaseQuotation access freeze, entry-to-close contract, Master4, existing inquiry, quotation, master and DocumentApprovalCycle | Use the actual editor, lookup, transition and approval controls. Keep separate financial actors. |
| Exhausted quotation | LeaseMasterAgreementOpeningSource.RemainingUnits, LeaseAgreementService.AddAsync, UI13/22/26 and LeaseAgreementDetailsComponent.loadOpeningSource | Reuse the source error and retry state before collecting files or enabling Save. Preserve the authoritative transactional check. |
| Invoice register | BE7/9, InvoiceProfiler, InvoiceService.GetVisibleListAsync and invoice list DataTable | Project stored rate, plate and period for the core invoices, without extra calls or changes to source permissions, paging or accounting. |
| T11 cost cases | D04, BE3/8, UI14/19, BookingService prefill, RentalAgreementService, RentalWave2AuditTests | Compare confirmed and new terms, manual and customer discounts, selected extras and tariff cards. Retain existing money precision and tax policy. |

### Results and scope of acceptance

[O27–O34](QA_EXECUTION_TRACKER.md#wave-three-05) · [Evidence and retests](evidence/Z3-20261217-05/README.md) · [Corrections](DEFECT_REGISTER.md#wave-three-05)

- T41 completed the local inquiry-to-quotation UI route, both quotation approvals, master creation and approval, required attachments, handover, generation, separate invoice approval, ledger comparison and early return. A March search found no further eligible periods. Annual estimated charges remained 26106.00, with 4351.00 posted and open. The customer approval was a trial workflow action.
- T11 passed scoped customer card, fallback, discount and timed extra cases. The changed quantity no longer inherits the old booking duration. The combined extra tests use automated fixtures.
- The three corrections followed the table above. No permission contract, approval rule, schema, posted journal or historical document was changed. The [isolated fixture record](DATA_CORRECTION_REGISTER.md#trial-three-05) covers test setup and cleanup.

Keep phase three open for the paired hosted run, physical device and printer checks, Arabic print review, independent financial acceptance and [historical exceptions](DATA_CORRECTION_REGISTER.md#trial-three-03). The prior post-commit interruption check still needs a live forced disconnect. No merge or deployment.

<a id="cycle-06"></a>
## Sixth cycle · 17 December 2026

[O35–O39](QA_EXECUTION_TRACKER.md#wave-three-06) · [Evidence](evidence/Z3-20261217-06/README.md) · [O-18 to O-20](DEFECT_REGISTER.md#wave-three-06)

| Scope | Verified result |
| --- | --- |
| Angular test configuration | All five spec files now compile under the existing project settings. The standard test type check, lint of those files and the 529 selected ChromeHeadless cases passed. The temporary configuration used in cycle 05 is no longer needed. |
| T12 · D05 | A loopback disconnect during document replacement left only the linked bytes. A separate SQL Server LocalDB run observed client cancellation after commit and the subsequent cleanup commit. The source contract remained closed and both original links were preserved. |
| T41 · invoice sources | None of the 24 historical cases has exactly one selected rent line. Local fixtures with zero, seven and 66 selected rents each triggered a warning on search and rejection on direct selection. Both valid contracts remained available. The two .NET runs passed 468 distinct cases after removing overlap. |
| T11, T41 · trial history | Reviewed 24 overdue leases, two conflicting block flags and a demo candidate. See the [record-level hold list](DATA_CORRECTION_REGISTER.md#trial-three-06). Do not infer missing dates from receipts or remove selected charges without source documents. |

No production code, permissions, schema, financial posting or hosted row changed. Keep phase three open for the paired hosted build, physical phone and printer, Arabic print review, outstanding historical evidence and independent financial acceptance. Previous approval gates remain open. Attachment printing changes remain deferred. No merge or deployment.

<a id="cycle-07"></a>
## Seventh cycle · 17 December 2026 · Demonstration data and regression scope

The owner authorized synthetic terms for all 24 leases and preservation of financial records. The work is limited to the trial data, regression fixtures and documentation.

| Scope | Contract and reference | Intended check |
| --- | --- | --- |
| T41 · monthly billing | Master1, Master4, BE8, BE18, LeaseInvoiceSourceService.ReadAsync and LeaseInvoiceGenerationTests | Closed lease, calendar boundary, archived charges, discount and VAT. Use existing rounding per period and compare with the header. |
| T41 · selection | UI5, UI22, UI26, LeaseGenerationComponent.bindQueries and selectionChanged, existing HTTP test harness | Retry after skipped agreements, retain a valid period once, enforce branch restrictions, clear stale selection and notice. |
| T22, T41 · data | Master7, data register, LeaseAgreementService.DetailAsync, list and billing history | Keep identities and receipt chain. Verify trial rows and read isolation with the same list projection used for basic export. No contract, authorization or screen changes. |

### Cycle 07 results

[O40–O44](QA_EXECUTION_TRACKER.md#wave-three-07) · [Verification](evidence/Z3-20261217-07/README.md) · [Demo steps](DATA_CORRECTION_REGISTER.md#trial-three-07)

The 24 synthetic trial leases reconciled to 45990.00 including 2190.00 VAT. The hosted account returned all 24 rows with branch and date filters and 35 due periods worth 41055.00. Local source checks against the hosted data matched all 38 periods through 3 February 2027. No invoice generation or financial changes. The 58 backend and 136 Angular tests passed.

Phase three remains open. Track the [period rounding example and subscription verification retries](DEFECT_REGISTER.md#wave-three-07), paired deployment, physical and Arabic print checks, and independent accounting review. No earlier approval was closed.

<a id="cycle-08"></a>
## Eighth cycle · 17 December 2026 · Subscription availability and lease VAT

| Scope | Owner and reference | Intended check |
| --- | --- | --- |
| O-22 · sign-in | IdentityAuthenticationService, SubscriptionAccessClient, Angular login and refresh | Bound retries to the internal read. Keep denial, cancellation and tenant checks. Distinguish temporary unavailability from rejected credentials. |
| O-21 · T41 | BE8, BE18, LeaseInvoiceSourceService, LeaseInvoiceGenerationService, InvoiceBase | Reconcile split base periods to the agreement at currency precision through preview, generation and subsequent reads. Preserve posted amounts and separate supplemental charges. |
| Regression | Master7, UI5, UI22, UI26, prior trial evidence | Recheck branches, lease operations, billing, sign-in and the unchanged demonstration set. No deployment or data correction. |

### Cycle 08 results

[O45–O49](QA_EXECUTION_TRACKER.md#wave-three-08) · [Execution evidence](evidence/Z3-20261217-08/README.md) · [Defect follow-up](DEFECT_REGISTER.md#wave-three-08) · [Settings](PHASE_THREE_SCREEN_SETTINGS.md)

The final scoped runs passed 378/378 checks across 37 platform cases, 151 operations cases and 190 Angular tests. The development build, scoped lint and documentation checks passed.

Security retries only a transient subscription read. Local login recovered on a matching reply, while a different tenant and a second failure left the session unissued. Angular distinguishes temporary unavailability and leaves retry under the user's control. Hosted root cause and effectiveness remain open until a paired cold-start check.

The two-period lease now totals 918.75 with the original discount of 25. The legacy case kept the first invoice tax of 39.38 and assigned 4.37 to the last period. The new schedule allocated 39.37 and 4.38. All 24 hosted trial contracts matched their own complete schedules through the local service. No trial data was changed.

Phase three remains open for the paired deployment check, independent accounting review including the VAT allocation, physical phone and printer and Arabic print review. Earlier approval records remain open. No merge or deployment.

<a id="cycle-09"></a>
## Ninth cycle · 18 December 2026 · Hosted trial

[O50–O54](QA_EXECUTION_TRACKER.md#wave-three-09) · [Deployment and timings](evidence/Z3-20261218-09/README.md) · [Defect follow-up](DEFECT_REGISTER.md#wave-three-09)

Merged all three pull requests and deployed the paired build to all five trial sites. Verified the two published main bundles. The first post-deployment login and lease list returned 200, with slow first responses. The later login and list each completed within one second. The two details and candidate totals matched the preceding local run. Chromium showed three current-month rows and all 24 demo rows with the full date range at both viewport sizes.

The hosted release check is complete for these cases. Keep phase three open for independent accounting review, a physical phone and printer, and Arabic print review. Keep earlier approvals open. Monitor sign-in and initial list latency across additional idle cycles. No invoice posting, change to trial contract data or migration was included.
