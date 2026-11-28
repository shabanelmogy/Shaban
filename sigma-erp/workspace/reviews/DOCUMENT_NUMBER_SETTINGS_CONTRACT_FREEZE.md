# Document Number settings contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-21 |
| Scope | Administration Settings / Document Number, its stored aggregate and verified numbering readers |

UI06 owns the settings workspace. The editor uses one typed tenant configuration
and a keyed set of invoice codes. Backend settings and aggregate rules apply.
The owner request and Doc1–Doc7 support the visible fields. Speed R0103 and
C0431 support the editor terminology and whole-settings save. Screenshot values
are examples, except where stated as an onboarding default below.

| Evidence | Editor coverage |
|---|---|
| Doc1–Doc2: agreement, booking, quotations, equipment/lease/rental master agreements and delivery | Keep each document group, toggles, prefixes and integer lengths. Repeated Lease Master Agreement uses one group. |
| Doc3: invoice format and named codes | Use persisted SettingInvoiceType numeric keys and translated labels. Append PAI, VMD, Extra 4 and Parking to the settings enum without reassigning old IDs. |
| Doc4–Doc5: credit/debit notes, receipts, bills, purchases, provisions, payments, JV, amortization, deposit and depreciation | Store the confirmed receipt type/method flags and eight codes. Add the five payment subtype codes and persist existing options. |
| Doc5–Doc7: cheque actions, card transfer, catalogs, inquiry, jobs, deposit used, service booking and limousine quote | Keep the independent series controls. Expose existing manual customer numbering and add the service-booking prefix under Workshop. |

- Admin read uses the existing `GET SettingsDocumentNumberModel/GetSettings`
  and returns the latest live tenant row with its invoice codes, or explicit
  successful null. A failed read cannot enable Save.
- Existing POST creates or updates the latest live row under the same tenant
  write lock used by seeding. PUT requires that row's ID. The tracked parent
  and invoice children persist in one commit. The invoice key is the existing
  settings enum. Omitted child rows stay. Repeated keys take the final value
  and undefined keys fail the request. The client sends neither subscription
  identity nor invoice row IDs. Numbering metadata examples and regexes are
  server-owned.
- Restore the 35 existing scalar bindings and add 16 screenshot-confirmed
  scalar settings. New flags start false and new codes start empty. New
  numeric widths default to four because four is the established formatter
  width for those existing routes. The existing chart width column keeps its
  string storage representation. The obsolete dollar-sign placeholder is
  corrected to five digits, matching Doc6. Existing zero widths remain an
  accepted unset value. Length inputs are whole numbers from zero to twenty.
- The same newest-live-row selection applies to verified server readers.
  Number composition, counters, previously assigned numbers, and the broader
  deferred numbering design retain their separate contracts. A setting without
  a proven generator reader is catalogued as stored with consumer pending.

## Amendment — Approved section order and card layout (2026-11-22)

The owner approved the eight-section order and 22 internal tabs in the
[section order review](DOCUMENT_NUMBER_SETTINGS_FEATURE_REVIEW.md#section-order-and-card-layout-review-2026-11-22).
The editor opens on Quotations and inquiries. Keep all 180 scalar bindings and
41 keyed invoice types. The invoice code array fills its card. Format and
subtype codes use separate cards where specified in the review. The existing
form owns validation, dirty exit, GET and the single Save. Scope covers
presentation and navigation.

The owner also approved the Common heading density for Document Number
cards. The UI1 Settings field composition rule owns the shared dimensions.
