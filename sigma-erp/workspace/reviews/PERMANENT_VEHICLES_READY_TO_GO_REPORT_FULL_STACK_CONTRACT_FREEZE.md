| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, screenshot-backed report, Angular and .NET |
| Shapes | UI 07 Report and Backend 17 Pattern 5 |
| User request | 2026-11-21: “راجع التقرير وظبط المطلوب” |

# Permanent Vehicles Ready to Go Report — contract freeze

## Discovery and evidence

| Evidence | Coverage and disposition |
| --- | --- |
| S1, attached y.PNG | Explicit dedicated report, Branch, Refresh, Export to Excel, Print and the seven columns below. The Sigma sidebar has a translated placeholder pointing at /Vehicle. A dedicated screen and endpoint are missing. |
| Speed 2026-10-27 analysis guide; 2026-10-28 Reports screen 67, R0535, C1033, routes.json | Branch lookup is scoped to the actor and the user triggers the read. Captured route has a report grant. The controller's month and financial accumulator snippets have no corresponding visible control or column. The server's row query is unavailable. |
| Pinned Odoo 19.0, Pickup and return | Confirms actual return as a distinct event. The reference does not establish a permanent-vehicle population or Ready to Go age. |
| Sigma sources | VehicleStatusQueries, IdleVehicleReportService, RentalAgreementService permanent filter, LeaseAgreementService permanent filter and CollectionMovement own the supported events and classification. |

## Frozen contract

- Branch is an optional positive authorized branch ID. Blank means all visible branches. Options use the current whole-document branch scope and include live active and inactive branches. Reject hidden, deleted, missing or nonpositive IDs. Research selected the current saved vehicle branch as report scope. No default working-branch rule is shown by S1, and Speed's default varies by access mode.
- Reviewer decision under the standing rule: the row represents a vehicle whose latest effective status is explicitly ReadyToGo. Use the latest visible actual collection for that vehicle, with the same recorded branch as the vehicle, and an agreement still explicitly identifying that vehicle. Require a non-void permanent lease or a non-void rental with a live rental master agreement, following Sigma's own permanent filters. Open and closed agreements are both eligible. Collection, agreement and status must be effective by the report snapshot. A collection after the readiness event invalidates the pairing. Available vehicles, older superseded events and relationships that cannot prove the returned vehicle was the permanent assignment are outside the supported population. Speed server-level membership equivalence is unverified.
- Ready date is the latest status timestamp displayed as the server-local calendar date under the same business-time convention as Idle Vehicle. In date/time is the recorded collection's local time. Idle days are elapsed local calendar days since readiness, calculated by the backend. Missing readiness timestamps and missing real collection links cannot establish this report row. Missing optional display labels stay blank. Order by plate number, then vehicle ID. Return a complete set or an explicit limit error above 50,000 SQL candidates. No aggregate, paging input, editor, mutation, AutoMapper projection or persistence change.

| S1 column | Response row property |
| --- | --- |
| Vehicle No | plateNo |
| Make Model | makeAndModel |
| Agreement No | agreementNo |
| Customer Name | customerName |
| In Datetime | inDateTime |
| Ready Date | readyDate |
| Idle Days | idleDays |

Vehicle ID is the grid key. Response: branchName and rows. GET /PermanentVehiclesReadyToGoReports/Options returns the scoped ID/name choices and uses Read. GET Read, Print and Export each take the same branchId filter and call the same query. The report uses the existing permission catalogue, Read prerequisite for Print and Export, and WholeDocument visibility. Tenant and live-row filters apply to every source. Vehicle, matching collection, agreement, branch, and any available customer label are read through their existing scopes. No grant is added to roles by the feature.

The route /Reports/PermanentVehiclesReadyToGoReport uses the existing authenticated Reports tree and current-access route policy. The selector and action controls use the report's authorization, cancellation, error and loading owners. Print/Export reload the complete applied filter via their own authorized action; editing a filter invalidates that snapshot.

## Plan and reference conformance

| Concern | Canonical owner | Source reference and adoption |
| --- | --- | --- |
| Read route, filters and states | UI20/22/26/28 | StatementOfAccount shell and filter semantics; shared createReportReadState for direct Options and operational Read/Print/Export, one global loader, cancellation and both failure channels. No cross-context lookup cache. |
| Grid, print and Excel | UI6/8/20/21 | StatementOfAccount and ReportPage/ReportActions, typed DataTable and ReportPrintSession. The complete array uses local presentation paging, and print and Excel include every row. |
| Access and filtering | BE9/17 | Scoped QueryReport branches and entities, catalogue attribute and prerequisites like IdleVehicleReportsController. Validate branch first. |
| Query scope | BE2/17 | Latest vehicle status uses the existing status timestamp/ID index; filter before bounded projection, no per-row I/O. No new index without a SQL plan. |
| Bilingual guide | Master7 | Register one screen topic in the existing Reports guide. |

