# Catalogue Module and Feature Definitions

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Product detail module and feature definition authoring |

| Decision | Contract |
|---|---|
| Ownership | Product owns modules and module owns feature definitions. Save operations confirm the route product/module and immutable parent IDs. Legacy MVC delegates to the same writer. Mismatched IDs are 404 and writes against an unavailable draft are 409. |
| Inputs | Module name, code, optional description/icon, core flag and display order. Feature name, code, optional description, type, optional usage metric and display order. A metered definition requires an existing metric enum value. An unmetered definition stores no metric. Validate widths and the existing scoped unique code indexes. Deleted rows retain their reserved codes. |
| State | Active draft product required for mutation. Feature writes also require an active module. Existing plan references prevent changing or removing a feature definition. Legacy soft deletion requires an unreferenced draft child. Published records remain inspectable in the portal. No portal delete action or ERP authorization mutation. |
| UI and access | Product detail module list retains name and active state, with ID and code for modal identity. One modal covers module and feature definition fields. Feature list is ordered and paged inside module details. Exact GET, POST and PUT routes use the same catalogue policy and portal ingress boundary. UI01/BE13 apply using the existing sibling list and modal owners. |
| Evidence | The Speed guide's product/module map and dated Administration Settings references describe application modules. The pinned Odoo Fleet and Odoo recurring-plan documentation describe operational modules and offerings. Sigma tables, enum and indexes define ownership and available metadata. Existing catalogue structure transaction owner provides serializable guards. |
| Pending | Plan feature assignments, runtime grant/enforcement, add-ons and coupons retain independent contracts. A usage metric selection records catalogue metadata. |
