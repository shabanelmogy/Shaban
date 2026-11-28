# Subscription Platform Development Activation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Workshop entitlement, expiry, sandbox renewal and MVC inventory reads |

## ERP and expiry

The [Workshop pilot reconciliation](SUBSCRIPTION_WORKSHOP_PILOT_FINAL_RECONCILIATION.md) records the verified hosted database changes, existing Sigma identity correlation, one-month free term, and local configuration. All three linked subscriptions returned `WORKSHOP` over the internal HTTPS route. An unlinked subscription returned HTTP 403. Subscription 1007 kept its eight ERP accounts and its existing company code. The local expiry worker ran its trial and subscription queries against the hosted development SQL Server. There were no due transitions during startup. Isolated regression tests cover a due term and replay.

The ERP access reader now counts current terms before applying plan filters. The query uses a left join so a second current term with a deleted or otherwise ineligible plan still blocks ambiguous access. The new relational HTTP case first returned 200 and now returns 403.

## Sandbox monthly renewal

The [renewal contract](SUBSCRIPTION_SANDBOX_MONTHLY_RENEWAL_CONTRACT_FREEZE.md) controls eligibility, amount, expiry interactions and replay. Subscription details presents a localized read-and-confirm action to operators with both grants. The issue action snapshots the current base price in AED. A matching manual bank reference and full amount extend the saved term by one month and record audit and history atomically. The dedicated charge table is outside ordinary invoices, payments, tax and ERP accounting. The development-only setting is enabled in the ignored local configuration.

Applied `20261126090454_AddSandboxMonthlyRenewal` to `db_a82a9c_sigmaoperations1` after verifying the existing subscription baseline and reviewing the generated SQL. It creates the sandbox renewal table, two unique indexes and a trusted foreign key. It records the migration in `__SigmaSubscriptionMigrationsHistory`. Existing ERP and SubscriptionAPI tables already exist on this target. The additive migration assumes that baseline.

## MVC inventory

The [inventory cutover contract](SUBSCRIPTION_MVC_INVENTORY_CUTOVER_CONTRACT_FREEZE.md) preserves recorded values through typed pages for [plan add-ons](http://localhost:4201/admin/add-ons), [coupons](http://localhost:4201/admin/coupons) and [company domains](http://localhost:4201/admin/company-domains). Use the existing navigation, filter bar, pagination and scoped no-store APIs. Each register had zero stored rows in the hosted development database at discovery. Coupon application, add-on charging and actual domain verification remain separate operations. MVC traffic still needs a confirmed cutover after the required replacement workflow acceptance.

## Endpoint inventory delta

The previous reconciliation counted 179 method-route pairs. The controller inventory now counts 185, including 50 operator endpoints. The six additions are:

| Method and path | Policy | Consumer |
| --- | --- | --- |
| `GET /api/portal/subscriptions/{id}/sandbox-renewal` | Manage subscriptions and read finance | Subscription details preview |
| `POST /api/portal/subscriptions/{id}/sandbox-renewal/issue` | Manage subscriptions and read finance | Create a sandbox charge |
| `POST /api/portal/subscriptions/{id}/sandbox-renewal/{chargeId}/confirm` | Manage subscriptions and read finance | Confirm a sandbox transfer |
| `GET /api/portal/inventory/add-ons` | Manage catalogue | Add-on register |
| `GET /api/portal/inventory/coupons` | Manage catalogue | Coupon register |
| `GET /api/portal/inventory/domains` | Read onboarding | Company domain register |

The operator guide remains under `/admin/guide`. Suggested backend commit `feat(subscription): add sandbox renewal and typed inventory reads`. Suggested portal commit `feat(portal): surface sandbox renewal and legacy inventory`. Suggested documentation commit `docs(subscription): reconcile the staged development activation`.

## Verification

| Check | Result |
| --- | --- |
| Filtered .NET test build and run | 36 Platform tests passed for entitlement HTTP, expiry, monthly renewal, authorization, legacy finance and the inventory queries. The 6 existing ERP plan-access tests also passed. |
| Angular tests and lint | 23 tests passed across the portal record routes, subscription service and operator entry. Scoped ESLint passed. |
| Angular production build | Passed with the existing overview stylesheet budget warning. |
| Ingress | 20 proxy and IIS tests passed. New document routes respond on port 4201. Requests without an operator session reach the expected 401 on the protected API routes. |
| Hosted development SQL | One verified company link for the eight existing active users, one renewal migration receipt and zero sandbox charges. EF reports no pending model changes. It warns that the required subscription navigation is affected by the subscription soft-delete filter. Sandbox receipt queries read the charge directly and confirmation rechecks the current term. |
| Pending acceptance | Interactive ERP use with an existing administrator and ordinary user, and a confirmed payment on a disposable development term. Actual recorded-data changes in the three registers and MVC site retirement depend on the owner decision for the remaining workflows. |
