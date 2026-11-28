# Invoice Frontend and Route Contract Freeze

| Field | Value |
|---|---|
| Status | Blocked |
| Owner verification pending | yes |
| Scope | Angular invoice entry points and route ownership |
| Date | 2026-10-12 |

## Frozen facts

- `/Invoice` is backed by `InvoiceController` and its `InvoiceBase` query. It is not an aggregate endpoint for the specialised invoice tables.
- `/EquipmentRentalInvoice`, `/LimousineInvoice`, `/TransportationInvoice`, and `/MiscellaneousInvoice` are independently lazy-loaded feature modules with independently typed services.
- The existing `/Invoice/...` links for specialised types are compatibility candidates, not canonical routes.
- Existing backend API route spelling and old controller entry points remain frozen for compatibility.

## Proposed route ownership

| Type | Canonical owner | Canonical create/view routes |
|---|---|---|
| Rental | Core Invoice | `/Invoice/rental/create`, `/Invoice/rental/details/:id` |
| Lease | Core Invoice | `/Invoice/lease/create`, `/Invoice/lease/details/:id` |
| Tax advance | Core Invoice tax-advance workflow | `/Invoice/tax-advance/create`, `/Invoice/tax-advance/details/:id` |
| Limousine | LimousineInvoice | `/LimousineInvoice/create`, `/LimousineInvoice/view/:id` |
| Equipment rental | EquipmentRentalInvoice | `/EquipmentRentalInvoice/create`, `/EquipmentRentalInvoice/view/:id` |
| Transportation | TransportationInvoice | `/TransportationInvoice/create`, `/TransportationInvoice/view/:id` |
| Miscellaneous | MiscellaneousInvoice | `/MiscellaneousInvoice/create`, `/MiscellaneousInvoice/details/:id` |

## Decisions still required

1. **List boundary:** keep `/Invoice` as a core-only facade (recommended), or approve a new backend `InvoiceOverview` read contract that aggregates all specialised invoice tables.
2. **LimousineSingle:** confirm whether it is only a UI workflow alias for the current `LimousineInvoice` candidate flow. The backend `InvoiceCreatingType` does not contain `LimousineSingle`.
3. **Salik/Darb/fines:** confirm whether they should appear as invoice creation choices. Existing source provides upstream processing/settings/traffic-fine routes but no matching `/Invoice` command contract.
4. **Core editor:** approve replacing the legacy rental/lease form with a typed `GenerateInvoiceRequest` form. The current form lacks required generation inputs and must not be adapted by guessing amount/date semantics.

## Implementation gate

No Angular source was changed while these decisions are open. Once the owner selects the route boundary and confirms the three type questions, implementation can proceed in one coordinated pass with compatibility redirects, typed services/models, and the route matrix above.

## Invoice type navigation — 2026-11-28

The owner requested one Invoices sidebar entry, with Miscellaneous and Advance
Tax selectable inside it. The interface switches between the three existing
list owners. Each list keeps its own query, columns, permissions and editor
routes. This decision covers navigation.

| Concern | Canonical block and source | Decision |
|---|---|---|
| Sidebar and active selection | UI1 / 01/01, `SidebarMenuComponent` and `SIDEBAR_MENU_ITEMS` | Keep the existing Invoices leaf and its identity. The internal type lists are below `/Invoice`, so the sidebar uses its existing prefix matching. |
| Invoice type selection | UI1, UI3, UI23, UI24 and UI27, shared `FeatureTitleComponent` and the leading Back control used by Tax Advance details | The owner requested that the main list header show only links to the permitted specialized lists. Each specialized list opens independently, with Back in the title and its own Create action when permitted. Users with create permission but without the corresponding specialized list grant retain their direct creation action on the main list. Back restores the previous main-list URL when available, otherwise opens the main list when permitted. A specialized-only user goes back to the previous permitted page or an available landing page. |
| Entry and access | UI26, `RouteAccessPolicyRegistry` and the existing invoice access requirements | The hub admits a reader of any of the three lists and starts with the core list when permitted. Otherwise it opens the first permitted type. The individual list and editor requirements continue to enforce their own access. The old Miscellaneous list URL redirects to the nested list. |
| Saved navigation | UI1 / 01/01, `SidebarShortcutsService` | Pins and recent links for the two former sidebar items resolve to Invoices and deduplicate. Opening either nested invoice list also records Invoices in Recent. Old direct list links remain valid. |
| Create action appearance | UI3 / UI24, Credit Note and Debit Note list headers and shared `PrimaryActionButtonComponent` | The owner requested the same solid Add style with the plus icon for invoice creation. Core Invoices and Advance Tax adopt the shared button, as Miscellaneous already does. Creation routes, grants and return query parameters retain their existing contracts. |
| Compact invoice header | UI3 / UI24, shared `FeatureTitleComponent`, primary action and secondary button | The owner requested smaller buttons and consistent Advance Tax and Miscellaneous formatting. The three invoice headers opt into the existing 32px compact dimensions through the shared title. Both specialized list links share a size and wrap on narrow screens. The specialized pages use the same title, Back and Create layout. |
| Invoice type dropdown | UI3 / UI7 topic 02 / UI24, shared `FeatureTitleComponent` and `ActionButtonComponent` | The owner requested one dropdown. Use the shared compact primary trigger. Keep the existing order of the general create entries, followed by Advance Tax and Miscellaneous. Each specialized entry opens its list when permitted or its existing create route when only creation is permitted. The specialized lists retain their own Back and Create actions. |

The initial four scoped suites passed 29 tests. They covered the single sidebar
destination, subtype grants, the landing redirect, the former Miscellaneous
URL, active type links, sidebar selection and recent destinations. ESLint
passed for the 20 changed Angular files. The Angular development build passed
with one worker after the first attempt stopped in esbuild. In-app visual
acceptance is pending.

The title-row follow-up passed six scoped invoice list and navigation tests.
It verified that each readable type appeared once in the title row and that
users can still create a type without its list permission. The Angular
development build and ESLint on the five changed files passed.

The separate-page follow-up passed nine scoped invoice tests, ESLint and the
Angular development build. The navigation tests verify the two specialized
links, the leading Back action's return URL with prior search parameters, and
return to a permitted page for a specialized-only user. In-app visual
acceptance is pending.

The shared Create button follow-up passed nine scoped invoice tests, the
Angular development build and ESLint on the three changed files. The button
regression verifies the plus icon and the existing create routes with return
filters. The existing guide's creation steps still describe the workflow.

The compact-title follow-up passed nine scoped tests, ESLint and the Angular
development build. The computed-style regression checks a 32px minimum height
for the create and type actions and equal widths for the two type links. UI24
was updated and the phase 02, 03 and 04 packet diffs change only its source
fingerprint. All eight packet checks and the book reference check passed.
In-app visual acceptance is pending.

The solid primary link follow-up passed 14 scoped tests, ESLint and the
Angular development build. The computed-style checks cover the compact size
and matching typography and icon treatment. The navigation tests still
verify the native destinations. UI24 and the phase 02, 03 and 04 packet
fingerprints were refreshed, with all packet and book reference checks passing.

The dropdown follow-up passed the invoice list and Back navigation tests,
the Angular development build, ESLint and the documentation checks. The
shared table action suite passed nine of ten tests. Its translation and
action replacement case failed the same way against the original component
template, styles and TypeScript from HEAD. In-app visual acceptance is pending.

