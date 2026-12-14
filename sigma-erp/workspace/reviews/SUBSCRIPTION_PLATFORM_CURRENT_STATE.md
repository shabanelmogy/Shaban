# Sigma Subscription Platform Current State

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Reconciliation | [Current implementation and release evidence](SUBSCRIPTION_PLATFORM_RELEASE_FINAL_RECONCILIATION.md) |

## Latest review

The [December 7 review](SUBSCRIPTION_SECURITY_COMPREHENSIVE_FULL_STACK_REVIEW.md)
covers Security, SubscriptionAPI and the portal. Read sections 12–15 in order
for the corrective waves and [remaining production actions](SUBSCRIPTION_SECURITY_COMPREHENSIVE_FULL_STACK_REVIEW.md#pre-production-actions-remaining-outside-development-scope)
for configuration, migration, dependency and operational acceptance work.
Earlier isolated checks covered 52 Angular, 79 platform .NET and 18 proxy/IIS
cases, portal and CustomerMVC builds, portal lint and eight packets. Keep those
results separate from later verification and operational acceptance.

## Current contracts

The Angular 21 public site and operator portal cover plans, onboarding,
companies, quotes, subscription operations, usage, recorded finance,
audit and status counts. CustomerMVC remains available. Security
authenticates individual operators and revalidates grants. SubscriptionAPI
owns protected actions, the durable registration reference and orchestration.
The active portal token uses `window.sessionStorage` (`sigma.portal.session.v1`),
short-lived Security validation and the recorded IIS header policy (CSP,
X-Content-Type-Options, X-Frame-Options, Referrer-Policy and HSTS).
Sign-in recovery preserves a sent registration reference. Provisioned
registration returns the subscription code and ERP administrator email.

On 2026-12-13, the owner [moved subscription data out of the ERP database](SUBSCRIPTION_DATABASE_SEPARATION_FINAL_RECONCILIATION.md)
into the per-user LocalDB database `SiGmaSubscriptions`. The [subsequent hosted migration](HOSTED_TEST_DATABASES_FINAL_RECONCILIATION.md)
copied the subscription and identity data into separate hosted test databases.
ERP now reads subscription data through SubscriptionAPI. Check
`ConnectionStrings:SubscriptionConnStr` and host overrides as described in the
SubscriptionAPI README.

The enabled operating scope is ready for review after configuration of a verified environment. Browser and visual review, effective IIS and TLS routing, and the linked registration and ERP journey still need operational acceptance. Read-only finance and advisory usage are available. Actual billing, settlement and refunds need their approved issuer, currency, tax, pricing and settlement authority. Paid lifecycle changes and hard quota enforcement remain outside the implemented contracts.

The portal Operations overview now includes recorded Active and Trial subscriptions by plan. ERP ServerAPI can enforce an active commercial term and configured module-to-resource mappings through a protected SubscriptionAPI read. The rollout setting and each target's resource map still need to be configured and verified. See [ERP plan access and portal cutover](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md).

On 2026-11-26, the hosted development data received the Workshop pilot and one verified link for the existing Sigma company. The local development hosts enforce the Workshop mapping and run expiry. The dedicated sandbox renewal migration is applied and the AED manual monthly-renewal workflow is enabled for authorized development operators. Add-on, coupon and company-domain registers are available in Angular for recorded data review. See [development activation and remaining acceptance](SUBSCRIPTION_PLATFORM_ACTIVATION_FINAL_RECONCILIATION.md).

The [CustomerMVC migration](SUBSCRIPTION_MVC_PARITY_FINAL_RECONCILIATION.md) covers inventory, profile edits, quote intake, draft removal, finance and usage registers, provisioning steps and trial intake. The owner subsequently approved [trial review and reversible company archive](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md). The hosted schema is updated. Operational acceptance remains open before cutover.
