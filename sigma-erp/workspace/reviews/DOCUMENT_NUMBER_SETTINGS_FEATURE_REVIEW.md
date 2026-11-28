# Document Number settings review

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | UI06 settings workspace, tenant numbering aggregate and reader coverage |

The seven owner images show the Document Number editor and its configuration
families. See [the frozen contract](DOCUMENT_NUMBER_SETTINGS_CONTRACT_FREEZE.md)
for screenshot coverage. The per-screen index is
`references/settings/DOCUMENT_NUMBER_SETTINGS_BY_SCREEN.md`, linked from the
existing Settings reference. Speed section 17 identifies configuration scope.
The separate 2026-10-28 cycle R0103 / C0431 and screen 38 supply the detailed
bindings and whole-page save. No local Odoo reference establishes a directly
comparable contract for the unresolved numbering rules.

## Confirmed corrections

- The Angular form exposed 35 scalar settings absent from the backend model and
  request/read view models. The schema adds those fields and 16 more from the
  supplied images. The receipts, payment subtypes and service-booking groups
  now bind the added values. Manual customer numbering was stored but hidden.
- The invoice editor used the reporting enum and patched a FormArray by index.
  Stored setting IDs follow a different enum. Hydration now uses persisted
  type IDs and translates their labels. The backend reconciles by type under
  the tenant's aggregate, with no deletion by omission.
- A failed read could permit an initial POST. Opening now uses the already
  admin-only single-row action, exposes Retry and waits for verified data.
  Displayed lengths use integer inputs and paired error handling.
- The editor and verified generators select the same newest live tenant row.
  See the reference for partial consumption and the separate deferred
  numbering redesign.

## Source conformance

The Settings shell, EditorTabs, SettingsGroupTabs and FormSection retain one
editor and reviewable navigation. UI19 supplies inline validation, UI22 owns
page progress, and the Settings admin filter owns read and write access.
GET reads one top-row aggregate with its keyed children and has no client
reference cache. Writes use the seeding lock and one graph save. No new
counter path or cache is introduced. A tenant index change is separate from
this additive settings migration. Read/query and visual performance await
owner runtime acceptance on the matching frontend and backend.

## Migration evidence

Applied `20261121193547_CompleteDocumentNumberSettings` to the verified
experimental `db_a82a9c_sigmaoperations1` database. The prior applied
baseline was `20261121163422_AddRemainingCommonSettings`. The reviewed
forward SQL contained 51 column additions to SettingsDocumentNumberModel,
one live-row dollar-sign placeholder correction and one history insert.
The table went from 210 to 261 columns. The affected invalid-width count
went from one to zero, and the migration history contains the requested ID.

## Verification

- Angular development bundle built successfully. The scoped Karma tests
  passed 2/2 for stable type-key hydration, chart string serialization,
  guarded read failure and rejection of a fractional width.
- The Angular compiler checked the final app sources with `ngc --noEmit`.
- The Release build and filtered Settings admin and numbering mapping tests
  passed 73/73. The mapping test passed again after adding preservation
  checks for hidden item settings. The EF model matches the migration snapshot.
- Changed-file ESLint passed for ten TypeScript or HTML files. The source
  inventory matched 180 scalar controls to storage and view models and
  41 invoice keys to the settings enum shape.
- Browser acceptance remains for load, navigation, save/reload, invoice and
  receipt code edits, and a newly issued number in each proven consumer.

Suggested commits

- Frontend — `fix(settings): reconcile document numbering fields and invoice keys`
- Backend — `fix(settings): persist complete document numbering settings`
- Documentation — `docs(settings): map document numbering to consuming screens`

## Section order and card layout review (2026-11-22)

This source-only review covers ordering and layout in the UI06 tabbed
settings workspace. UI1 and UI13 own the viewport, cards and navigation.
The frozen Document Number contract and the Settings Layout contract
preserve the document families and the single tenant form. Speed's
2026-10-28 Settings screen 38 identifies the number-format bindings.
Controller C0431 implements one document-number save. The previous review
records the local Odoo comparison boundary. The approved UI06 reference
is Link Accounts details with the shared EditorTabs owners. The bilingual
guide lists the current eight sections.

