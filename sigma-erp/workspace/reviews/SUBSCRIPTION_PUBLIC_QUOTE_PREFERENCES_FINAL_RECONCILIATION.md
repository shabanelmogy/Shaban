# Public Quote Preferences Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PUBLIC_QUOTE_PREFERENCES_CONTRACT_FREEZE.md |

| Concern | Verified source outcome |
|---|---|
| Landing cards | PublicPlanCard presents actual published plan frequency, support and limits. Users, vehicles, branches and drivers display finite values or explicit unlimited capacity. Optional features retain the curated display. The card uses the existing theme tokens and document direction. |
| Customer quote | The card link applies the plan's two preferences to the existing form and points to the form anchor. The customer can edit both choices. Contact and count fields are retained. Standalone requests start with Monthly and Standard. Sending and confirmed quote states keep the current request and receipt intact. |
| Data and validation | Angular posts BillingPeriod and SupportLevel as numeric enum values. SubscriptionAPI and MVC validate the established DTO. A valid custom interval remains eligible as a quote preference. The existing mapper, entity and single-save path preserve the selected values. No plan-binding, pricing, currency, migration or authorization change. |
| Sales handoff and guide | Protected quote details already project the two fields. The use case is documented in the bilingual portal guide. Public headings, form labels and option text explain the input in Arabic and English. |
| Request budget | Card-to-form handoff is local. It adds no lookup, cache or API call. Submission uses the existing one POST and existing receipt contract. Separate PublicPlanCard CSS keeps the landing stylesheet within its existing limit. |

The legacy CustomerMVC quote form is the concrete compatibility reference. Speed's analysis guide and R0372 separate the quote workflow, and the pinned Odoo quotation guide describes the distinction from an invoice. Sigma's existing quote DTO owns the fields and validation. The approved public landing shape and BE8 validation apply. Phases 0, 1, 3, 5 and 6 apply. No grid, editor mutation, new domain action or screenshot was supplied.

| Check | Result |
|---|---|
| Backend and scoped tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs filtered to PortalInputValidationTests, QuoteRequestServiceTests, QuoteWorkflowTests and CatalogueFeatureTests. Built the affected projects and passed 10 tests. TestServer reached the anonymous submit action, verified rejection and checked the accepted preference in the saved sales projection using isolated in-memory data. |
| MVC | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc succeeded with zero warnings and errors. |
| Angular build and lint | npm run build succeeded without warnings after the plan card extraction. ESLint passed on changed Angular sources. |
| Angular tests | npm test -- --watch=false scoped to landing quote, quote form, public subscription, root component and registration service passed 13 tests. Covered prefill, edit, default preferences, explicit unlimited display and preservation of the receipt. |
| Ingress and source | node --test --test-name-pattern for public plans passed. All eight recipe packets passed drift check. Reviewed the scoped backend and documentation changes and checked portal source directly because the sibling application has no Git root. |

Browser acceptance should check plan widths, Arabic and English, keyboard access, the form anchor and the receipt at narrow and wide viewport sizes. Live service and deployment acceptance remain pending. No subagents, full suites, database migration, commit or push was used.

Suggested backend commit message: `Validate billing and support preferences in quote intake`.

Suggested portal message if placed under version control: `Carry plan preferences into customer quote requests`.

Suggested documentation commit message: `Record public quote preference contract and verification`.
