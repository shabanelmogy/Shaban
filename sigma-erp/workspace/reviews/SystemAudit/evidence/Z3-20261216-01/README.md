# Z3-20261216-01 · Test evidence

16–17 December 2026 · [Cycle](../../PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md) · [Per-suite backend totals](backend-suites.csv)

## Scope and reproduction

- Backend uses dotnet test on tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj with --no-restore, one TRX per selection and .NET 10. The main selection uses a logical OR of FullyQualifiedName substring matches. Some matches come from method names in adjacent suites. Group counts by class and run. Do not add overlapping reruns.
- Main selection terms are RentalWave, RentalAgreement, RentalQuotation, RentalMaster, RentalSettlementPhasesTests, Lease, BookingAccess, BookingReceipt, CustomerAlerts, CustomerProfile, FleetAlerts, VehicleAccessTests, VehicleDocument, VehicleTariffPrice, VehicleStatusSnapshot and PartnerCurrency. Add AgreementHandoverBindingTests for all4.
- The negative selection covers typed binding, latest live status and the booking and master agreement creation tests. The delivery selection adds DeliveryMovementAccessContractTests, AgreementDocumentSettingsTests, RentalAgreementEndpointAccessTests and the movement lifecycle service case. Use an isolated output folder if the previous test host is still running. One intermediate build encountered a test-host DLL lock. It was rerun. Build warnings include nullable references and xUnit analyzer recommendations.
- Angular uses ng test with --watch=false --browsers=ChromeHeadless and scoped spec includes under src/app/modules for Rental, Lease, Movements, Fleet, Customers, Suppliers and shared/components/agreement-handover. The temporary test tsconfig extends tsconfig.spec.json, includes declarations and only the selected specs. Run ESLint on the changed TS and HTML files.
- Test records are synthetic. The [separate trial inspection](../../DATA_CORRECTION_REGISTER.md#trial-three) reports aggregate metadata only. No raw logs or private document contents included.

## UI results

| Run | Passed | Failed | Notes |
|---|---|---|---|
| ops6 | 898 | 20 | Intermediate run before remaining component and fixture fixes |
| ops11 | 918 | 0 | Full scoped selection in Chrome Headless |
| ops12 | 918 | 0 | Repeat after renaming the draft output and implementing OnChanges, frontend c8e558ac |
| ESLint | 42 files | 0 | Final exit 0. No warnings. Initial output name error and lifecycle warning resolved |

Angular emitted disabled-control guidance during the run. Component tests do not validate the hosted network, print layout or a physical device.

## Backend results

| Run | Passed | Failed | Notes |
|---|---|---|---|
| baseline | 469 | 78 | 547 cases. Investigated failures in 14 suites, including catalog assumptions, branch and actor setup, query ownership and relational fixtures |
| all4 | 551 | 0 | 19 min 5 s. Includes typed multipart binding. Precedes the employee handoff change and expansion of two creation tests into six variants. No skipped cases |
| sales4 | 13 | 0 | Sale and invoice sale report selection using relational ownership checks |
| negative | 10 | 0 | Two valid creations and four rejection variants, three payload cases and one policy sequence |
| delivery | 35 | 11 | Ten tests expected a single entity across the entire permission catalog. The new file test used inconsistent EF in-memory options |
| delivery2 | 46 | 0 | Backend d66816d3. Select the delivery entity and action within the catalog, retain the permission assertions, use the same signed fixture and EF options |

The delivery rerun covers 27 delivery access checks, two agreement settings cases, three payload cases, six rental endpoint cases, three lease variants and five rental checks. Employee 24 could complete delivery after the file associated with employee 25 was present. The missing file blocked the same operation. Tenant mismatch and trying to treat that file as a new upload failed. A temporary file was used to test existence only. The test does not exercise browser file selection, PDF validation or hosting paths.

Compared the failed baseline names against the all4 TRX. All 78 were present and passed. Recipe consistency and documentation reference checks passed. The reference check excluded application paths and styles.
