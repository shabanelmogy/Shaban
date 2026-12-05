# Unified invoice navigation reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Direct creation, a unified saved-invoice list and its row actions |

The [unified navigation contract](INVOICE_UNIFIED_NAVIGATION_CONTRACT_FREEZE.md) supersedes the specialized-list navigation rule in the earlier invoice route contract. `/Invoice` uses the existing route-based financial list, shared FilterPanel, DataTable and ActionButton. The same list columns and DTO projection now serve the available invoice sources. The source type remains both a list filter and the dispatch key for each document's details and actions.

| Entry | Source outcome |
|---|---|
| Create | Invoice Type opens the owning Rental, Lease, Limousine, Excess KMs, Equipment, Transportation, Advance Tax and Miscellaneous workflows directly. Equipment opens delivery selection and then the existing billing form. Workshop creation remains on its job. |
| View | `/Invoice` is the shared list. Old type-list URLs redirect to it. Rolling state remains in URL parameters when opening rows. Tax Advance, Transportation and Equipment return to the shared list. Documents open their owning detail editor. |
| Row actions | Permission and invoice state determine the available actions. Advance Tax allocation, equipment Financial Status, and the permitted document edit, delete, print, journal and status actions originate at the shared grid. Draft Transportation edit/delete and the Excess KMs detail authorization are reconciled with their existing owner rules. |
| Authorization and projection | GET `/Invoice` accepts at least one existing source view grant. The current access snapshot applies plan permissions, and the service applies source permissions before count and pagination. Branch-scoped queries and exact action grants remain in effect. Shared actions additionally verify the saved invoice subtype and applicable source view grant. |
| User guide | The bilingual invoice and limousine guides describe direct creation and navigating the unified list via its type filter and row actions. |

Source coverage includes the route aliases, direct-create menu order, the six-grant list policy, per-source action dispatch and return state. Scoped Git whitespace checks, Roslyn parsing of seven C# files and TypeScript/Angular template parsing passed. ESLint passed for 24 central frontend files and seven equipment files using `node node_modules/eslint/bin/eslint.js` with the scoped file paths. Existing scoped spec expectations were updated. Pending runtime checks include opening each permitted create route, a reader scoped to one type, filter restoration, and the available actions on saved records. No automated tests, builds, browser verification, data changes or migrations ran. SQL timing was not measured. Bulk report and export workflows were outside the row-action scope.

Two bounded workstreams handled server authorization and the Equipment source picker. Root reconciled shared list behavior, routing, actions and the final integration. Suggested commits: `fix(invoice): apply source access to the unified invoice list`, `feat(invoice): open creation from the unified invoice list` and `docs(invoice): reconcile unified invoice navigation`.
