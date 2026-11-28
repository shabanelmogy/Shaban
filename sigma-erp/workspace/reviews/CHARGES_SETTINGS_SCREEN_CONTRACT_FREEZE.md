# Charges settings screen review

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Administration Settings → Charges (Screenshot 1.PNG and 2.jpg, 2026-11-22) |
| References | Speed analysis guide, Settings screen 38 and C0431; the pinned Odoo rental index does not specify this editor; the archived Charge Settings Additional Charges Enablement contract remains authoritative for the wire and eligibility rules |

## Screenshot and source reconciliation

| Evidence | Decision |
| --- | --- |
| 1.PNG, 2.jpg; C0431 lines 307–323 | Rental first and the six demonstrated modules first, in screenshot order (Rental, Lease, Limousine, Transportation, Equipment, Sales). Retain all other current Sigma module choices and IDs afterward. Opening the editor defaults to Rental, and saving keeps the selected module. |
| 1.PNG, 2.jpg | The row has Charge Type, Rate Type, Only for Closing, Mandatory and Taxable. Keep Sigma's existing Active flag because Lease Additional Charges consumes it. Preserve localized existing enum choices, required charge/rate pairs, whole-set save and row removal confirmation. Example rows are evidence, with no seed. |
| 1.PNG, 2.jpg; C0431 sortOfSettingsChanged and updateChargesSettings | Lists have user-defined order per module. Implement labelled keyboard-accessible Up and Down actions in the shared collection action cell, so the order can be edited without a pointer drag. Add appends at the end. Saving persists per-module order and loading returns it. |
| Speed legacy special cases | No copied enum IDs, disabled static-row policy, special Limousine rate, or duplicate-by-charge rule: the frozen Sigma pair contract and available evidence do not authorize those business changes. |

## Implementation contract

The existing admin-only /Settings/chargeSettings route keeps GET and POST
/ChargeSettings and the full tenant replacement payload. No wire fields
change. The relative order in chargeSettings is the order for each module.
The server persists zero-based DisplayOrder per module and reads by module
then DisplayOrder with the existing charge/rate order as a stable tie-breaker.
For a repeated logical key keep the last occurrence, including its position.
Perform the complete write under the existing tenant/entity transaction lock.
Keep one atomic save, the current module/rate/charge unique key, and existing
consumer semantics. Migration seeds DisplayOrder from the previous
ChargeType/RateType order for existing records. No charge defaults are seeded.

| Concern | Owning block | Reference and shared owner | Target |
| --- | --- | --- | --- |
| Fixed selector and Save, bounded rows | Screen 06, UI1/02, UI14/02 | Link Accounts settings and EditableCollectionTable | One fixed Module selector, compact row layout, sticky table headers, and only the shared table frame scrolls. |
| Reorder, validation, translated names | UI14, UI16, UI19 | EditableCollectionActions and FieldError | Up, Down and confirmed Remove in one action cell. Retain native control labels and typed form model. |
| Atomic ordering, tenant boundary | BE16, BE8, UI26 | Existing ChargeSettingsService, UnitOfWork tenant transaction lock | Persist order within the whole-set save and preserve the current administrator access filter. |

## Source reconciliation

| Screen | ChargeSettingVm | Implemented behavior |
| --- | --- | --- |
| Module | ModuleType | Rental opens first. The selector shows the six screenshot choices first and preserves all remaining localized module choices. |
| Charge Type, Rate Type | ChargeType, RateType | Searchable selects share space with the row flags and retain the required logical pair. |
| Only for Closing, Mandatory, Taxable, Active | OnlyForClosing, Mandatory, Taxable, IsActive | Flags remain editable on each row and stay attached to the row when it moves. |
| Row actions | Position in chargeSettings | The shared action cell moves a row up or down and confirms removal. The existing save sends all module drafts in one request. |

The editor adopts the shared settings footer and editable collection. Its table
scrolls within the workspace while the module selector and Save stay available.
The bilingual Settings screen guide covers choosing a module, editing the
charge and rate, changing the row order, and saving.

The service assigns order after mapping the existing view model. Row order is
stored for this editor. Availability and billing calculations continue using
their existing rules. The existing tenant-scoped unique index still enforces
the logical pair. Runtime query timing and visual checks remain with the owner.

## Verification

- Source review covered the Charges component, translations, bilingual guide,
  service, entity, migration, and snapshot. The existing authorization and
  logical-key validation remain in force. The scoped diff and documentation
  reference checks passed.
- The Angular development build passed. The focused Karma suite passed both
  Charges component tests, covering Rental and module choices, reordering,
  module drafts and save/reload. ESLint passed for the changed TypeScript and
  template files in its scope.
- The ServerAPI and DataAccess build passed in the FinesMigration configuration.
  The filtered BranchAccess test run passed all 94 ordering and Settings-admin
  tests. The ordering fixture also verifies tenant isolation and last-wins
  duplicate handling.
- Applied only migration `20261122180002_OrderChargeSettings` to the verified
  Sigma experimental database after `20261122140029_CompleteFinesSettings`.
  Verified the history entry, required integer column, filtered unique index,
  and initial order. The four existing rows and their settings values were
  preserved, including the single visible row.
- Owner visual check: open Charges at the normal workspace width, switch
  modules, move a row, save, and reopen the same module to check the persisted
  row order and fixed header and footer.
