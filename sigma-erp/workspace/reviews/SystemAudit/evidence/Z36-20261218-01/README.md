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
- Scope is date-filter layout. Other routes, printing, physical devices, visual theme variants, date parsing, resets and business operations are outside this check. DR03 used a local build.

## DR04 · Hosted verification

[Angular 17f0ad91](https://github.com/hhelwany/SiGmaAngularFrontEnd/commit/17f0ad911da33785a2b4b0abf1174ba9c41b89ae) and unchanged Backend 8bd00aaf were published with the standard trial script on 18 December 2026 between 18:23:50 and 18:30:42 Cairo time. All five sites completed with zero Web Deploy warnings. Build advisories NU1902, NU1903 and existing bundle size warnings remain. No schema or data migration. The ERP and portal roots returned 200 and both main bundles matched local SHA-256 hashes. The ERP main and CSS also matched DR03.

[174 hosted measurements](hosted.csv) passed across Job, SalesAgreement and Reports/VehicleExpenseType. Two fresh Chromium sessions loaded the hosted HTML, scripts and CSS, checked against the package before use. Each used one HTTPS trial login, followed by read-only ERP checks. Arabic used a saved preference simulated in the temporary browser context. The same 29 viewport and sidebar combinations per route passed in each direction. All samples showed both dates without input clipping, field overlap or layout overflow. At 1366 × 768 with navigation expanded, [Job in Arabic](hosted-ar-Job-1366.png) and [SalesAgreement in English](hosted-en-SalesAgreement-1366.png) had 167 px for 131 px of text. The report had 172 px for 120 px. Physical display and native zoom checks remain open.

The first access GET after rollout took 19.312 s and the dashboard appeared 28.650 s after submit. In the following session these fell to 318 ms and 6.164 s. Both logins returned 200 and no 503 occurred. Retain the existing startup monitoring item. The test includes request interception, no enforced idle gap and no server timing trace.