Sequence: pin the returned-vehicle and authorization cases in a scoped spec, implement the server contract, wire the canonical Angular report and guide, then compare the scoped diffs and run the affected builds/checks. Detail/write and domain-action phases are inapplicable. Browser, print preview, live SQL translation and timings remain owner acceptance.

## Source reconciliation

- The existing menu now routes to the dedicated report. Its route grant, branch options, Read, Print and Export resolve through the existing permission owners. The output actions require their own grant and the report Read prerequisite. Existing roles receive no implicit grants.
- The read is a direct scoped options request plus a direct report request per trigger. The route uses the normal authenticated page loading host. The shared report state owns busy, errors, retry, cancellation and the applied filter. Its print session and shared grid column formatting also drive the complete print and XLSX outputs.
- The branch filter is applied on the server, tenant scoping remains on every report query, and the server computes the age from the stored readiness timestamp. Options do not read vehicles or agreements. Unfiltered reads use one bounded row query, and explicit branch reads use one additional branch validation query. The collection supersession predicate is the main SQL plan verification target. The status query already has a tenant/vehicle/timestamp/ID index. Wait for actual SQL Server plan evidence before proposing another index.
- Existing service discovery registers the report interface implementation. No migration, schema, mapping profile or transaction is needed. The bilingual Reports guide at /UserGuide/reports registers the permanent-vehicles-ready-to-go-report-topic.ts content.
- Search of the current Sigma vehicle-status producers found readers of the explicit ReadyToGo enum and no source-confirmed standard operation that writes that status. The report exposes persisted ReadyToGo evidence when it exists. The owner needs to verify an existing eligible record and decide the source workflow separately if a new readiness transition is needed. An Available status is a separate domain value and supplies no readiness date to this report.
- Owner acceptance: open the report from the menu with Read, use Refresh on an eligible branch and on all visible branches, compare the seven displayed values with a known returned vehicle, then compare full Excel and print output. Check one user with restricted branches and confirm that an empty search and missing output grants are handled. SQL Server translation, query timings, and bilingual browser/print checks remain pending.

## Verification and handoff

| Check | Evidence |
| --- | --- |
| Scoped source diffs | Angular new report, vocabulary and guide, plus route, menu, access, source inclusion and menu spec. .NET report service, interface, controller, three response/filter records, permissions and service spec. Documentation contract and index were reviewed separately. Whitespace checks used the repositories' Windows line endings. |
| Scope consistency | Verified the seven ordered table/export keys against the eight response properties, including vehicle identity. The UI has bilingual vocabulary for every used report key. Options and Read use the Read grant, Print and Export use their respective grants and depend on Read. |
| Backend build | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj -c Release --artifacts-path ../.codex-build/permanent-ready-dotnet -m:1 --no-restore -p:UseSharedCompilation=false -v minimal` succeeded with zero warnings and errors on the incremental build. |
| Angular application build | `npm run ng -- build --configuration=development --source-map=false --output-path=../.codex-build/permanent-vehicles-ready-web` succeeded with two Angular build workers. |
| Angular report and guide compilation | `node --max-old-space-size=1536 node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p ../.codex-build/permanent-ready-angular.app.json` succeeded with template checks and no emit. |
| Report provider spec | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --filter FullyQualifiedName~PermanentVehiclesReadyToGoReportTests --artifacts-path ../.codex-build/permanent-ready-dotnet -m:1 --no-restore -p:UseSharedCompilation=false -v minimal` passed 1 of 1. The test uses EF InMemory and an independently populated restricted actor fixture. |
| Navigation specs | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/permanent-ready-angular.spec.json --include=src/app/layout/components/sidebar/sidebar-menu/menu-catalog-access.spec.ts` passed 5 of 5. The combined run including `route-access-policy.spec.ts` passed 126 of 128. The two failures concern existing lease quotation and master agreement route expectations outside this report. |
| Changed Angular files | `npx eslint` on the 12 changed TypeScript and HTML files passed. The final pagination template and guide notes were checked again. [PrimeNG Select](https://primeng.dev/select) usage validation passed. |
| Packet consistency | `Generate-SigmaRecipes.ps1 -Check` passed all eight packets. |

Discovery, domain/read contract, grid, integration and reconciliation covered the requested work. Editor and domain action phases do not apply. No separate shared extraction was necessary because the existing report read state, shell, actions, table, Excel and print owners cover this workflow. The single report was reviewed directly without delegation. No migration, application launch, live database command, commit or deployment was executed.

Suggested commits by repository

- Angular — `feat(reports): add permanent vehicles ready to go report`
- Backend — `feat(reports): add scoped permanent vehicle readiness read`
- Documentation — `docs(reviews): record permanent vehicle readiness contract`
