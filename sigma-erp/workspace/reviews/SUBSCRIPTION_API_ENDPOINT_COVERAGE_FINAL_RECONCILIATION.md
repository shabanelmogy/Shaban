# Subscription API Endpoint Coverage and Activation Review

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Endpoint coverage and provisioning recovery](SUBSCRIPTION_API_ENDPOINT_COVERAGE_CONTRACT_FREEZE.md) |
| Scope | SubscriptionAPI controller actions, Angular portal, CustomerMVC, and the ERP ServerAPI consumer |

## Coverage

| Surface | Method and route pairs | Conclusion |
| --- | ---: | --- |
| Platform operator | 44 | All 44 have Angular consumers and a matching browser ingress rule. Catalogue 22, registration 5, companies 3, quotes 6, subscriptions 4, finance 2, audit 1, and operations overview 1. |
| Public business | 3 | Angular and MVC use published plans and quote submission. The comparison route calls the same plans service. Angular compares the published data already loaded by the page. |
| Internal ERP | 1 | ServerAPI has a typed consumer. Execution depends on the ERP plan-access flag, HTTPS upstream, service credential, and resource-to-module configuration. |
| Legacy service | 130 | MVC invokes 78 through actual controller actions. There are 7 with typed portal equivalents, 6 controlled by dedicated workflows, 2 with client methods and no MVC action caller, 2 blocked by missing business definitions, 1 retired retry behavior, and 34 without a direct caller identified in the reviewed applications. |
| Template sample | 1 | Weather forecast source is still registered. Remove it after confirming no separate monitoring probe uses it. |
| Total | 179 | Each pair appears below. No duplicate pair was found. |

Counted ASP.NET MVC action descriptors from the built SubscriptionAPI assembly, including inherited actions. This count excludes Swagger middleware, the Security sign-in route, and scheduled workers. Matched the 46 browser actions to the 40 SubscriptionAPI ingress patterns in both directions. Each ingress rule uses one HTTP method and some rules match several path alternatives. Traced UI entry points to routed pages, services, and submit handlers. MVC counts distinguish callable registry actions from unused client methods. Consumer evidence is source-level. Deployment and external clients require separate confirmation.

## Activation and operating limits

- **Company and administrator** use protected create, status, and resume routes. Direct activation records the shared registration reference and coordinates Security and ERP user provisioning. Quote-backed setup uses quote onboarding and reconciliation. The legacy provisioning retry returned success after editing the step without a worker to resume it. The route now returns HTTP 410 with recovery guidance, keeps the diagnostic record intact, and continues requiring the service identity. MVC displays the provisioning list read-only and points staff to company registrations. The Angular guide already documents both recovery paths.
- **Catalogue and modules** use the typed product, edition, module, feature, and plan routes. Activate a module commercially by including its active Module-type feature in an eligible ERP plan. The access reader emits the parent module code. ServerAPI requires a reviewed resource-to-module map and one valid linked ERP term when enforcement is enabled. Tenant administrators still control user and branch grants within the commercial boundary. Module presence or IsCore alone does not grant access.
- **Subscription lifecycle** supports suspension, restore of an eligible suspended term, immediate cancellation, and free renewal through the existing command endpoint. Expiry uses an opt-in worker outside HTTP routing. The audited settings files provide no explicit expiry or ERP plan-access enable switch and no resource map. External deployed configuration was outside the check. Follow the documented config and validate an included case, an excluded case, and an expired or suspended term before rollout.
- **Finance** displays stored invoices with detail, recorded payments and refunds. Issuance, settlement, paid renewal, scheduled cancellation, plan upgrades and downgrades, and actual refunds depend on approved commercial and accounting contracts. Legacy quote and trial routes use narrower local workflows than the linked administration path.
- **Usage** supports live counts for users, vehicles, branches and drivers and shows plan limits when available. The protected legacy limit check is advisory. Usage snapshots and violations have legacy resource endpoints. Snapshot scheduling, reminder delivery, and failed-payment retries remain placeholder jobs.
- **Reference evidence** came from the Speed guide and dated billing analysis, then controller C0651 and pinned Odoo payment material. Their observed invoice and payment views inform reporting separation. Sigma source and frozen workflows govern the registration, access, and commercial decisions here.

