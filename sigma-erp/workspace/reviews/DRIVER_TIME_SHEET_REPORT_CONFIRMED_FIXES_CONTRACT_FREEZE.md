# Driver Time Sheet Report — Confirmed Fixes

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Request | 2026-11-21: review and adjust the report shown in `i.PNG` |
| Scope | Tier M, `/HRM/Reports/DriverTimeSheet`, UI shape 07 and backend pattern 5 |

## Evidence and scope

E1 is the supplied English desktop report screenshot. Its date range and rows are sample output. Speed evidence is the 2026-10-27 guide sections 13 and 16, followed by the 2026-10-28 Reports screen 69, route R0537 and controller C0994. The pinned Odoo 19.0 rental index has no equivalent contract driver timesheet report. The original report freeze in `Archive/Completed/2026-10-23/DRIVER_TIME_SHEET_REPORT_FEATURE_REVIEW.md` and the later `Authorization/REPORTS_PAYROLL_181_190_ACCESS_CONTRACT_FREEZE.md` govern existing Sigma behavior.

| E1 evidence | Classification | Current Sigma contract |
|---|---|---|
| Report title | Explicit, matched | Shared FeatureTitle on the read-only report panel |
| Date Range | Explicit, matched | Required inclusive WorkDay range via `dateFrom`/`dateTo`, default current month |
| Agreement No and Driver | Explicit, matched | Optional `agreementId` and `driverId`, positive identifiers from report options |
| Driver Type | Explicit control, matched | Optional `driverType`, Independent `0` or Company-linked `1` by current `Driver.CompanyId`. Speed's Staff/External values conflict with the established Sigma classification. E1 does not show the choices. |
| Date, Agreement No, Customer, Driver, Holiday, Working Hours, Driver OT Hours | Explicit, matched | `workDay`, `agreementNo`, `customerName`, `driverName`, `isHoliday`, `workingHours`, `driverOvertimeHours`, in order, plus `id` for the typed grid |
| Print, Export to Excel and Refresh | Explicit, matched | Print and Excel use the complete successful result. Refresh submits the typed form. Existing Reset and summary Excel come from the earlier freeze. |
| Sample dates, names, hours and holiday flags | Explicit sample data only | Read stored rows. Do not seed sample rows, synthesize missing days or infer holiday/overtime formulas. |

## Scoped change and conformance

| Concern | Owner and actual source | Frozen decision |
|---|---|---|
| Lookup lifetime | UI2, UI22/01, UI26 and UI28. `DriverTimeSheetReportComponent` observes `AccessViewPolicyService.revision()` and cancels reads using `revisionChanged$()` and `denied$()`. The effect clears options and readiness but carries `lookupError` into the new revision, so the error guard suppresses a fresh request indefinitely. | Invalidate the lookup error with the options on revision/access invalidation. Start one fresh scoped options read when still allowed. A failure in the current revision stays visible until explicit Retry. Read finalization restores controls only while the component still owns access. |
| Report feedback | UI20/02 and UI22/04. Customer Statement places lookup feedback in its report panel, below the form, with shared `ReferenceLookupStatusComponent`. The shell owns page lookup progress via `setPageLookupLoading`; DataTable and PrimaryActionButton suppress local progress when the shell is active. | Keep the same progress owners. Put lookup feedback within the report panel and exclude it from printing. Use compact shared feedback for report errors. |
| Dataset and calculation | BE17, BE18, UI6/04, UI21. `GetReportAsync` does not page the dataset. Serializable detail and SQL `GroupBy` use the same filter; the backend returns saved decimal hours and summary counts and totals. | Keep both complete arrays, local presentation paging, shared `ReportPrintSession` and grid-derived detail Excel. Keep backend summary counts and totals and existing quantity precision. No schema, query, calculation or mapper change. |
| Route and access | UI26, BE9. `HRM_REPORTS_ROUTES`, route-access policy, `ReviewedPermissionOperations`, and `BranchOperationRules` bind the view and its GET operations. `QueryReport` supplies existing data scope. | Preserve both grants, endpoint addresses, and route. Agreement/driver option reads remain direct and scoped per access revision. |
| Form and applied outputs | UI17, UI20, UI28. The shared range picker and validator feed `toFilterParams`. Filter changes invalidate prior rows, summary, page and print session; both failure channels use inline owners. | Preserve the typed controls, snapshots, validation, reset, pagination and outputs. Update the bilingual HRM guide entry for option recovery. |

Phases 0, 1, 2, 5 and 6 apply to this report. It has no editor or domain actions for phases 3 and 4. The service performs two report reads and two option reads over scoped sources, with no per-row requests. The change schedules a fresh option fetch on access invalidation or explicit Retry. SQL latency and index effectiveness are outside the verified scope.

## Source reconciliation

| Concern | Final evidence |
|---|---|
| Access changes | `DriverTimeSheetReportComponent` clears the previous option error with its option data when the access revision changes. The existing active-scope check then permits a single options bootstrap. Both read finalizers check current access before re-enabling filters. |
| Feedback and loading | The template mounts shared lookup feedback below the real filter form, with Retry and the existing shell loading lease. Compact shared report feedback and lookup errors are excluded from print. |
| User guide | `HRM_REPORT_TOPICS` documents Retry and automatic reload in English and Arabic. The existing HRM menu guide entry opens `/UserGuide/hrm`, and the topic links to `/HRM/Reports/DriverTimeSheet`. |
| Unchanged contracts | Source checks confirm the four filters, seven ordered grid fields, and six template handlers. The existing report service, DTOs, permission keys, precision, output scope and persistence were reviewed in source. No shared extraction meets the scope because the existing owners cover feedback, loading, table and printing. |

## Verification evidence

- Recipe drift check passed for all eight packets. Scoped diff and whitespace checks cover the Angular changes and this review. The backend report diff is empty.
- `node --max-old-space-size=3072 ./node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js --project <temporary config>` passed with `noEmit`, using only the report component and template and the HRM report topics as application entry points.
- `npm run ng -- build sigma --configuration development --output-path=<temporary directory> --progress=false` produced no result after ten minutes and was stopped. The full Angular bundle remains unverified.
- The standard `ng test sigma --watch=false --browsers=ChromeHeadless --include=src/app/modules/HRM/Reports/components/driver-time-sheet-report.component.spec.ts` stopped at compilation errors in unrelated specs, including Balance Sheet and depreciation. With the same command and `--ts-config=<temporary config>` limiting the TypeScript inputs to this spec and the existing test bootstrap, the regression reproduced one failed assertion set before the fix and the final run passed both cases. The final test uses zoneless TestBed with the registered Zone.js polyfill, which reports a test-environment warning.
- `node ./node_modules/eslint/bin/eslint.js` passed for the report component, template, spec, and HRM report topics, four files.

Owner acceptance remains pending for the live route, branch-scoped results, keyboard and RTL presentation, complete printing and Excel output against real data. No database command, interactive browser verification, commit, push, or deployment was performed. The scoped Angular unit tests use the headless test launcher.
