# Limousine entry-to-close reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Entry-to-close corrections](LIMOUSINE_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md) |
| Discovery | [December 6 review and coverage](LIMOUSINE_FEATURE_REVIEW.md#coverage-by-owning-rule) |

## Source decisions and workflow checks

| Finding | Implemented path and expected result | Pending owner evidence |
|---|---|---|
| Unknown generation result | The editor retains the exact request after a transport failure, 5xx, or a successful status with an unreadable body. The dedicated API holds the tenant invoice lock for generation and stores an operation ID and normalized request hash on every resulting invoice. Replay returns existing IDs and enforces current branch write access. A changed payload or deleted original returns a conflict. A fresh key still allows a new partial invoice under the existing cap. | Allow a real draft transaction to commit, interrupt its HTTP response, retry, and reconcile the posted count, draft reservation and displayed result. Test void and later generation separately. |
| Automatic vehicle replacement | TripBooking Update preserves an already assigned internal vehicle for a notes-only edit in Assigned, Dispatched or Started state. The editor retains the exact timestamps when the displayed schedule has not changed. Resource changes validate availability, type and branch. Assign and Dispatch share the existing trip lock with Create/Edit. | Simultaneous retest of two bookings for one driver and a notes-only edit when a lower-ID vehicle becomes free. |
| Stale edit and attachment snapshot | Detail returns the existing SQL row version. Angular submits it on Update. The service rejects stale versions before child reconciliation, AutoMapper ignores the submitted token, and the root version advances on a child-only save. | Two editors on a live test trip. Save an attachment from the first, attempt a notes-only save from the second, verify conflict, retained inputs and the live attachment. |
| Single reset | Clear candidate selection and applied filters first, including when required inputs become empty and the new search cannot execute. Compare the submitted customer, branch and period to the last applied search. | Reset after selecting a billable trip for one customer. Enter a different customer and verify availability after the next search. |
| Mode change | Use the shared unsaved-changes confirmation. Cancel restores the original mode and selection. Accept clears incompatible candidates and starts the new search when its scope is valid. | Verify keyboard interaction in Arabic and English. |
| Single invoice for one trip | IsBulk on the detail response switches period fields independently of trip-line count. The editor uses the shared two-month range pattern. The view continues to show trip-specific values. | Open and print a one-trip Single with a cross-month period. Check date endpoints, RTL and narrow layout. |

The approved routed editor and financial document shapes remain applicable. The shared confirmation flow, date directive, filter panel, invoice generation writer, lock helper, error interceptor and private child reconciliation remain the owners. The Location list now calls the inherited delete operation. The dedicated invoice adapter folds its private pass-through into the actual implementation. The billing and tax formulas, existing posting/void policies, accounting permissions and settlement owner remain as described in the earlier contract.

The bilingual guide explains the invoice entry in the unified Vouchers list, retry while the editor is open, and the booking edit conflict. The existing reader and sidebar register it at `/UserGuide/limousine`. The backend expense/revenue treatment, legacy tariff pricing and quote conversion require their existing separate business decisions. No new screen route, role or persistent booking status was introduced.

## Experimental database

Target verified on SQL5106, catalog `db_a82a9c_sigmaoperations1`.

- Applied only `20261206173500_AddLimousineInvoiceGenerationIdentity` using its equivalent SQL inside the EF migration lock. The first transaction rolled back on the SQL client setting for filtered indexes. The second used the required SET options. Verified one history entry (10.0.13), two nullable columns, the filtered index, unchanged counts of 10 invoice headers and one trip line, and no retrofit of old operation IDs.
- For subscription 1007, compared the complete business configuration and layout fields of settings rows 4–8. Rows 4–7 matched. No inbound foreign key existed. Under the same tenant lock as the writer, soft-deleted rows 4–6 and verified live settings decreased from eight to five. Row 7 retains the matching configuration and row 8 remains the effective highest-ID record.
- Booking branches, the retired drop-off reference, external driver/supplier values and the five anomalous invoices require source evidence for individual corrections. Current vehicle branches did not establish booking branches. No matching live location name was found for the retired stop. The 33 category-zero tariff rows had no exact Base counterpart by rate and business dimensions. Distinct settings rows are retained pending a decision on their differing values. No trip, invoice, tariff or settlement data was rewritten.

## Verification and handoff

| Check | Evidence |
|---|---|
| Backend build and affected tests | `dotnet test` on SiGma.BranchAccess.Tests using an isolated output directory, filtered to LimousinePricingRegressionTests, LimousineSettingsWorkspaceTests and TripBookingGridLayoutAccessTests. ServerAPI and the three filtered test classes built. Twelve tests passed. The replay test uses a stub for the existing invoice writer and verifies the real generation service's replay decisions. Real SQL lock contention remains pending. |
| Angular app build | `ng build --configuration development` succeeded. `ngc --project tsconfig.app.json --noEmit` also passed after the final editor changes. |
| Angular tests | Karma/ChromeHeadless with the invoice details spec as the scoped TypeScript entry. Four tests passed. The initial default test compilation was blocked by unrelated specs and was narrowed to the affected spec. A pre-change failing test run could not be established. |
| Lint and catalogue | Changed-file Angular ESLint passed across 13 files. Existing literal-key audit reported zero missing EN/AR keys. PrimeNG DatePicker usage validation passed after switching to the supported fluid input. |
| Source and database scope | Reviewed the scoped application and documentation diffs. Existing working-tree edits outside the feature, including other migrations, were preserved. Browser application acceptance, SQL timing and the end-to-end approval/settlement walkthrough remain pending. No full test suite, commit, push, deployment or delegation was used. |

Suggested commits: `fix(limousine): protect booking edits and invoice generation` (backend), `fix(limousine): preserve booking and invoice editor context` (Angular), and `docs(limousine): reconcile entry-to-close corrections` (documentation).
