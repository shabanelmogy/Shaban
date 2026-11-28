# Catalogue Modules and Plan Feature Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contracts | SUBSCRIPTION_CATALOGUE_MODULES_CONTRACT_FREEZE.md and SUBSCRIPTION_CATALOGUE_PLAN_FEATURES_CONTRACT_FREEZE.md |

| Concern | Verified source outcome |
|---|---|
| Operator workflow | Catalogue operators create modules, define features and configure inclusion, integer limits or exclusion on unassigned draft plans. Published entries remain readable. The operator can select a module and use paged feature choices. |
| Grid contract | Feature definitions display Name, Code, Type and Status. The row adds Id and CanEdit for navigation and action state. Plan assignments display Feature, Code, Inclusion and Limit. Assignment rows add Id and FeatureId for actions and use IsIncluded, LimitValue and IsUnlimited for display. |
| Authorization and ownership | Both portal controllers require the existing catalogue policy. The browser proxy exposes only the exact reads and write verbs. Writers check draft state and the product hierarchy in the catalogue serializable transaction. Legacy API adapters delegate to the same writers. MVC displays assignments and directs operators to the Angular editor. |
| Scope guards | Codes are unique within the existing parent indexes. Metered features require their metric. Referenced features and assigned plans cannot be edited. The plan-feature pair write replays without a second association and rejects a feature from another product. A zero cap remains distinct from a blank cap. |
| Customer-facing result | A published plan card shows up to six unique included feature names from active, same-product definitions, excluding internal permission definitions. Existing public plan fields remain available to registration and MVC callers. |
| Mapping and persistence | Explicit draft mapping replaces generic entity writes for modules, features and associations. Read maps remain and the public plan viewer owns its curated preview. No financial calculation, schema migration, operational grant or quota mutation. |
| Presentation | The bilingual guide at /admin/guide covers module definitions and inclusion. Existing catalogue modal, pager, list and feedback owners are reused. The feature picker is uncached and cancels obsolete reads when users switch its module or page. |

Speed's product/module guide, dated administration settings reference and pinned Fleet notes informed the catalogue structure. Odoo's recurring-plan documentation describes customer-facing offerings. Sigma's existing relationships, feature enums, role policy and approved draft workflow establish the implemented contract. No screenshot evidence was supplied.

Module and feature details use a single scoped projection. Feature and assignment lists perform an ownership check, count and bounded projection. The existing unique pair and parent-code indexes support lookup and reservation. Writes validate references and state before one save per operation. Public plan reads split existing plan-child collections to avoid multiplying features by add-ons. No live query timing was captured.

| Verification | Result |
|---|---|
| Backend build and scoped tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj filtered to CatalogueFeatureTests, CatalogueStructureTests, CatalogueDraftTests, PortalInputValidationTests, LegacyFinancialRoutesTests and QuoteWorkflowTests. 16 passed. Relational fixtures used in-memory SQLite. |
| MVC | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj. Passed with zero warnings and errors. |
| Portal build and lint | npm run build and npm run lint. Passed. |
| Portal transport | npm test -- --watch=false with catalogue, public subscription and registration service specs. 14 passed. |
| Ingress | node --test proxy.conf.spec.cjs. 10 passed. |
| Source and packets | Reviewed scoped source and whitespace checks. All eight recipe packets are current. The sibling Angular workspace has no Git root, so its source was checked directly. |

To accept the workflow in an approved environment, create a product draft, add a module and metered feature, assign it to a zero-fee public draft plan, publish the product and compare the card with the saved assignment. Verify that editing becomes unavailable after publication. Browser, live SQL Server, production and deployment acceptance remain pending. No commits, pushes, full test suite or subagents were used.

Suggested backend commit message `Add guarded catalogue module and plan feature configuration`.

Suggested documentation commit message `Record module and plan feature release evidence`.

Suggested portal message if placed under version control `Show and configure features in subscription plans`.

The platform objective still requires real billing and settlement, other catalogue commercial rules, enforceable entitlements and end-to-end release verification.
