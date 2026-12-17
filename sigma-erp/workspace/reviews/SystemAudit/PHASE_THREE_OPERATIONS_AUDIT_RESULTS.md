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
