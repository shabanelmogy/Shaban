# Notifications settings workspace

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Settings → Notifications. Tier M, Screen 06, BE16 composite settings. |
| Evidence | Notifications screenshots 1–2; Speed Settings screen 38 and C0431 rental-booking event toggles, lines 4577–4612. The pinned Odoo rental index does not cover this editor. |

| Concern | Frozen decision |
| --- | --- |
| Section composition | Use SettingsGroupTabs, compact icon-bearing FormSection with disclosure and a fixed Save. The owner grouped Check Card and WhatsApp in the first tab on 2026-11-22. Their individual sections can be collapsed independently. Rental Bookings and Service Bookings remain separate tabs. Rental Bookings contains a compact editable matrix of the nine displayed actions and its CC input. |
| Existing notification controls | Preserve four Check Card flags and WhatsApp templates. Keep the nine displayed action IDs 0–8 in order, with Email Notifications, Send to Customer and Send to Admin. Disabling the main email switch clears and disables both recipient switches. The server also clears them for any supplied disabled row. BookingAction.DepositAdded (9) remains accepted if supplied by another client and is preserved by keyed upsert when omitted. |
| Addresses | Check Card CC is an optional single address. Rental Booking CC and Service Booking Admin addresses are optional comma-separated lists. Trim address tokens, require plain email addresses (no display names or control characters), max 254 characters per address, max 2000 characters per list. Retain order, omit no nonblank tokens. Empty means no addresses. Source examples establish stored configuration, not automatic delivery rules. |
| Transport | Keep GET /NotificationsSettingsModel returning the existing bare object and POST returning Result. Add a root `recipients` object with `checkCardCc`, `rentalBookingCcEmails`, and `serviceBookingAdminEmails` string-or-null fields. Missing/null object in an older write preserves existing recipients; present object replaces all three, with null/empty clearing an individual value. |
| Storage and access | Add a tenant singleton NotificationRecipients, with a unique filtered SubscriptionId index and nullable length-bounded fields. Persist together with existing Check Card, WhatsApp and Action-keyed rows in the existing admin-only endpoint; validate before any tracked changes. Use the existing UnitOfWork tenant/entity unique-write boundary for this aggregate so concurrent whole-set writes remain atomic. No seeded recipient data. |
| Read and command states | Direct tenant settings read, one Save, no per-section HTTP. Both HTTP and Result failure retain the draft, and a failed read blocks editing until retry. Use shared dirty-exit confirmation and current-access checks. Validation reveals the owning tab and collapsed field section. |

The matrix is an existing editable settings collection (UI14) with a named
Event column and labelled checkboxes. The addresses are stored in the same
transaction as the Booleans. Email dispatch and WhatsApp delivery remain governed
by their separate, unconfirmed runtime workflows.

## Bookings tab follow-up

The owner requested grouping Service Bookings with another section. Use one
Bookings tab with independent collapsible Rental Bookings and Service
Bookings sections. Both address fields map to that tab for validation.
The owner placed Rental Booking CC Emails after the Service Bookings card
so the Rental Bookings card is dedicated to the event matrix.

### Side-by-side Bookings layout

The owner requested the event matrix in a full-height column with the two
email fields next to it. Use the shared bounded collection with a sticky
header, and keep Service Bookings above Rental Booking CC in the other column.
At narrower content widths, stack the recipient fields below the matrix.
The Bookings layout test checked the bounded table frame, horizontal placement,
both recipient fields, nine event rows and the absence of outer vertical
overflow in the wide fixture. All four focused component tests passed.
The Administration guide and field catalog show the resulting two-tab layout.
Three focused component tests passed, including independent collapse,
validation tab reveal and the single save payload. Changed-file ESLint and the
Angular development build passed. In-app visual verification remains pending.

## Reconciliation

- The Check Card & WhatsApp tab contains both independent disclosure cards.
  Rental Bookings and Service Bookings each have one card. The existing shared
  form section, editable collection and fixed footer own presentation and scroll.
- The matrix shows Event, Email Notifications, Send to Customer and Send to
  Admin. Its values map to Action, EmailNotification, SendToCustomer and
  SendToAdmin. The address strings and all settings are submitted as one draft.
- Existing Check Card and WhatsApp mappings and the admin authorization route
  were checked. The recipient mapper covers its three editable values. The
  aggregate reads directly from the tenant settings owner. It does not use a
  reference cache and a successful save avoids a second settings read.
- The bilingual Administration guide covers the three tabs, recipient entry
  and the booking switches. Runtime delivery, visual acceptance and query
  timing are pending. No notifications were sent during verification.
- Root owns discovery, the interface, migrations and integration. The backend
  agent owns the recipient entity, mapping, service and focused tests.

## Verification

- Angular development build passed with `npm run build -- --configuration=development --source-map=false --progress=false`
  and a temporary output path. Focused Karma/ChromeHeadless passed all three
  cases for the merged first tab, single aggregate Save and validation/failure
  recovery. Changed-file ESLint passed.
- The ServerAPI and DataAccess build used by the scoped EF CLI passed. Scoped
  diff/whitespace, packet drift, and documentation reference checks passed.
- The BranchAccess test project passed both tests selected by
  `--filter FullyQualifiedName~NotificationsSettingsTests`. They cover
  normalized addresses, clearing and older clients, tenant isolation,
  preservation of omitted events and atomic validation failure.
- Applied only `20261122200330_AddNotificationRecipients` on the verified
  Sigma experimental database after `20261122180002_OrderChargeSettings`.
  Checked the migration history, three nullable bounded columns, and filtered
  unique tenant index. The recipient table started empty and the prior settings
  counts stayed at one Check Card row, one WhatsApp row and nine rental-event rows.
