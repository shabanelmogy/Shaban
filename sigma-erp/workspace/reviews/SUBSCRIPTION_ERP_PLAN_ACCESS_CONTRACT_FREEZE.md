# ERP Plan Access and Customer Portal Cutover Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Basis | `SUBSCRIPTION_API_ENTITLEMENT_FEATURE_REVIEW.md`, lifecycle and catalogue freezes, UI26 and UI28 |

## Decisions

- Customer Portal is the replacement product. Preserve direct onboarding and the existing typed workflows. Adopt the usable legacy plan-distribution capability in the existing Operations overview with up to 20 plans by recorded Active and Trial count, both exact for the displayed plan. Show name, Active and Trial with an explicit size and empty state. The legacy MRR calculation does not enter this projection. Finance details, recorded usage, audit and status reports already have typed owners. Public trial intake without ERP provisioning, generic maintenance, legacy placeholders and payment-sensitive writers warrant independent business contracts. Deployment and retirement of the running MVC site remain separate operational actions.
- SubscriptionAPI answers an internal no-store GET by ERP Identity subscription ID. Use the completed onboarding link with a valid ERP owner to resolve the platform tenant. Require exactly one active or trial term under the existing UTC-day end boundary, with an active ERP product, edition and plan. Evaluate ambiguity across current terms before checking product type. Return an identifier and commercial module codes from included, active Module-type features with active same-product parent modules. Mapping uses the stable module code, not display text, IsCore, or a user's role. No new schema or public ingress route is needed.
- ServerAPI listens to the user's signed and ERP-verified subscription ID. With enforcement configured, it reads the internal snapshot over HTTPS using the existing platform service credential and validates the returned identifier. Unknown, inconsistent, expired or inactive terms deny ERP work. Dependency/configuration failure yields an unavailable response. Role, branch and resource checks still apply. A request-level snapshot is reused only inside that ERP request. SQL and HTTP failures never grant access.
- Resource-to-module mapping is explicit deployment configuration. No default commercial assignment is inferred for ERP resources. Mapped resources require their module for every user, including the tenant administrator. Unmapped resources remain governed by the existing ERP permissions on a valid term. The current access snapshot publishes the blocked resource list. The existing Angular route, menu and action policy owners consume it, retaining the current-access refresh mechanism and typed recovery view. ServerAPI is authoritative for resource requests. Login remains owned by Security, while its credential alone cannot open the ERP when enforcement is enabled.
- Initial activation is an explicit `ErpPlanAccess:Enabled` deployment setting. Leave it unset in checked-in configurations. Document the matching service credential, upstream address and module map, then enable only in a prepared environment. This is a deployment switch, not a fallback for missing data in enforcement mode. No live switch operation is authorized in this task.

## Execution and checks

1. Freeze the repertoire and input. Add tests for eligible and expired terms, suspension, ambiguous plans, same-product and excluded features, plus service-channel authorization. Implement the shared DTO and internal SubscriptionAPI reader.
2. Add ERP request tests for denied terms, dependency failures and module restrictions for both ordinary users and tenant administrators. Wire the server decision into existing actor and resource checks, then exercise the existing frontend policy owners with a blocked-resource regression.
3. Add a bounded plan distribution projection and render it through the Operations overview and its existing role. Extend its isolated HTTP and routed UI fixtures. Reconcile the bilingual guide, README, source changes, builds and scoped tests.

Prior Speed guide, dated administration code and pinned Odoo evidence are recorded in the supplied catalogue and lifecycle freezes. None specifies Sigma's commercial mapping, so the map is explicit per deployment. The ERP current-access owner supplies the authorization shape, and the Customer Portal operations overview supplies the existing read-only report shape.
