# U02 · Date range visibility in a constrained workspace

18 December 2026 · [Responsive contract](../../RESPONSIVE_UI_QA_MATRIX.md#range-visibility) · [Execution](../../QA_EXECUTION_TRACKER.md#date-range-layout)

## DR01 · Reproduction

On Angular 6392a804 the full value was present but the final year was clipped. The six-column job grid and the four-column sales grid with inline actions both allowed the date column to shrink to zero. At a 1366 × 768 viewport with a 280 px sidebar, a 23-character December range needed 131 CSS pixels for text alone. The page itself had no horizontal overflow.

| Route | Available text width before | After | Evidence |
| --- | ---: | ---: | --- |
| Job | 101 px | 167 px | [Before](before-Job.png) · [After](after-Job-1366.png) · [Arabic desktop](ar-Job-1366.png) · [Arabic mobile](ar-Job-390.png) |
| SalesAgreement | 111 px | 167 px | [Before](before-SalesAgreement.png) · [After](after-SalesAgreement-1366.png) |

## DR02 · Change and automation

The list grid uses an automatic track minimum for rows with a range picker. The range gets a shared minimum capped by its grid width. Other fields can shrink. Explicit voucher and agreement tracks share the size, the planner can wrap its navigation controls, and report tracks allow for a period checkbox. The change preserves field order, date formatting, existing column spans, controls and query bindings. No API, persisted data, permission or calendar logic changed.

The Angular production plus hosted-development build completed in a separate local output directory. Bundle and component size warnings remain. ESLint passed for the changed templates and new test. The first two Chrome Headless fixture tests measured a collapsed report in the short test frame. After opening the disclosure, both directions passed at host widths of 980, 540 and 680 px with a cross-year period. The test checks the complete value and both input and panel overflow.

## DR03 · Browser results

[680 observations](observations.csv) on 17 ERP routes passed the range-width, input and layout overflow, field containment and adjacent field overlap checks. Each direction had 340 measurements. The narrowest spare text width was 29 CSS pixels. The input held 23 characters on 16 routes and 25 on RentalBooking. The test measured the first visible range on each route. It checked the wider of the rendered value and two cross-month numeric examples, subtracting actual control padding. Only geometry and counts are retained.

- Each route used 1280 × 720, 1280 × 1024, 1366 × 768, 1440 × 900, 1600 × 900 and 1920 × 1080 in both sidebar states (280 and 68 px). The CSV identifies the sidebar by its measured width. An empty entry is the drawer layout.
- Job, SalesAgreement, RentalBooking, PurchaseReturn, Journal, RentalPlanner, VehicleExpenseType and VehicleChargedVsDriven also covered 320, 390, 720, 721, 768, 1024, 1199, 1250, 1251 and 1365 px. Seven additional viewport pairs approximated selected 110% and 125% workspace sizes. These are effective CSS sizes, not a physical monitor or a native zoom test.
- Chromium loaded the local bundle with the trial API in read-only mode after sign-in. A first attempt to change language stayed LTR and counts only as the English run. The other disposable browser context simulated a saved Arabic preference and verified RTL before measuring. No automated result is claimed for changing language in the header. The preliminary English run is excluded from the final count.
- Scope is date-filter layout. Other routes, printing, physical devices, visual theme variants, date parsing, resets and business operations are outside this check. No hosted deployment in this cycle.
