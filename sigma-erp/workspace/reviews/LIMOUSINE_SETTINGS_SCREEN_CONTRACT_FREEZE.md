# Limousine settings workspace

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Mode | Tier M review and implementation for the existing Settings Limousine workspace |
| Evidence | Limousine Settings screenshots 1–5, Speed Settings screen 38 and controller C0431. The pinned Odoo rental index has no corresponding Limousine settings workspace. |

| Screenshot evidence | Sigma source and decision |
| --- | --- |
| 1 — trip, dispatch, billing and contact switches | Render all 30 booleans already stored by `LimousineSettings`. Keep the actual Charge visibility setting, `showChargesInTripEditing`, labeled for trip editing. The screenshot's separate email charge visibility, active driver grid filter, finish charge recalculation, extra trip-field suppression, finish-status restriction and vehicle-status transition have no corresponding setting and consumer contract. |
| 1 — driver accept/reject, designation and country controls | Speed references enum values, designation lookup and a country JSON list. Sigma's Limousine settings API has no fields or validated consumers for these three values. Their Sigma option semantics and owning workflow remain unresolved. |
| 2 — 11 notification events, four recipient types, admin/booking email and trip warnings | The existing endpoint stores the email subject and contact-person flags only. The event/recipient matrix, address sources and rate-of-trips warning rules lack a Sigma sender and configuration contract. |
| 3 — additional fields and payments | Expose both Boolean custom field switches currently in the Sigma API. Custom field input types, separate field visibility toggles and prepayment/commission are pending their field, trip/mobile and billing contracts. Existing invoice policies are grouped under Billing. |
| 4–5 — hide and reorder trip columns | Speed writes a separate AdvanceSettings.GridOptions document. Sigma's separate TripGridCustomization record CRUD only has 8 enum values and a Hide flag, with no order or observed reader on the trip list. Preserve the separate contract; a new preference scope, stable column mapping and live reader are unresolved. |

## Consumed contracts

| Concern | Owning block and reference | Target |
| --- | --- | --- |
| Layout | Screen 06, UI1/13, Link Accounts and shared SettingsGroupTabs/EditorTabs | Five peer groups with compact icon-bearing FormSections, one bounded panel scroll and fixed Save. |
| Fields | UI14/19, shared options grid and checkbox | Typed form exposing every persisted control exactly once. Null entity means clean defaults. Existing options are represented using their actual Sigma names. |
| Read and write | BE16, UI2/22, existing SingleRowSettingsControllerBase and BaseService | GET/PUT /LimousineSettings/Mine. Submit all 30 Booleans once without tenant or record identity. One read on entry, no additional read on successful save. |
| Access and draft lifetime | UI10/26/28, Settings access rules, AdministrativeDefinitionSession and ConfirmationDialogService | Admin-only, reject editing until successful load, preserve failed draft, block concurrent Save, confirm discard and retain the lifetime of a sent write. |
| Server behavior | Existing entities, DTOs, mapping and consumer contracts | No schema, business calculation, permission or workflow changes. Tax editing in TripBooking and LimoQuotation and dispatch validation/assignment in TripBooking are verified consumers. Stored options are not evidence of additional runtime consumers. |

## Reconciliation and verification

- The Angular development build passed with
  `npm run build -- --configuration=development --source-map=false --progress=false`
  and a temporary output path.

- The workspace now contains Trips, Dispatch, Billing, Communication and
  Additional Fields. Editable keys are listed in the field catalog. The
  shared compact sections retain their icons, and only the active settings
  panel owns its internal vertical scroll. Save remains fixed.
- The current backend entity, DTOs, service, mapper and endpoint authorization
  were inspected. The form preserves its values across groups and submits
  the existing 30-Boolean single-row configuration. Query timing and
  in-application visual acceptance remain pending.
- The focused Karma command used the Limousine component spec and ChromeHeadless.
  Three cases passed: 30 settings with one complete Save across group changes,
  retaining the draft on write failure, and retrying a failed initial read.
  The two regression cases failed on the original editor as expected.
- Changed-file ESLint, scoped whitespace inspection, documentation reference
  check and the packet drift check passed. The bilingual Administration guide
  includes the route and usage. Work was carried out by the main agent.