## Prioritized improvements

1. Prepare the hosted development ERP module map, then enable the existing plan gate and validate a linked tenant administrator and an ordinary ERP user. Verify the expiry worker separately with bounded candidates, exclusive UTC end dates, and one history event per transition.
2. Approve the pricing and settlement contract before enabling paid transitions. Decide issuer, currency, tax, price snapshots, billing period and proration, trusted payment confirmation, refunds, and ERP accounting ownership. Define idempotency keys and reconciliation cases before adding writes.
3. Keep financial dashboards on transparent definitions. Legacy MVC currently sets ARR to the total of paid invoice amounts and MRR to that total divided by 12. The unused revenue query groups paid invoices by issue date, does not apply its search model, and reports the same sum as paid amount and net revenue. Use a bounded period, currency, and agreed gross/net labels before exposing those values.
4. Finish the MVC cutover through typed workflows. Review add-ons, coupons, tenant domains, and any necessary read-only reports with business owners. Confirm external callers before retiring obsolete selectors, the duplicate comparison alias, generic provisioning writes, and other legacy maintenance routes. Add an endpoint manifest check to CI and monitor safe, redacted counts and latency by route to identify actual consumers and unexpected defaults.
5. Scope usage jobs by authoritative metric source and freshness. Validate concurrency before using those counts to deny a write or bill a tenant.

## Verification and handoff

- ASP.NET action inventory and ingress comparison completed with 179 distinct pairs and 46 matching browser actions.
- Scoped Platform test build compiles SubscriptionAPI and CustomerMVC. The filtered .NET run passed 44 tests, including legacy retry, legacy access and finance boundaries, ERP subscription access, the onboarding queue, lifecycle, portal roles, finance, and operations. The three retry regression cases failed before implementation.
- Node ingress check passed 18 cases using `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs`.
- Application scope is the legacy retry action and service cleanup, the MVC provisioning registry, the SubscriptionAPI recovery instruction, and the regression tests. No Portal TypeScript, schema, effective hosted settings, or application deployment changed. Source and local tests do not confirm real hosted service availability or traffic. No subagents were used for this review.
- Suggested backend commit message `fix(subscription): direct provisioning retries to registration recovery`.
- Suggested documentation commit message `docs(subscription): reconcile endpoint inventory and active consumers`.

## Complete endpoint matrix

The consumer state names below describe source entry points. Route parameters are shown without matcher constraints for readability. The ASP.NET action provides the owning implementation. Source links for the main owners follow the matrix.

### Operator portal (44)

Angular 44

