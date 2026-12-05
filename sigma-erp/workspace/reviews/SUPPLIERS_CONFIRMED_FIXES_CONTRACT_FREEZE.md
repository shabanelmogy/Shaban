| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-03 |

# Suppliers confirmed corrections

The owner approved implementing the confirmed review findings and repairing verified experimental Supplier data. See [the source review](SUPPLIERS_DOCUMENTATION_REVIEW_FULL_STACK_REVIEW.md). Apply the existing CRUD and report contracts, including the current-balance date and signed amount range. Review is limited to the identified defects and directly used owners.

| Concern | Owning rule and source reference | Frozen correction |
|---|---|---|
| Profile permissions | UI26/7/13; inherited controller and global filter; Countries list/editor and AdministrativeDefinitionSession | Supplier.View opens the list and details. Create/Update use their existing server action plus View and the actual Currency.Lookup, Country.Lookup and ContactGroup.GetSelectByType dependencies. Delete requires View/Delete and rechecks before dispatch. Export follows list read. Reads and outcome presentation are fenced to the current scope. |
| Payable slot | BE17; ContactGroupAccountService.EnsureGroupAccountAsync and LinkAccountsConfig | Resolve exact current supplier subtype, normalized job type 0 and Default section. Retain report eligibility for live accounts regardless of active state. Historical membership after account-slot replacement remains outside the confirmed correction. |
| Bounded detail | UI13/BE13; actual VehicleServiceService detail override and SupplierProfiler | Same route, envelope and mapped labels from a bounded, tenant-scoped no-tracking read including only address/country, group and currency. Preserve existing missing-result behavior. |
| Read efficiency | Master5 05/02, BE17; SupplierService and existing matcher | Index materialized aging lines once by SupplierId. Derive advance invoice lines from the period projection, retaining order and independently accumulated balance. |
| Shared owners | UI10/22; freezeFormState and StateMessage | Reuse shared dirty-state freezing and report failure feedback. Remove confirmed pass-through methods and keep methods that add a typed or business contract. |
| Experimental data | Master1 and existing hosted development evidence | Check ERP subscription 1007 only. Repair evidenced invalid Supplier references using valid tenant-local records and use the existing Supplier default group for missing group IDs. An exact legacy slot normalization may proceed only when it preserves the account ID and finds no conflicting correct slot. Retain posted facts and verify resulting counts. |
