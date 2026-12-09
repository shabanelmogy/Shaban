# Sigma Subscription Platform Current State

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Reconciliation | [Current implementation and release evidence](SUBSCRIPTION_PLATFORM_RELEASE_FINAL_RECONCILIATION.md) |

The sibling `SiGmaCustomerPortal` workspace contains an Angular 21 customer site and operator portal. The public site presents real published plans, comparison and quote requests in Arabic and English. Operator areas cover company registration and recovery, the company directory, catalogue, quotes, supported subscription operations, ERP usage, recorded finance, audit and status counts. `SiGma.CustomerMVC` is still available separately.

The owner selected the verified hosted experimental databases as the interactive development data source on 2026-11-25. SubscriptionAPI and ERP use the hosted ERP development database, and Security uses its existing hosted Identity database. LocalDB is reserved for explicitly isolated tests. The owning configuration policy is documented in the SubscriptionAPI README.

`SiGma.Security` authenticates individually assigned platform operators, supports the existing authenticator flow and revalidates grants for portal API requests. `SiGma.SubscriptionAPI` owns the protected operations, durable registration reference and cross-service orchestration. With Security and ERP provisioned, completed registration returns the subscription code and administrator email for ERP. The active portal session token is stored in `window.sessionStorage` (`sigma.portal.session.v1`) paired with IIS HTTP security headers (`CSP`, `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `HSTS`) and short-lived Security-validated tokens, and reauthentication preserves a sent registration's reference for a fresh status check.

The portal production bundle and CustomerMVC build passed. Focused checks passed 52 Angular cases, 79 platform .NET cases and 18 proxy/IIS cases. Portal ESLint and the eight-packet drift check passed. The tests use isolated fixtures. A prior direct-onboarding acceptance remains separate from acceptance of this portal, deployed services and ingress.

The enabled operating scope is ready for review after configuration of a verified environment. Browser and visual review, effective IIS and TLS routing, and the linked registration and ERP journey still need operational acceptance. Read-only finance and advisory usage are available. Actual billing, settlement and refunds need their approved issuer, currency, tax, pricing and settlement authority. Paid lifecycle changes and hard quota enforcement remain outside the implemented contracts.

The portal Operations overview now includes recorded Active and Trial subscriptions by plan. ERP ServerAPI can enforce an active commercial term and configured module-to-resource mappings through a protected SubscriptionAPI read. The rollout setting and each target's resource map still need to be configured and verified. See [ERP plan access and portal cutover](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md).

On 2026-11-26, the hosted development data received the Workshop pilot and one verified link for the existing Sigma company. The local development hosts enforce the Workshop mapping and run expiry. The dedicated sandbox renewal migration is applied and the AED manual monthly-renewal workflow is enabled for authorized development operators. Add-on, coupon and company-domain registers are available in Angular for recorded data review. See [development activation and remaining acceptance](SUBSCRIPTION_PLATFORM_ACTIVATION_FINAL_RECONCILIATION.md).

The [CustomerMVC migration](SUBSCRIPTION_MVC_PARITY_FINAL_RECONCILIATION.md) covers inventory, profile edits, quote intake, draft removal, finance and usage registers, provisioning steps and trial intake. The owner subsequently approved [trial review and reversible company archive](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md). The hosted schema is updated. Operational acceptance remains open before cutover.