| Method and route | ASP.NET action | Access metadata | Consumer state | Source evidence |
| --- | --- | --- | --- | --- |
| `GET /api/portal/audit` | PortalAudit.List | platform-audit.read | Angular | AuditService → audit list |
| `GET /api/portal/catalogue/products` | PortalCatalogue.Products | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `GET /api/portal/catalogue/products/{id}` | PortalCatalogue.Detail | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `POST /api/portal/catalogue/products/{id}/archive` | PortalCatalogue.Archive | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `PUT /api/portal/catalogue/products/{id}/draft` | PortalCatalogue.UpdateDraft | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `POST /api/portal/catalogue/products/{id}/edition-drafts` | PortalCatalogue.CreateEdition | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `PUT /api/portal/catalogue/products/{id}/editions/{editionId}/draft` | PortalCatalogue.UpdateEdition | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `GET /api/portal/catalogue/products/{id}/editions/{editionId}/edit` | PortalCatalogue.ReadEdition | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `POST /api/portal/catalogue/products/{id}/plan-drafts` | PortalCatalogue.CreatePlan | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `GET /api/portal/catalogue/products/{id}/plans` | PortalCatalogue.Plans | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `PUT /api/portal/catalogue/products/{id}/plans/{planId}/draft` | PortalCatalogue.UpdatePlan | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `GET /api/portal/catalogue/products/{id}/plans/{planId}/edit` | PortalCatalogue.ReadPlan | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `POST /api/portal/catalogue/products/{id}/publish` | PortalCatalogue.Publish | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `POST /api/portal/catalogue/products/{productId}/module-drafts` | PortalCatalogueModules.CreateModule | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `PUT /api/portal/catalogue/products/{productId}/modules/{moduleId}/draft` | PortalCatalogueModules.UpdateModule | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `GET /api/portal/catalogue/products/{productId}/modules/{moduleId}/edit` | PortalCatalogueModules.ReadModule | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `POST /api/portal/catalogue/products/{productId}/modules/{moduleId}/feature-drafts` | PortalCatalogueModules.CreateFeature | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `GET /api/portal/catalogue/products/{productId}/modules/{moduleId}/features` | PortalCatalogueModules.ListFeatures | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `PUT /api/portal/catalogue/products/{productId}/modules/{moduleId}/features/{featureId}/draft` | PortalCatalogueModules.UpdateFeature | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `GET /api/portal/catalogue/products/{productId}/modules/{moduleId}/features/{featureId}/edit` | PortalCatalogueModules.ReadFeature | platform-catalogue.manage | Angular | CatalogueService → module and feature editors |
| `GET /api/portal/catalogue/products/{productId}/plans/{planId}/features` | PortalCataloguePlanFeatures.List | platform-catalogue.manage | Angular | CatalogueService → plan feature editor |
| `PUT /api/portal/catalogue/products/{productId}/plans/{planId}/features/{featureId}` | PortalCataloguePlanFeatures.Apply | platform-catalogue.manage | Angular | CatalogueService → plan feature editor |
| `POST /api/portal/catalogue/products/drafts` | PortalCatalogue.CreateDraft | platform-catalogue.manage | Angular | CatalogueService → catalogue, product details and draft editors |
| `GET /api/portal/finance/invoices` | PortalFinance.List | platform-finance.read | Angular | FinanceService → invoice list and detail |
| `GET /api/portal/finance/invoices/{id}` | PortalFinance.Detail | platform-finance.read | Angular | FinanceService → invoice list and detail |
| `GET /api/portal/operations/overview` | PortalOperations.Overview | platform-operations.read | Angular | OperationsOverviewService → dashboard |
| `GET /api/portal/quotes` | PortalQuotes.List | platform-quotes.manage | Angular | QuoteService → queue, details, history or review |
| `GET /api/portal/quotes/{id}` | PortalQuotes.Detail | platform-quotes.manage | Angular | QuoteService → queue, details, history or review |
| `GET /api/portal/quotes/{id}/history` | PortalQuotes.History | platform-quotes.manage | Angular | QuoteService → queue, details, history or review |
| `POST /api/portal/quotes/{id}/onboard` | PortalQuotes.Onboard | platform-quotes.manage, platform-onboarding.create, platform-onboarding.resume | Angular | RegistrationService → accepted quote setup |
| `POST /api/portal/quotes/{id}/reconcile` | PortalQuotes.Reconcile | platform-quotes.manage, platform-onboarding.create, platform-onboarding.resume | Angular | QuoteService → recover an active registration link |
| `POST /api/portal/quotes/{id}/review` | PortalQuotes.Review | platform-quotes.manage | Angular | QuoteService → queue, details, history or review |
| `GET /api/portal/registration-plans` | PortalTenantRegistration.Plans | platform-onboarding.read | Angular | RegistrationService → setup, queue, status and resume |
| `GET /api/portal/subscriptions` | PortalSubscriptions.List | platform-subscriptions.manage | Angular | SubscriptionOperationsService → subscriptions, history and commands |
| `GET /api/portal/subscriptions/{id}` | PortalSubscriptions.Detail | platform-subscriptions.manage | Angular | SubscriptionOperationsService → subscriptions, history and commands |
| `POST /api/portal/subscriptions/{id}/commands` | PortalSubscriptions.Run | platform-subscriptions.manage | Angular | SubscriptionOperationsService → subscriptions, history and commands |
| `GET /api/portal/subscriptions/{id}/history` | PortalSubscriptions.History | platform-subscriptions.manage | Angular | SubscriptionOperationsService → subscriptions, history and commands |
| `POST /api/portal/tenant-registrations` | PortalTenantRegistration.Create | platform-onboarding.create | Angular | RegistrationService → setup, queue, status and resume |
| `GET /api/portal/tenant-registrations/{registrationId}` | PortalTenantRegistration.Status | platform-onboarding.read | Angular | RegistrationService → setup, queue, status and resume |
| `POST /api/portal/tenant-registrations/{registrationId}/resume` | PortalTenantRegistration.Resume | platform-onboarding.resume | Angular | RegistrationService → setup, queue, status and resume |
| `GET /api/portal/tenant-registrations/queue` | PortalTenantRegistration.Queue | platform-onboarding.read | Angular | RegistrationService → setup, queue, status and resume |
| `GET /api/portal/tenants` | PortalTenants.List | platform-onboarding.read | Angular | TenantDirectoryService → companies, details or usage |
| `GET /api/portal/tenants/{id}` | PortalTenants.Detail | platform-onboarding.read | Angular | TenantDirectoryService → companies, details or usage |
| `GET /api/portal/tenants/{id}/usage` | PortalTenants.Usage | platform-onboarding.read | Angular | TenantDirectoryService → companies, details or usage |

