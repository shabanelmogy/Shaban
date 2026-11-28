# Catalogue Edition and Plan Draft Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_CATALOGUE_STRUCTURE_CONTRACT_FREEZE.md |

## Reconciliation

| Concern | Source outcome |
|---|---|
| Operator workflow | The product detail page provides a bilingual editor for edition and plan creation, details and edits. Published entries and plans assigned to a subscription open in view mode. Publication remains a separate product action. |
| Column contract | The existing plan columns are Name, Code, Edition, Billing Period and Visibility. The row carries Id and CanEdit for navigation and action state and IsPublic/IsActive for Visibility. The write payload includes only editable fields, and the parent product is in the route. |
| Authorization and routes | The same catalogue policy protects each new endpoint. The ingress allowlist accepts the respective GET, POST and PUT paths. The legacy MVC edition and plan services call the same writer through the previously protected service routes. |
| Consistency and ownership | The writer validates draft state, active references, scoped code uniqueness and ownership inside a relational serializable transaction. It rejects reparenting and changes to assigned plans. Product publication checks its public active edition under the same transaction policy. Legacy deletion checks dependent records before saving. |
| Financial fields | Portal rates and storage travel as decimal text. The backend validates the existing scale and storage width, and preserves values at the existing extreme magnitude. Public listing for newly authored or edited plans requires no charges. Paid rates stay private. No financial document or amount is calculated. |
| Legacy trial | The sample regression proved the MVC request writer previously accepted a private plan ID. The writer now applies the shared discovery predicate and supported terms. A request without a selected plan stays Pending. A valid trial records the plan's exact duration. |
| UI conformance | The existing title, table, pager, modal visual language and response wrappers remain the presentation owners. The editor has one scrolling body, one visible request status, and bilingual feedback. Its dialog is used for both catalogue child types and for read-only review. Arabic decimal normalization is shared with quotes. |
| Mapping and schema | The new write DTOs map explicitly in the aggregate writer. Removed the superseded edition and plan write mappings and retained all discovery and legacy read mappings. Existing tables, indexes and precision suffice. No migration or live database write. |

Reference discovery included the Speed guide and dated subscription-billing controller, the pinned Odoo pricing note and Odoo's recurring-plan documentation. The Sigma model and accepted publication contract govern the implementation. No screenshots were supplied for this slice.

## Verification

| Check | Outcome |
|---|---|
| .NET scoped build and specifications | dotnet test with CatalogueStructureTests, CatalogueDraftTests, QuoteWorkflowTests, PortalInputValidationTests, SubscriptionLifecycleTests, CompanyDirectoryTests, PortalAuthorizationTests and LegacyFinancialRoutesTests. 29 passed. SQLite cases cover clean-start publication, private rates, ownership, duplicate codes, assigned plans and the legacy trial regression. |
| CustomerMVC build | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj. Passed with zero warnings and errors. |
| Angular build and lint | npm run build and npm run lint. Both passed. |
| Angular specifications | Catalogue, quote, published plans and registration services. 17 passed. |
| Proxy specifications | node --test proxy.conf.spec.cjs. 7 passed. |
| Source and packet drift | Reviewed affected file contents, repository diffs and all eight recipe fingerprints. The standalone Angular directory has no Git root, so its files were reviewed directly. |

Edition and plan configuration reads are uncached and use one scoped projection each. The paged plan list keeps one count and one bounded projection with an indexed subscription existence check. Draft writes use bound ownership/dependency queries and one save, with existing unique indexes for code reservation. Live SQL Server timings and browser acceptance remain pending.

The operator guide at /admin/guide covers creating an edition and plan, public and private rates, and publication. Browser acceptance should exercise a clean draft product, the free public plan, the private paid draft, published details view, and the legacy request's Pending case. No deployed app, production database, full suite, commit or push was used. No subagents were used.

Suggested backend commit message `Add guarded catalogue edition and plan configuration`.

Suggested documentation commit message `Record edition and plan authoring contracts`.

Suggested portal message if the directory is placed under version control `Add bilingual edition and plan editors`.

The platform goal still includes modules and plan entitlements, charge activation and settlement with verified policy and provider, authoritative usage data, and end-to-end release acceptance.
