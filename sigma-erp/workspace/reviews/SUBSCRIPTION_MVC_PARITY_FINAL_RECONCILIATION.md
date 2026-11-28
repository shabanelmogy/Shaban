# CustomerMVC functional migration reconciliation

Implementation scope follows [the parity contract](SUBSCRIPTION_MVC_PARITY_CONTRACT_FREEZE.md). The existing Angular portal remains the owner of platform sessions, the company and registration directories, ERP account creation, subscription operations and the operator guide. SubscriptionAPI remains the data and workflow owner.

| CustomerMVC surface | Angular replacement | Evidence and scope |
| --- | --- | --- |
| Landing, catalogue, comparison and quote submission | Public landing and plan cards | Existing behavior retained. The trial intake form and dedicated public POST are now reachable from the landing page. A public request uses the legacy trial or setup behavior. It does not provision an ERP identity. |
| Admin login and workspace | Platform session, sidebar and Operations overview | Existing roles govern read/write actions. The overview now links to failed payments and historical usage. |
| Company list, registration, result, guide and provisioning | Company directory, company profile, registration queue/details/recovery, provisioning steps and guide | Company profile adds legal fields and contact corrections. Identity email, subdomain, subscription status and ERP record ownership remain in their existing workflows. Provisioning displays recorded states, timing and retries. |
| Products, editions, modules, features, plans and plan features | Catalogue lists, draft editors and plan contents | Explicit draft removal preserves parent ownership and dependency rules. Published product retirement uses Archive. |
| Add-ons, coupons and company domains | Inventory screens | Typed view/create/edit/remove for recorded definitions. These do not calculate discounts, invoice add-ons or change DNS. |
| Subscriptions | Subscription operations | Existing lifecycle and experimental renewal behavior retained. The previous MVC register was read-only. |
| Invoices, payments and refunds | Finance tabs and invoice links | Payment and refund registers, numeric status filters, failed-payment shortcut and exact recorded amounts. The invoice data does not provide a currency. No money movement occurs in these registers. |
| Recorded usage, snapshots and violations | Historical usage workspaces | Historical reads and maintenance of approved snapshot/violation fields. Company details keeps the independent live measurement. |
| Quote request administration | Quotes list/details and intake editor | Supports entry on behalf of the customer and New-only editing/removal. Existing quote review, history and conversion remain available. |
| Audit | Platform audit | Existing protected audit workspace retained. |
| Generic tenant removal | Pending owner decision | The prior generic deletion method can hide a tenant that owns other records. The potential standalone-only removal policy requires an explicit disposition before cutover. |

The two operational prerequisites for retiring CustomerMVC are the disposition of generic tenant removal and end-to-end acceptance in the hosted test environment. The legacy-style trial route reserves the requested address immediately. Direct ERP registration rejects an already reserved address. Converting the same public request into linked ERP access is a distinct, still unapproved workflow. No database mutation or deployment was performed here.

The bilingual operator guide at `/admin/guide` covers profile changes, recorded inventory, historical usage maintenance, quote intake, draft removal and financial registers. Review of the generated UI and deployment behavior is pending owner acceptance.

## Verification

| Check | Result |
| --- | --- |
| Angular production build `npm run build` | Passed. Initial bundle 501.60 kB against a 500 kB warning threshold. Overview SCSS 6.85 kB against a 4 kB warning threshold. |
| Angular targeted `npm test -- --watch=false` with scopes for Inventory, Finance, UsageHistory, Catalogue, Quotes, company profile, the public landing and subscription client, and the Operations overview | 36 passed across 10 files |
| Filtered `dotnet test` on `tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj` covering portal authorization, company profile and trial, inventory, reports, catalogue, and quote workflows | 43 passed; SubscriptionAPI and test dependencies compiled |
| `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` | 22 passed |
| ESLint on changed portal TypeScript and HTML | 68 files, clean |
| Sigma packet check | Eight packets passed |

The regression for draft removal exposed immediate EF relationship processing before the existing soft-delete audit conversion. The context now defers cascade processing until SaveChanges. The targeted tests verify parent scoping and draft removal after a dependent draft is soft-deleted in the same context. A separate HTTP integration case checks API validation metadata before an invalid trial or profile edit can reach persistence.

Inventory, report and catalogue/quote slices had distinct file owners. The root integrated the company and public work, allowlist, navigation, guide, fixes and combined checks. No full suites, browser verification, commits, pushes, deployments or live database checks were performed.

Suggested commit messages when requested: `feat(subscription): expose CustomerMVC parity workflows through the portal API` for SigmaBackend and `docs(subscription): reconcile CustomerMVC parity and cutover` for the documentation repository. The customer portal workspace has no Git metadata.
