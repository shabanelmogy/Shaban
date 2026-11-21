# Common settings review

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Shape | UI06 tabbed settings workspace, BE16 single-row settings |

Review of Sigma's **Settings > Common** page against the owner's Speed screenshots
(2026-11-21). Source-read only; nothing was changed in the application. The per-setting
map, grouped by consuming screen, is
`references/settings/COMMON_SETTINGS_BY_SCREEN.md`.

## Findings

1. **Save drops 147 settings (blocking).** The page has 232 form controls and saves
   them through one call (`CommonSettingsService` → `SettingsCommonModel`). The
   model and its view models have 89 fields, so 147 controls are shown, editable and
   silently lost on Save. They include half-day slabs, weekends, young-driver age,
   monthly and lease invoicing rules, and about 120 option flags.
2. **Two name mismatches.** The page uses `separateMakeAndModelInFleet` and
   `displayExtendedAgreementDetailsInLogAndExportRentalLease`; the model has
   `SeparateMaleAndModelInFleet` (typo) and `DisplayExtendedAgreementDetailsInLogAndExport`.
   Both are dropped today.
3. **Dead duplicate fields.** `FuelPostExpenseAndRevenueSeparately`,
   `FuelPostNetProfitOrLoss` and `FuelIncludeBuyBack` repeat
   `AssetDisposalPostingOption` and `IncludeBuyBack` under fuel names; no control
   binds them.
4. **Dead parallel settings tables.** `RentalSettings`, `TimeSettings`,
   `GeneralSettings`, `LeaseInvoicingSettings`,
   `WebBookingSettings`, `UtilizationSettings`, `ServiceSettings`, `FuelSettings`,
   `OtherSettings`, `TripSettings` and `TollSettings` (eleven) each have a table,
   service and controller, and many of their columns are the dropped Common fields. No
   screen calls them (their frontend services are commented out in `layout.module.ts`).
   `RentalQuotationSettings` stays: the Fields settings page owns it.
5. **78 Speed settings are missing** from the page, for example the hour-based grace
   periods, Post Tax Inclusive, Make Tariff Card Mandatory, two invoice-merging cases,
   excess-KM invoicing rules, charge-type allocation, credit-card commission options,
   fiscal-year and month-close checks, amortization plan options and loan-bill options.
6. **Saved but unread.** 64 saved settings have no reader outside Settings; 20 are
   read. A saved flag without a reader changes nothing in the application.

## Completion plan (decision needed)

| Step | Work | Owner rule |
|---|---|---|
| 1 | Persist the 147 dropped controls and fix the two names: add the fields to `SettingsCommonModel` and its view models, one scoped migration on the experimental database | BE16 single-row settings; Master1 clean-start model |
| 2 | Remove the three dead fuel fields and the eleven dead parallel settings tables, services and controllers | Master5 dead roots are removed |
| 3 | Add each Missing setting to the Common page in the task of the screen that consumes it, with its reader | Guide section of that screen |
| 4 | Implement readers screen by screen during each screen's review, using the guide | Screen contract records default and enforcing owner |

Decision (owner, 2026-11-21): steps 1 and 2 store everything in the one Common row.

## Implementation state

Steps 1 and 2 were built on branch `feat/common-settings` (backend `565c0321` +
`0405d365` on `Test`, frontend `b7adc459` on `master`) and merged into `feat/reports`
on 2026-11-21 (backend `680ad60a`, frontend `d1cfaf30`; not pushed). Backend test
`SettingsCommonPersistenceTests` (`f5cde81b`) round-trips every scalar Common option and
checks the expand-step column mapping.

- Backend: 145 fields added to `SettingsCommonModel` and its five view models (defaults:
  young driver age 25, weekend Friday/Saturday with 200 km, half-day slabs 0-5 and
  13-17, monthly and lease invoicing Calendar Month/Advance, sales person designation
  Rental Agent); `SeparateMakeAndModelInFleet` replaces the misspelled property;
  `PercentageFuelSurchargeInvoice` is `decimal`; eleven unused settings tables and their
  code removed.
- Frontend: controls renamed to the saved names, monthly and lease Type lists use
  `InvoicingType` (Advance/Post), the unbound `renalQuotationsValidityDays` control and
  the unused `invoiceType` enum removed.

**Split schema change (owner decision, 2026-11-21).** The expand migration
`CompleteCommonSettingsAndRemoveDeadSettings` added 145 columns plus
`PercentageFuelSurchargeRate` and dropped the eleven tables while older builds still read
the old columns; the contract migration `ContractCommonSettingsColumns` (`1cdc6761`)
then dropped the old `PercentageFuelSurchargeInvoice` bit column and the three fuel
posting columns by hand and restored the final names. Both are applied to
`db_a82a9c_sigmaoperations1`; no migration is pending and the model matches the snapshot.

**Database events, 2026-11-21 (experimental data, owner accepted).** The older
`AddLeaveDeductionHistoricalBranches` was blocked by one soft-deleted Deduction row
(Id 2, company 1007) without an employee; that row, with no references, was deleted and
the migration applied. Applying it with `dotnet ef database update <that migration>`
first reverted the five later migrations, so their data reset when they were re-applied:
`CustomerDepositRefund` rows, `Driver.StaffId` links, `RentalAgreement.SourceBookingId`
and the new Common columns (back to defaults). Use `database update` without a target to
apply an older pending migration.

**All Speed options on the page (owner request, 2026-11-21).** Step 3 was done at once
instead of screen by screen: 79 options (the 77 missing ones, `PostTaxInclusive` as its
own flag, and the two grace-period hour fields) were added to the page, the model and the
view models; migration `AddRemainingCommonSettings` adds 79 columns and is applied. The
page now has 311 controls, all saved. Reviewer assumption: the two Excess KMs Invoicing
Rule selects use a new `ExcessKmsInvoicingRule` enum (`Monthly`, `AgreementClosing`);
Speed showed only Monthly, so the owner confirms or corrects the other option.

**Tax Inclusive was inverted.** `TaxInclusionType` is `TaxInclusive = 0`,
`TaxExclusive = 1`, but the page sent 1 for a ticked Tax Inclusive box, so the tax
policy read the opposite. The page now sends 0 when ticked and reads 0 as ticked.

Verification: backend Release build, `SettingsCommon*` and `SettingsWorkspaceAdminEndpointTests`
73/73 passed after the contract step, `has-pending-model-changes` reports none; frontend `tsc`, ESLint and Angular
development build passed. Pending: browser save/reload of the Common page, push and PR.
Step 4 (readers) follows screen by screen.
