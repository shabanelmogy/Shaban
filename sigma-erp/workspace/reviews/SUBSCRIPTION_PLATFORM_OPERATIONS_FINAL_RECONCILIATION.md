# Sigma Platform Operations Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Portal company directory and product drafts, platform roles and sign-in, legacy finance and audit boundaries |

## Contract reconciliation

| Area | Source result | Pending evidence |
|---|---|---|
| Public portal | The independent Angular package contains bilingual public pages, original fleet imagery, published plans and a quote request workflow. CustomerMVC runs as a separate application and presents only published plans with an empty state. | Browser review in Arabic and English, responsive and keyboard acceptance, HTTPS ingress. |
| Onboarding | The protected company directory searches bounded pages by company name and subdomain, filters by tenant status and opens a read-only detail. It displays the registered administrator and opens the existing registration tracker when a saved reference exists. The list projection contains only Id, Company, Subdomain and Status. | Exercise the full registration and recovery sequence against approved Security and ERP services. |
| Operator roles | Security resolves Administrator, OnboardingOperator, SalesOperator, CatalogueManager and SubscriptionManager assignments from exact Identity IDs. SubscriptionAPI enforces the effective permissions on each portal action. Angular selects routes, menus, actions and guide sections using the session snapshot. Conversion and reconciliation require both quote and onboarding access. | Configured account acceptance through the deployed ingress, including revoked grant, restricted account and a tenant account. |
| Sign-in | Security validates enabled authenticator codes before issuing a portal session. CustomerMVC uses a protected administrator cookie backed by the Security session and checks the explicit administrator grant at validation. The old shared administrator credentials were removed. Existing platform operators must sign in again after rollout. | Confirm Security key storage, current administrator grant, authenticator enrollment and correct HTTPS Security URL for MVC. |
| Legacy resources | Generic subscription administration routes are service-authenticated. The financial and audit controller interfaces expose protected reads. The preliminary billing, fake payment and generic finance write paths are removed. Existing MVC uses its server-side service credential for the retained routes. The dashboard presents operational counts and recorded usage. | Approved issuer, currency and tax policy, pricing snapshot, settlement authority and refund and ledger contracts. |
| Catalogue | The portal creates and edits typed product drafts. The same backend draft writer serves legacy MVC, reserves duplicate codes and rejects a write after publication. Publish and archive retain their domain commands. The portal provides catalogue reads for editions, modules and plans. | Typed edition, feature and plan editing beyond product metadata, including agreed as-of pricing and entitlement rules. |
| Request validation | The ASP.NET Core validation metadata lives on positional record parameters for login, quote review, lifecycle commands and product drafts. JSON number serialization attributes remain on their properties. | HTTP acceptance through the running applications. |

## Patterns and persistence

- The company directory follows the Workshop Job list shape and reuses the sibling portal's title, pager, filter layout and bilingual guide. Detail returns a direct projection. The existing unique TenantOnboarding.TenantId supports the optional registration reference lookup. List work is one count and one bounded projection. The shared EF soft-delete filter applies to both reads. SQL Server query measurements remain pending.
- The product modal follows the portal's existing dialog and field layout. One editor is used by list and detail. Server-side validation is authoritative. Product state uses an optimistic check, and the existing unique index remains the final code uniqueness constraint. The new draft writer assigns editable properties directly. Unused write maps were removed. Financial and audit mappings retain their existing read contracts.
- The finance read contract follows the distinction between existing invoice records and new reconciliation in the pinned Odoo evidence. Speed's separate customer-care invoice viewer informed the read shape. The source work made no financial calculations or target database mutations.
- No migration is required for these changes. Existing tables, columns and indexes support the selected reads and writes. No schema operation, external registration, live job, deployment, commit or push was performed.
- The bilingual in-app guide is under /admin/guide and covers company lookup, onboarding and recovery, product drafts and publication, quotes, subscription actions and role-specific sections.

## Verification

| Check | Command and outcome |
|---|---|
| Backend scoped build and specifications | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --filter for CatalogueDraftTests, CompanyDirectoryTests, PortalInputValidationTests, PlatformPortalSessionTests, PortalAuthorizationTests, LegacyFinancialRoutesTests, LegacySubscriptionServiceAccessTests, PortalTenantRegistrationControllerTests, SubscriptionLifecycleTests, QuoteWorkflowTests, QuoteRequestServiceTests and IdentityTokenValidationTests. 46 passed. Local isolated fixtures only. |
| MVC build | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc --no-restore -v quiet. Passed with zero warnings and errors. |
| Angular build and lint | npm run build and npm run lint. Both passed. |
| Angular focused specifications | npm test -- --watch=false with tenant-directory, platform-session, registration, quote and subscription-operations service specs. 17 passed. |
| Proxy specifications | node --test proxy.conf.spec.cjs. 6 passed. |
| Source and recipe verification | Scoped producer and consumer sources, route and filter descriptors, repository diffs and recipe drift reviewed. The sibling Angular workspace has no Git root, so its source inventory and edited files were reviewed directly. |

No subagents were used. Shared decisions spanned the Security, SubscriptionAPI and portal boundaries and were integrated in sequence.

Suggested backend commit message `Secure platform access and add company and catalogue operations`.

Suggested documentation commit message `Record Sigma platform role and operations contracts`.

Suggested portal message if the project is placed under version control `Add company directory and role-scoped product drafts`.

## Release boundary

Production readiness requires verified billing policy and settlement integration, authoritative usage and entitlement sources, the remaining typed catalogue workflows, and an approved end-to-end acceptance run. The legacy financial reports are protected reference reads. Their settlement-derived KPIs and placeholder usage calculations are outside the verified release slice. The Angular package and MVC both compile. Environment variables, live operations and visual acceptance remain pending.
