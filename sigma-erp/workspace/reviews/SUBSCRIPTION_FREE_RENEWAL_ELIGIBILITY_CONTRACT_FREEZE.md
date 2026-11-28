# Free Renewal Catalogue and ERP Eligibility

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Basis | [CustomerMVC retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) (Item 1), [ERP plan access freeze](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md) |

## Decisions

1. `SubscriptionLifecycleRules.IsFreeRenewalPlan(plan, term)` requires a non-deleted, active `SubscriptionPlan`, a non-deleted, active `ProductEdition`, and a non-deleted, active `Product` with `ProductType == ProductType.ERP` and `Status == ProductStatus.Published`, in addition to zero charges (`HasNoCharges`) and matching supported `BillingPeriod`.
2. `SubscriptionService.DetailPortalAsync` (action visibility for `PortalSubscriptionAction.RenewFreeTerm`) and `SubscriptionLifecycleService.RunAsync` (execution of `RenewFreeTerm` / `RenewAsync`) both load the plan with `ProductEdition` and `Product` and invoke the single `SubscriptionLifecycleRules.IsFreeRenewalPlan` guard.
3. Subscriptions whose product is `Archived` (or non-ERP / non-published / inactive) omit `RenewFreeTerm` from `DetailPortalAsync` and reject renewal commands with `409` without mutating the subscription, history, or audit log.
4. Valid free ERP renewals extend the term and restore ERP access in `ErpSubscriptionAccessReader`.
