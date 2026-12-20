# Responsive and bilingual acceptance

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-15 · partial phase one evidence |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

<a id="hosted-frame-37"></a>
## Hosted menu and report frames · 20 December 2026

[Trial observations](evidence/Z4-20261220-37/hosted-entries.csv) record one rendered path per menu-linked root. Outer document dimensions matched 1366×768 and 390×844 for the sampled states. The workshop list duplicated vehicle identities at both widths. Job and Work Order retained 15 and 8 results respectively after clearing dates and resizing. [Stock and QR evidence](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) includes branch switching within the report and a visible door QR preview. Internal clipping, all child modes, RTL, physical devices, print and scan acceptance remain separate.

<a id="fleet-trip-layout-36"></a>
## Fleet and trip checks · 20 December 2026

[Hosted run](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#fleet-and-trips-36) · English LTR. At 1366×768 with navigation expanded, plate search on the fleet list returned the expected vehicle after clearing the branch filter. At 390×844, expanding the filter panel and switching to fleet number returned the second vehicle. The table had its own horizontal scroll. At both widths the trips grid showed four New airport transfers plus one Finished trip after removing the date filter. The July 16 detail preserved its route and amounts. The list and trip detail document widths matched the viewport. [Back navigation](DEFECT_REGISTER.md#z4-ui04) dropped the cleared date selection in the hosted build. RTL, actual devices, disk output, the native print dialog and a physical printer remain unverified by this run.

Use [T28](END_TO_END_TEST_SCENARIOS.md#t28) with the [UI29 responsive gate](../../../ui/29-verification-expectations.md#responsive-consistency-gate) and [quality gates](../../../master/05-continuous-quality-gates.md). Record the screen, mode, shared owner, local selectors and effective viewport and container breakpoints first.

| ID | Surface | Apply to | Required observation |
| --- | --- | --- | --- |
| <a id="u01"></a>U01 | Register and paging | Payment, Receipt, JV and every list | Trace title, filters, primary action, columns and paginator. Keep the intended scroll owner. Page changes, empty results and retries retain context. |
| <a id="u02"></a>U02 | Filter panel | Each list and report with filters | Compare control order, labels, optional disclosure, checkbox alignment, active count and clear action. Confirm both dates fit inside one range input. Exercise month edges, invalid range, defaults and both serialized endpoints. |
| <a id="u03"></a>U03 | Financial editor | Create, edit and view in all applicable voucher types | Confirm required markers, long party names, currency, totals, precision and read-only fields. Validation must keep the first failing control visible without losing the draft. |
| <a id="u04"></a>U04 | Line editor | JV lines, allocations, invoice items | Check wide columns, stacked cards and intermediate layouts. Verify add, edit, remove, focus return, long account dropdowns, decimal entry, center selection and persistent totals. |
| <a id="u05"></a>U05 | Dialog and overlay | Approval, settlement, cancellation and confirmation | Keyboard-only open, tab order, cancel and focus return. Keep actions and errors visible on short screens and with on-screen keyboard. Preserve unsaved work. |
| <a id="u06"></a>U06 | Reports and output | Account statement, trial balance and income statement | Compare filter context, negative values, totals, RTL headers, print preview and export. Repeat across page boundaries with long translated headers. |
| <a id="u07"></a>U07 | Portal and ERP entry | Login, dashboard, sidebar, pricing preview and plan editor | Confirm navigation, drawer dismissal, loading, denied, empty and retry states. Keep the plan preview readable and primary action reachable without hiding content. |
| <a id="u08"></a>U08 | Accessible interaction | Every applicable template and local override | Check labels, visible focus, error association, text scaling, translated accessible names, contrast in both themes and keyboard access to every action. Confirm layout at 200% zoom. |

For U07 and U08 include [plan creation](PLATFORM_QA_MATRIX.md#port-19), [plan editing](PLATFORM_QA_MATRIX.md#port-20), both Angular admin entries and the active registration journey. Record the [variant context](QA_EXECUTION_TRACKER.md#scope) separately for each layout. Verify that long prices, features and errors remain readable in the plan preview and that Save and Cancel remain reachable.

[U04 and U05 · workshop return editor](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-ui) · [Eight rendered flows](evidence/Z4-20261219-23/ui.txt) with intercepted HTTP in Chrome Headless. Arabic and English at 360×740, 390×844, 768×1024 and 1366×768. The source action, inline quantities, partial-allocation error, retry and saved summary were checked. [Z4-RET04](DEFECT_REGISTER.md#z4-ret04) passed locally. Physical devices, on-screen keyboard, full hosted workflow and print/export remain pending.

[U03 component evidence](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests) · Debit Note create, 400, 760 and 1240 px host widths. Two 400 px failures in the first run, both passed on repeat. [UI-V01](DEFECT_REGISTER.md#wave-one-follow-up) remains open for device confirmation.

[U01 and U03 follow-up](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#route-layout) · Payment and Receipt in both languages at 390 × 844 and 1366 × 768. Debit Note panes had positive heights at all three widths after the render frame. [U06](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#trial-output) · Eight trial balance exports and print preparation matched. Shell and device checks remain open.

[Cycle 10](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · [V79–V83](QA_EXECUTION_TRACKER.md#wave-one-layout) retested U01–03, U05 and U06. [UI-V21 and UI-V22](DEFECT_REGISTER.md#retest-10) passed locally. [262 observations](evidence/Z1-20261215-10/observations.csv) and [controls](evidence/Z1-20261215-10/controls.txt). Physical phones, native keyboards and full breakpoint coverage remain open.

## Size and language runs

| Proposed CSS pixel samples | What to verify |
| --- | --- |
| 320×640, 375×812, 430×932 | Small portrait and longest Arabic labels. Check usable control widths, menu and lower actions. |
| 667×375, 768×1024, 1024×768 | Short landscape, portrait tablet and landscape tablet. Check header height, drawers and grid scroll. |
| 1280×720, 1440×900, 1920×1080 | Desktop workspace, expanded and collapsed sidebar. Keep related controls aligned and avoid unintended page scrolling. |
| Every actual breakpoint b | Record b−1, b and b+1 CSS pixels and a midpoint between adjacent boundaries. Resize continuously across the supported interval and vary container width independently. |

Samples do not define support limits. Include the smallest supported size and any owner-specified widths. Record unsupported samples with the governing reason. Cross each applicable layout with Arabic RTL and English LTR, light and dark themes, each relevant loading, error, validation, empty and populated state. Repeat with long text and keyboard-only navigation.

Use a separate [attempt](QA_EXECUTION_TRACKER.md#attempts) per variant with viewport, container, zoom, language, theme, browser, expected arrangement, actual result and a redacted image reference. A source review cannot supply visual acceptance. Layout loss that prevents completion blocks acceptance for that screen.

<a id="range-visibility"></a>

## U02 · Phase 3.6 · Range visibility with the sidebar open

A full numeric start date, separator and end date must remain readable together without focusing or scrolling the input. Keep the clear action separate. Preserve the two-month picker, typing, search, reset, endpoint serialization, current typography and one date control. Respect existing wide fields. Test actual available grid width with navigation open and collapsed, including intermediate desktop widths, mobile and RTL.

Before the fix at 1366 × 768 in Chromium with the 280 px sidebar open, Workshop Job had 101 px for 131 px of text. Sales Agreement had 111 px for 131 px. Neither page had horizontal overflow. A page-only overflow check misses the clipped year.

[DR01–DR03](evidence/Z36-20261218-01/README.md) · Local retest passed 680 range-layout observations in Arabic and English on 17 routes. Include 1280 × 1024 and 1366 × 768 with the sidebar open and collapsed in future checks. Compare actual text measurements after padding and the clear action with the input width. Check neighbouring fields and panel overflow separately. Repeat on a physical display with browser zoom before external acceptance.
