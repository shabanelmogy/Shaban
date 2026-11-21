| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

# Revenue by tariff card feature review

2026-11-20 · Tier L. [Plan](REVENUE_BY_TARIFF_CARD_MAINTENANCE_EVOLUTION_PLAN.md) and [frozen contract](REVENUE_BY_TARIFF_CARD_REPORT_CONTRACT_FREEZE.md) contain the manifest, screenshot classification, affected sources, filter/column mapping, and source-backed calculation and authorization decisions. Packet drift check accepted all eight packet IDs. Applied phases 0, 1, 2, 5 and 6. Editor and state-transition phases 3 and 4 do not apply.

## Source reconciliation

| Concern | Producer and consumer evidence |
|---|---|
| Navigation | The existing Sales & Revenue sidebar entry now targets the dedicated lazy Angular report. The path is registered in RouteAccessPolicy and its first-allowed-route fallback. The tariff card definitions route retains its original permission. |
| Options and applied filters | The Options endpoint returns tenant card names and readable branches. The feature loads these directly through the shared report context. A typed reactive form includes the date range, branch and card. The date directive and date helpers serialize inclusive date-only values. The shared report state disables the form while busy, invalidates results on filter or context change and cancels stale requests. |
| Report rows and totals | The service filters eligible rentals before reading saved billing windows and daily accrual. Calendar days are clipped, invoice periods are combined per agreement, and amounts use the base currency and exact-decimal serialization. The complete response supplies the seven columns and backend footer. Search, Print and Export use the same criteria contract. Readers cannot receive partial aggregates from hidden invoice sources. |
| Screen and outputs | Shared ReportPage, FeatureTitle, ReportActions, DatePicker directive, DataTable footer, ReportPrintSession and workbook exporter own the presentation. No page or API pagination is used. Print and workbook include criteria and the complete totals. Action state checks account access, busy state and a successful search. The request owner uses one page loader, suppresses duplicated transport feedback and surfaces both result and transport failures. |
| Access and persistence | The authenticated controller publishes Read, Print and Export through the existing catalogue. Whole-document reads use the authorized branch scope. Output operations require Read in addition to their operation grant. The service registers via the existing scoped assembly scan. No AutoMapper, EF model, migration, accounting write or role grant. |
| User guide | `/UserGuide/reports` links the bilingual `revenue-by-tariff-card-topic.ts` to the authorized report route. It covers range, current billing-profile attribution, scope, rental/billed days, LOR/RPD, unavailable revenue, printing and Excel. |
| Query size and performance | One bounded agreement projection, one bounded invoice-period projection and a restricted-scope count-only probe, plus the existing daily-revenue batch. No per-agreement query. Source limits return an error, never truncated totals. `TariffCardConfig` indexes subscription and card name. `RentalInvoiceItemConfig` indexes subscription, agreement, recipient and period. Lead columns support the batch lookup. Date selectivity and any new agreement overlap index need a SQL Server plan and timing. |

The current customer card is a Sigma-supported attribution choice. The source contains no historical rental-card field and the reference capture does not reveal its server-side selection. Historical attribution and exact Speed totals therefore remain unverified. A report against the same rentals can regroup earlier periods if a customer's current card changes.

## Verification