### Public (3)

Duplicate 1 · Angular + MVC 2

| Method and route | ASP.NET action | Access metadata | Consumer state | Source evidence |
| --- | --- | --- | --- | --- |
| `GET /api/subscription/plans/comparison` | SubscriptionPlans.Comparison | Public marker | Duplicate | Both plan routes call GetPublicPlansAsync. Angular compares the loaded plans locally. |
| `GET /api/subscription/plans/public` | SubscriptionPlans.Public | Public marker | Angular + MVC | PublicSubscriptionService and MVC HomeController → published plans |
| `POST /api/subscription/quotes/submit` | QuoteRequests.Submit | Public marker | Angular + MVC | PublicSubscriptionService and MVC HomeController → submit quote |

### Internal ERP (1)

ERP · gated 1

| Method and route | ASP.NET action | Access metadata | Consumer state | Source evidence |
| --- | --- | --- | --- | --- |
| `GET /internal/erp-subscription-access/{identitySubscriptionId}` | InternalErpSubscriptionAccess.Get | Service identity | ERP · gated | ErpPlanAccess.CheckAsync → requires enabled ERP plan access, HTTPS upstream and resource map |

### Service-protected legacy (130)

MVC 78 · No caller identified 34 · Workflow controlled 6 · Portal equivalent 7 · Client method only 2 · Business contract pending 2 · Retired behavior 1