The current Angular template contains 180 scalar field bindings and 39
internal tabs across eight sections. The invoice catalog has 41 persisted
type keys. In Invoices and notes, the FormArray grid is a child of another
fields grid. Only its heading spans the outer tracks, so the code editor
occupies one outer track when the layout has multiple columns. Financial
vouchers puts 62 controls behind 11 horizontal tabs and separates related
purchase and deposit settings.

| Proposed section order | Current internal tabs | Proposed internal tabs | Proposed cards and groups |
|---|---:|---:|---|
| Quotations and inquiries | 6 | 5 | Rental, Lease, Equipment, Sales and Limousine. Put Lease inquiry and Lease quotation in the Lease tab as separate cards, in that order. |
| Bookings | 0 | 0 | Keep the inline panel, with Number format above Booking type codes. |
| Agreements and delivery | 6 | 4 | Agreement number, Master agreements, Delivery and Sales agreement. Keep Rental, Lease and Equipment master agreements in their own cards inside the Master agreements tab. |
| Invoices and notes | 3 | 3 | Invoice format, Invoice type codes and Credit and debit notes. Give the keyed invoice code array a single full-width responsive grid. Show the two notes in separate cards. |
| Financial vouchers | 11 | 4 | Receipts and deposits (Receipt, Customer deposit, Deposit used); Payments (Payment); Purchasing (Purchase request, Purchase order, Supplier bill); Accounting (Journal voucher, Provision, Amortization, Depreciation). Number format and subtype codes sit in separate cards under their receipt or payment group. |
| Cheques and card transfers | 5 | 3 | Payable cheques, Receivable cheques and Card transfers. Show each cheque action in its own card. |
| Workshop | 3 | 0 | Show Jobs, Job estimates and Service booking as three compact cards in the same panel. |
| Reference codes | 5 | 3 | Customers and suppliers, Staff and items, and Chart of accounts. |

The proposal reduces internal tabs from 39 to 22. Address the invoice-code
grid and the financial voucher grouping first. The remaining changes cover
presentation and navigation. Apply the shared field and Boolean grids within
each card. Preserve field paths, type IDs, the invoice FormArray, validation
reveal, admin access, the existing request flow and the single Save. Confirm
focus into moved fields and responsive RTL layout during implementation.

Source inventory and review only. Application files, builds, tests, browser
acceptance and numbering issuance are outside this review round.

### Approved implementation

| Concern | Source reconciliation |
|---|---|
| Navigation | UI13, Link Accounts details and shared EditorTabs. The eight main sections follow the approved order. SettingsGroupTabs renders 22 internal tabs, and Bookings and Workshop render their cards inline. Section and group control maps follow the rendered order. |
| Card layout | UI1 and shared FormSection. The invoice code FormArray uses one full-width fields grid. Receipt and Payment each have format and subtype-code cards. The existing input and Boolean grid owners size the fields. |
| Controls and validation | The Angular template comparison verified all 180 scalar field wrappers and the unchanged invoice input markup. The keyed array still renders 41 types. The invoice code card uses the shared inline error component and focuses the exact invalid code. The grouped Purchasing tab reveals and focuses invalid numeric fields. |
| Labels and guide | All 56 card and tab title keys resolve in both languages. The bilingual guide describes the order and the relocated groups. |
| Settings flow | BE16 single-row settings. The existing guarded read, tenant configuration, keyed invoice data, save transport and dirty-exit flow retain their owners. |

All six scoped Document Number Karma tests passed in ChromeHeadless. The test
configuration includes the component spec and the project declarations. ESLint
passed on the changed template, component, spec, vocabularies and guide.
The Angular development build passed with a temporary output path. Live
visual acceptance remains pending.

### Compact settings card headings

| Concern | Source reconciliation |
|---|---|
| Card heading density | The UI1 Settings field composition rule owns the compact dimensions. The shared settings stylesheet provides the viewport modifier used by Common and Document Number. FormSection continues to render the icon and divider for visible headings. |

The targeted test reproduced the larger heading in Document Number before
the change and then verified the compact dimensions for both inline and
grouped cards. The two scoped Karma specs passed all 31 tests. ESLint passed
on both changed templates and the Document Number spec. The existing guide
still describes the same navigation and actions.
The Angular development build passed. Live visual acceptance remains pending.

Regeneration refreshed the UI1 fingerprint in phase packets 00, 02, 03, 05
and 06. The packet comparison confirmed that the other generated text
matches the baseline. Packet drift and documentation reference checks passed.