| Check | Evidence |
|---|---|
| Angular build | `npm run ng -- build --configuration development --output-path ../.codex-build/revenue-by-tariff-card-ui` exited 0 in the working tree. A standalone source snapshot also built after an earlier combined attempt encountered another report's incomplete guide topic. |
| Backend build | `SiGma.ServerAPI.csproj` and `SiGma.BranchAccess.Tests.csproj` compiled as part of the filtered test build. Existing warnings are outside the report. Artifacts use a separate directory because the running API holds its ordinary output open. |
| Backend specs | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --artifacts-path ../.codex-build/revenue-by-tariff-card --filter FullyQualifiedName~RevenueByTariffCardReportTests --verbosity minimal -m:1` exited 0 in the working tree, with 8 passed, 0 failed and 0 skipped. The snapshot also passed all 8. EF InMemory cannot materialize the invoice branch ownership SQL projection. The original fixture correctly triggered refusal of an incomplete invoice read. The revised fixtures test invoice calculations with an administrator and rental branch scope with a separate restricted actor. |
| Changed-file lint | `node ./node_modules/eslint/bin/eslint.js <11 changed TypeScript and HTML files>` exited 0. No report-specific Angular unit spec was added. |
| Source review | Reviewed changes in the frontend, backend and documentation repositories. Scoped Git whitespace checks passed with the Windows CRLF policy. Existing shared read, loading, presentation and permission owners were reused. No shared components or reference modules changed for this report. |
| PrimeNG metadata | Select and the vendor DatePicker bindings validated. The local DatePicker directive is covered by the Angular compilation. [DatePicker](https://primeng.dev/datepicker), [Select](https://primeng.dev/select). |

Root performed the work and cross-layer review. Integration and test diagnosis shared the same evolving registries and did not benefit from another workstream. No full suite, browser/application execution, database change, migration, commit, push, or deployment was performed.

Suggested commit subjects

- Angular — `feat(reports): add revenue by tariff card screen`
- .NET — `feat(reports): aggregate rental revenue by tariff card`
- Documentation — `docs(reports): record tariff card revenue contract`

## Owner acceptance

Open Reports → Sales & Revenue → Revenue by Tariff Card with a user holding only the appropriate grants. Run a known period across two permitted branches and two cards. Change the filters to check that stale totals and output actions clear. Compare the seven columns and total in the screen, print and Excel. Include an agreement with overlapping billed periods and a rental without a card. Confirm Arabic RTL, narrow layout, light/dark themes and independent output grants. Check SQL Server query translation and timing on representative test data.

## Table text direction follow-up

2026-11-20 · Tier S. The owner reported incorrect text direction in the report grid and requested a canonical prevention rule. The report uses UI07 and the shared DataTable in both screen and print modes. The frozen column and output contract continues to apply.

| Concern | Owner and reference | Confirmed source gap and target |
|---|---|---|
| Alignment and page direction | UI25 and UI6. Trial Balance and Customer Statement use the same logical-end numeric cell classes as this report. | Column alignment follows the current page direction. Keep the column and heading flow inherited. |
| Direction of values | UI6 shared DataTable body and footer. The percentage branch already gives its numeric label an explicit direction. | Default cells and totals interpolate naked text, so the cell direction also governs names, signs and punctuation. Isolate default text by its first strong character and give built-in numbers, money and percentages an LTR value run. Preserve formatting, sort/filter inputs and Excel values. |

The shared DataTable template now uses inline `bdi` for default body and
footer values and percentage labels. `cellValueDirection` selects the direction
from the typed renderer and leaves custom formatted callbacks on automatic
direction. The report uses this rendering path in both screen and print modes.
UI6 topic `06/01` owns the rule. The grid, screen catalogue and UI25 point to
it, and the change is recorded in the documentation changelog.

- The Angular development build passed using
  `npm run ng -- build --configuration development --output-path ../.codex-build/revenue-by-tariff-card-rtl`.
- The scoped Karma run used `--watch=false --browsers=ChromeHeadless`,
  `--ts-config=../.codex-build/tariff-table-direction-specs.json` and
  `--include=src/app/modules/shared/components/data-table/data-table-footer.spec.ts`.
  Both new cases reproduced the missing isolation, then all four footer and
  direction cases passed. The scoped TypeScript configuration avoids
  unrelated spec compilation errors in the default configuration.
- The two-spec DataTable run had six passes and two local paging failures.
  The same two paging cases reproduced `NG0100` with the pre-change table
  template and component in an isolated snapshot. They cover appending
  rows and a consumer-controlled offset.
- `node ./node_modules/eslint/bin/eslint.js` passed for the three changed
  DataTable source and spec files. Scoped whitespace checks passed.
- Regenerated the documentation packets. The resulting changes in phases
  02, 03 and 04 are UI6 and UI25 provenance updates. The packet drift check
  passed for all eight packets, and the book reference check passed.
- Owner visual verification remains pending. In the Arabic report, compare
  a Latin card label ending in a percentage sign and the signed amount
  placement in the grid and print preview.

Suggested commit subjects

- Angular — `fix(ui): isolate table values in RTL`
- Documentation — `docs(ui): document grid value direction`

## Column heading alignment follow-up

2026-11-20 · Tier S. The owner's `111.PNG` shows the English LTR report.
The numeric headers appear inset from the body and total values. The sort
and filter controls occupy the inline-end edge of the heading group.

| Concern | Owning source and reference | Target |
|---|---|---|
| Visual alignment of numeric headings | UI6 and UI25, DataTable heading group, Trial Balance and the report's shared logical-end column classes | Place the heading label at the column's logical end and keep its controls toward the centre. Compare actual rendered label and value edges in LTR and RTL. |

The shared `DataTableComponent` stylesheet reverses the inline heading
group for an end-aligned header. The label reaches the same logical edge
as the cells, with the sort and filter controls toward the interior.
UI6 topic `06/01` records the general convention for `headerClass` and
`cellClass`. Future consumers inherit the rule when they use both classes
on the same column.

- The four new geometry cases reproduced a 51.5 px offset in screen mode
  and a 14.5 px offset in the prepared print rows. The shared fix brought
  the title, body value and total within 1 px in LTR and RTL.
- The scoped command
  `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/tariff-table-direction-specs.json --include=src/app/modules/shared/components/data-table/data-table-footer.spec.ts`
  passed all eight cases. The print fixture runs in the unscrolled report
  mode and checks the bounds of the rendered label and values.
- `node ./node_modules/eslint/bin/eslint.js src/app/modules/shared/components/data-table/data-table-footer.spec.ts`
  passed for the changed spec. Scoped diff and whitespace checks passed.
- Angular development build passed with one worker and parallel TypeScript
  compilation disabled after esbuild stopped during the first attempt.
  The successful target was
  `npm run ng -- build --configuration development --source-map=false --output-path ../.codex-build/report-grid-heading-alignment-verified`.
- The generated read-grid packet reflects the new UI6 fingerprint. The
  eight-packet drift check and the book reference check passed.
- The signed-in report and browser print preview remain pending owner
  verification.

Suggested commit subjects

- Angular — `fix(ui): align table headings with end-aligned values`
- Documentation — `docs(ui): define shared table heading alignment`
