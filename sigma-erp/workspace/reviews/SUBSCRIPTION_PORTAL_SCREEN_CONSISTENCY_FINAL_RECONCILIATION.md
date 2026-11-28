# Subscription Portal Screen Consistency

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |

The review covered the Angular customer site and platform workspaces. The existing operator workspace, finance, audit, catalogue, quote, dashboard, and public portal contracts govern the changes. The review used route, template, service, and test evidence.

| Surface | Decision and evidence |
| --- | --- |
| Public landing, sign-in, quote form, and missing page | Add the existing platform sign-in route to the landing footer. Use the shared loading motion for plan retrieval and form submission, the existing retry action for plan retrieval, and the shared icon for returning from a missing page. |
| Platform overview and launcher | Link status counts to their filtered lists using the existing guarded routes. The new-quote metric now opens the New status. The launcher and sidebar already expose permission-aware destinations and the sidebar has icon-based search. |
| Companies and registration | Use shared icons for directory actions and show shared loading motion on the create, resume, and registration details screens. The existing compact company header, list state, and on-demand usage panel remain the reference for these screens. |
| Catalogue, quotes, and subscriptions | Use the common filter bar, pagination, feedback, and stable URL state. Preserve search, page, and supported status filters from list through record detail. The quote conversion route carries the same state back to the quote. |
| Catalogue and subscription details | Recreate the detail instance for a different record ID, following the registration form route pattern. Destruction cancels reads tied to the former record. Retrying paged product plans or subscription history uses the last requested page. |
| Invoices and audit | Applying or clearing unchanged criteria starts a fresh read, including during an earlier request. Invoice reads receive the portal's 15-second timeout. Both retain 80-character searches, the exact stored invoice amount representation, and positive 32-bit audit IDs with Arabic numeral normalization. |
| In-app guide | The existing bilingual guide under `/admin/guide` explains list state restoration for catalogue and quotes. |

The application diff contains 46 Angular files. It reuses the established filter styles, collection loader, pagination, title, icons, and loading motion. API payloads, route permissions, table fields, and domain calculations follow the existing contracts. The implementation has no backend or database migration.

## Verification

| Check | Result |
| --- | --- |
| Production portal build | Passed with `npm run build -- --output-path=../.codex-build/portal-screen-review`. Existing overview SCSS warning at 6.85 kB against the 4 kB warning budget. |
| Scoped component and route tests | 54 passed across 11 specs through `npm test -- --watch=false` with explicit includes. Coverage includes the overview, platform entry, public plans and quote form, registration queue, company list and details, invoices, quote navigation and history, record switching, and pagination. |
| Changed-file ESLint | Passed with `eslint --max-warnings=0` on 44 TypeScript and HTML files. |
| Source and documentation | Application file comparison and whitespace checks passed. The eight-packet drift check passed. |

Owner acceptance covers the responsive and bilingual appearance, the hosted development session, and the registration-to-ERP journey. This review used isolated HTTP fixtures. The hosted application and database are outside the executed checks. Parallel workstreams were initialized, and the final implementation and reconciliation were completed in the main workstream.

Suggested portal commit message: `fix(portal): align worklist filters and preserve record navigation`.

Suggested documentation commit message: `docs(portal): record screen consistency verification`.
