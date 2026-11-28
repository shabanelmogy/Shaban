# Catalogue Plan Feature Assignments

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Assign configured module features to draft plans |

| Decision | Contract |
|---|---|
| Ownership | Existing PlanFeature unique plan/feature pair. Resolve both records through their product dependencies and require the same product. Existing platform catalogue permission protects all routes. The configured edition, plan, module and feature must be active to save. |
| State | Mutate only an active draft product's unassigned plan. One configuration per pair. PUT sets the desired catalogue configuration and is replay-safe. Legacy Add and Update use the same writer with create-only and existing-link semantics. Exclusion is an explicit setting and clears both limit fields. |
| Values | Included with no explicit limit, included with a nonnegative integer limit, included with the explicit unlimited flag, or excluded. Limit and unlimited are mutually exclusive. These values are catalogue definitions only. |
| Reads | Paged assignments list scoped to the product/plan. The feature picker reuses paged features of a selected module in that product. Stable assignment ID order. Read identifiers and feature label/code plus inclusion and limit fields. Published and assigned plans are read-only. |
| Customer discovery | A published plan card may display up to six included active feature names, in configured module and feature order. Resolve both parents and require the same product. Exclude the permission classification from the customer label preview. Retain the existing public plan fields for current MVC and registration callers. |
| Guard and persistence | Use the existing catalogue serializable write transaction and unique indexes. One save and no schema change. Retain assignment rows. The MVC resource presents stored assignments and directs operators to the portal editor. Legacy API Delete responds with the explicit exclusion workflow. |
| References | Existing Sigma plan-feature DTO and association model, the frozen draft state, UI01 modal fields and catalogue pager. Speed module descriptions and Odoo product subscription templates contextualize catalogue composition. Runtime entitlement enforcement and revenue are separate contracts. |