| Method and route | ASP.NET action | Access metadata | Consumer state | Source evidence |
| --- | --- | --- | --- | --- |
| `GET /api/subscription/add-ons` | AddOns.GetMany | Service identity | MVC | AdminController.Resource → add-ons registry |
| `POST /api/subscription/add-ons` | AddOns.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/add-ons` | AddOns.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/add-ons/{id}` | AddOns.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/add-ons/{id}` | AddOns.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/add-ons/select` | AddOns.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/audit` | SubscriptionAudit.GetMany | Service identity | MVC | AdminController.Resource → audit registry |
| `GET /api/subscription/audit/{id}` | SubscriptionAudit.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/audit/select` | SubscriptionAudit.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/coupons` | Coupons.GetMany | Service identity | MVC | AdminController.Resource → coupons registry |
| `POST /api/subscription/coupons` | Coupons.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/coupons` | Coupons.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/coupons/{id}` | Coupons.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/coupons/{id}` | Coupons.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/coupons/select` | Coupons.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/invoices` | Invoices.GetMany | Service identity | MVC | AdminController.Resource → invoices registry |
| `GET /api/subscription/invoices/{id}` | Invoices.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/invoices/select` | Invoices.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/payments` | Payments.GetMany | Service identity | MVC | AdminController.Resource → payments registry |
| `GET /api/subscription/payments/{id}` | Payments.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/payments/select` | Payments.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/plan-features` | PlanFeatures.GetMany | Service identity | MVC | AdminController.Resource → plan-features registry |
| `POST /api/subscription/plan-features` | PlanFeatures.Add | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `PUT /api/subscription/plan-features` | PlanFeatures.Update | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `DELETE /api/subscription/plan-features/{id}` | PlanFeatures.Remove | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `GET /api/subscription/plan-features/{id}` | PlanFeatures.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/plan-features/select` | PlanFeatures.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/plans` | SubscriptionPlans.GetMany | Service identity | MVC | AdminController.Resource → plans registry |
| `POST /api/subscription/plans` | SubscriptionPlans.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/plans` | SubscriptionPlans.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/plans/{id}` | SubscriptionPlans.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/plans/{id}` | SubscriptionPlans.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/plans/select` | SubscriptionPlans.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/product-editions` | ProductEditions.GetMany | Service identity | MVC | AdminController.Resource → product-editions registry |
| `POST /api/subscription/product-editions` | ProductEditions.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/product-editions` | ProductEditions.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/product-editions/{id}` | ProductEditions.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-editions/{id}` | ProductEditions.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-editions/select` | ProductEditions.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/product-features` | ProductFeatures.GetMany | Service identity | MVC | AdminController.Resource → product-features registry |
| `POST /api/subscription/product-features` | ProductFeatures.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/product-features` | ProductFeatures.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/product-features/{id}` | ProductFeatures.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-features/{id}` | ProductFeatures.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-features/select` | ProductFeatures.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/product-modules` | ProductModules.GetMany | Service identity | MVC | AdminController.Resource → product-modules registry |
| `POST /api/subscription/product-modules` | ProductModules.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/product-modules` | ProductModules.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/product-modules/{id}` | ProductModules.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-modules/{id}` | ProductModules.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/product-modules/select` | ProductModules.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/products` | Products.GetMany | Service identity | MVC | AdminController.Resource → products registry |
| `POST /api/subscription/products` | Products.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/products` | Products.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/products/{id}` | Products.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/products/{id}` | Products.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `POST /api/subscription/products/{id}/archive` | Products.Archive | Service identity | MVC | AdminController.RunAction → product registry |
| `POST /api/subscription/products/{id}/publish` | Products.Publish | Service identity | MVC | AdminController.RunAction → product registry |
| `GET /api/subscription/products/select` | Products.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/quotes` | QuoteRequests.GetMany | Service identity | MVC | AdminController.Resource → quotes registry |
| `POST /api/subscription/quotes` | QuoteRequests.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/quotes` | QuoteRequests.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/quotes/{id}` | QuoteRequests.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/quotes/{id}` | QuoteRequests.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `POST /api/subscription/quotes/convert` | QuoteRequests.Convert | Service identity | Portal equivalent | Portal review, onboarding and reconciliation call the shared quote services. |
| `GET /api/subscription/quotes/select` | QuoteRequests.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `POST /api/subscription/quotes/status` | QuoteRequests.UpdateStatus | Service identity | Portal equivalent | Portal review, onboarding and reconciliation call the shared quote services. |
| `GET /api/subscription/refunds` | Refunds.GetMany | Service identity | MVC | AdminController.Resource → refunds registry |
| `GET /api/subscription/refunds/{id}` | Refunds.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/refunds/select` | Refunds.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/reports/dashboard` | Reports.Dashboard | Service identity | MVC | AdminController.Index → legacy dashboard |
| `GET /api/subscription/reports/failed-payments` | Reports.FailedPayments | Service identity | MVC | AdminController.Index → legacy dashboard |
| `GET /api/subscription/reports/plan-distribution` | Reports.PlanDistribution | Service identity | MVC | AdminController.Index → legacy dashboard |
| `GET /api/subscription/reports/revenue` | Reports.Revenue | Service identity | Client method only | GetRevenueAsync has no MVC action caller. Revenue semantics and bounds need review. |
| `GET /api/subscription/reports/tenant-usage` | Reports.TenantUsage | Service identity | MVC | AdminController.Index → legacy dashboard |
| `GET /api/subscription/subscriptions` | Subscriptions.GetMany | Service identity | MVC | AdminController.Resource → subscriptions registry |
| `POST /api/subscription/subscriptions` | Subscriptions.Add | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `PUT /api/subscription/subscriptions` | Subscriptions.Update | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `DELETE /api/subscription/subscriptions/{id}` | Subscriptions.Remove | Service identity | Workflow controlled | Legacy route remains registered. Use the corresponding typed portal workflow and domain rules. |
| `GET /api/subscription/subscriptions/{id}` | Subscriptions.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `POST /api/subscription/subscriptions/activate` | SubscriptionLifecycle.Activate | Service identity | Portal equivalent | Portal subscription commands call the same lifecycle service. Legacy method has no identified client. |
| `POST /api/subscription/subscriptions/cancel` | SubscriptionLifecycle.Cancel | Service identity | Portal equivalent | Portal subscription commands call the same lifecycle service. Legacy method has no identified client. |
| `POST /api/subscription/subscriptions/downgrade` | SubscriptionLifecycle.Downgrade | Service identity | Business contract pending | Pricing and entitlement transition returns a conflict. |
| `POST /api/subscription/subscriptions/renew` | SubscriptionLifecycle.Renew | Service identity | Portal equivalent | Portal subscription commands call the same lifecycle service. Legacy method has no identified client. |
| `GET /api/subscription/subscriptions/select` | Subscriptions.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `POST /api/subscription/subscriptions/start-trial` | SubscriptionLifecycle.StartTrial | Service identity | No caller identified | Service command for eligible existing tenants. MVC trial intake uses tenants/register. |
| `POST /api/subscription/subscriptions/suspend` | SubscriptionLifecycle.Suspend | Service identity | Portal equivalent | Portal subscription commands call the same lifecycle service. Legacy method has no identified client. |
| `POST /api/subscription/subscriptions/upgrade` | SubscriptionLifecycle.Upgrade | Service identity | Business contract pending | Pricing and entitlement transition returns a conflict. |
| `GET /api/subscription/tenant-domains` | TenantDomains.GetMany | Service identity | MVC | AdminController.Resource → tenant-domains registry |
| `POST /api/subscription/tenant-domains` | TenantDomains.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/tenant-domains` | TenantDomains.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/tenant-domains/{id}` | TenantDomains.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/tenant-domains/{id}` | TenantDomains.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/tenant-domains/select` | TenantDomains.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/tenant-provisioning` | TenantProvisioning.GetMany | Service identity | MVC | AdminController.Resource → tenant-provisioning registry |
| `POST /api/subscription/tenant-provisioning` | TenantProvisioning.Add | Service identity | No caller identified | Retained service-only for compatibility. Review removal after consumer confirmation. |
| `PUT /api/subscription/tenant-provisioning` | TenantProvisioning.Update | Service identity | No caller identified | Retained service-only for compatibility. Review removal after consumer confirmation. |
| `DELETE /api/subscription/tenant-provisioning/{id}` | TenantProvisioning.Remove | Service identity | No caller identified | Retained service-only for compatibility. Review removal after consumer confirmation. |
| `GET /api/subscription/tenant-provisioning/{id}` | TenantProvisioning.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `GET /api/subscription/tenant-provisioning/progress/{tenantId}` | TenantProvisioning.Progress | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `POST /api/subscription/tenant-provisioning/retry/{stepId}` | TenantProvisioning.Retry | Service identity | Retired behavior | Returns 410 with the registration recovery path. Step data is preserved. |
| `GET /api/subscription/tenant-provisioning/select` | TenantProvisioning.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/tenant-registration/{registrationId}` | TenantRegistration.Status | Service identity | MVC | TenantRegistrationController → TenantRegistrationClient, shared onboarding service |
| `POST /api/subscription/tenant-registration/direct` | TenantRegistration.Register | Service identity | MVC | TenantRegistrationController → TenantRegistrationClient, shared onboarding service |
| `GET /api/subscription/tenant-registration/plans` | TenantRegistration.Plans | Service identity | MVC | TenantRegistrationController → TenantRegistrationClient, shared onboarding service |
| `GET /api/subscription/tenants` | Tenants.GetMany | Service identity | MVC | AdminController.Resource → tenants registry |
| `POST /api/subscription/tenants` | Tenants.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/tenants` | Tenants.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/tenants/{id}` | Tenants.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/tenants/{id}` | Tenants.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `POST /api/subscription/tenants/register` | Tenants.Register | Service identity | MVC | HomeController.StartTrial → local trial intake without linked ERP provisioning |
| `GET /api/subscription/tenants/select` | Tenants.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `POST /api/subscription/tenants/validate-subdomain` | Tenants.ValidateSubdomain | Service identity | Client method only | SubscriptionApiClient method has no MVC action caller |
| `GET /api/subscription/usage` | Usage.GetMany | Service identity | MVC | AdminController.Resource → usage registry |
| `GET /api/subscription/usage-snapshots` | UsageSnapshots.GetMany | Service identity | MVC | AdminController.Resource → usage-snapshots registry |
| `POST /api/subscription/usage-snapshots` | UsageSnapshots.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/usage-snapshots` | UsageSnapshots.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/usage-snapshots/{id}` | UsageSnapshots.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/usage-snapshots/{id}` | UsageSnapshots.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/usage-snapshots/select` | UsageSnapshots.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/usage-violations` | UsageLimitViolations.GetMany | Service identity | MVC | AdminController.Resource → usage-violations registry |
| `POST /api/subscription/usage-violations` | UsageLimitViolations.Add | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `PUT /api/subscription/usage-violations` | UsageLimitViolations.Update | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `DELETE /api/subscription/usage-violations/{id}` | UsageLimitViolations.Remove | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/usage-violations/{id}` | UsageLimitViolations.Detail | Service identity | MVC | AdminController generic edit path, subject to domain validation |
| `GET /api/subscription/usage-violations/select` | UsageLimitViolations.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |
| `GET /api/subscription/usage/{id}` | Usage.Detail | Service identity | No caller identified | Registered service-only action without a direct caller in the reviewed applications. |
| `POST /api/subscription/usage/calculate/{tenantId}` | Usage.Calculate | Service identity | Portal equivalent | Same ERP measurement through Company Details |
| `POST /api/subscription/usage/check-limit` | Usage.CheckLimit | Service identity | No caller identified | Advisory check only. ERP entitlement enforcement uses its internal access snapshot. |
| `GET /api/subscription/usage/select` | Usage.Select | Service identity | No caller identified | Inherited selector. MVC form choices come from its field registry. |

### Sample (1)

Sample 1

| Method and route | ASP.NET action | Access metadata | Consumer state | Source evidence |
| --- | --- | --- | --- | --- |
| `GET /WeatherForecast` | WeatherForecast.Get | None | Sample | Template sample. No SubscriptionAPI workflow depends on it. |

## Main source owners

- [SubscriptionAPI controller sources](../SigmaBackend/SiGma.SubscriptionAPI/Controllers)
- [Portal development and IIS ingress manifest](../SiGmaCustomerPortal/portal-api-routes.cjs)
- [CustomerMVC resource registry](../SigmaBackend/SiGma.CustomerMVC/Services/SubscriptionResourceRegistry.cs)
- [CustomerMVC administration actions](../SigmaBackend/SiGma.CustomerMVC/Controllers/AdminController.cs)
- [ERP plan-access consumer](../SigmaBackend/SiGma.ServerAPI/Authorization/ErpPlanAccess.cs)
- [ERP plan access and cutover contract](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md)
- [Subscription finance viewer contract](SUBSCRIPTION_FINANCE_VIEW_CONTRACT_FREEZE.md)
- [Onboarding resume reconciliation](SUBSCRIPTION_ONBOARDING_RESUME_ROUTE_FINAL_RECONCILIATION.md)
