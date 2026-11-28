# SubscriptionAPI Endpoint and Entitlement Audit

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Scope | Source audit of business HTTP routes, application consumers, catalogue configuration and ERP subscription enforcement |

## Findings

1. The Angular Customer Portal wires all 44 dedicated SubscriptionAPI portal operations and two shared public operations. The 40 SubscriptionAPI ingress patterns expand to those 46 method/path pairs. The remaining ingress rule is login owned by Security. The public comparison UI compares the published-plan response and never calls the separate comparison alias.
2. The combined source inventory contains 177 SubscriptionAPI business method/path pairs after expanding inherited CRUD and read actions and deduplicating the quote POST override. Of these, 44 are portal-only, 83 have a reachable MVC action only, two are shared by both, two appear in MVC client wrappers without a calling action, and 46 have no identified application caller in the inspected scope. The endpoint count includes operations whose services can reject or perform a limited effect. The template weather route, Swagger, workers, and endpoints belonging to other hosts are outside the count.
3. Plan feature and module records describe the commercial catalogue. No identified mapping connects a commercial feature code to operational ERP permission keys, route access, or a tenant capability enforced by ServerAPI. Current ERP grants are assembled from the ERP authorization catalogue, active roles and direct grants with branch scope.
4. Platform suspension, cancellation, expiry and restoration change subscription and tenant state in SubscriptionAPI. The lifecycle service has no integration to update the Security identity registry or linked ERP users. Security code resolution checks its own registry's active flag. ServerAPI resolves the linked active ERP actor and permissions from claims and database records. Current platform status does not by itself stop a new login or block existing ERP sessions. This is a source finding. It was not exercised against a deployed company.
5. Direct onboarding provisions a real company, subscription, Identity administrator and ERP owner for an eligible zero-fee published plan. The legacy MVC public trial form is a separate request path that records a tenant and, when applicable, trial subscription and pending provisioning rows. It does not call the direct Security/ERP provisioning writer. Legacy step retry resets the step to pending and increments the retry count. The expiry worker handles subscription terms and is opt-in. Renewal reminders, usage snapshots and failed-payment retry jobs only log placeholders.

## Configure a module in the current portal

| Step | Source-backed behavior |
|---|---|
| Open Catalogue as Administrator or CatalogueManager | Choose an active draft product. Open Modules and add the module code and name. Core is metadata at this layer. |
| Open the module's Features | Add a feature with a stable code and type. A metered feature needs a usage metric. |
| Open Plans and Plan features | On an unassigned active draft plan, include or exclude that feature or set its integer limit. The server validates the same-product hierarchy and prevents edits on published or assigned plans. |
| Publish the catalogue | Publication requires an active public edition. For public discovery use a public zero-fee plan through the current writer. The public plan response shows up to six active included same-product feature names and excludes Permission features. |
| Give an employee access in ERP | Use the company's ERP role and branch grants. This is the actual operational access procedure today. The module definition and plan inclusion do not grant the corresponding employee access or remove it for a company with a different plan. |

For a future plan-enforced workflow, define stable catalogue-feature-to-ERP-capability mappings and an authoritative active-plan snapshot per company. Gate ServerAPI by both the commercial entitlement and the existing user and branch authorization, then reflect the same effective capability in the Angular menu. Freeze policies for expired, suspended and grace states, multiple subscriptions and existing sessions before rollout. For hard usage caps, enforce atomically at the owning ERP write boundary. A point-in-time advisory count cannot prevent concurrent writes.

## Subscription lifecycle and usage

| Area | Implemented source behavior | Remaining gap |
|---|---|---|
| Onboarding | Eligible published zero-fee terms, protected company and owner creation, durable registration and resume, linked activation | Current deployed portal-to-ERP operating acceptance |
| Operator lifecycle | List, detail and history, suspend, restore eligible suspended current term, cancel immediately, manual renewal of zero-fee terms with expected current term. Start trial exists on a service route. | Paid activation and renewal, upgrades and downgrades, scheduled cancellation, self-service operational trial, customer access enforcement |
| Expiry | Bounded worker calls the domain transition when SubscriptionPlatform:EnableExpirySweep is enabled | Effective deployed worker setting, expiry event-to-ERP access rule |
| Usage | Company details request an ERP observation of active users, vehicles, branches and drivers. Legacy check and calculate use the same reading. When exactly one eligible term owns a matching plan, its limits can be shown. | Write-time cap enforcement, storage measurement, durable automation for snapshots and violations |
| Finance | Portal invoice list and detail show recorded lines, payments and refunds. Protected MVC reads remain. | Issuing invoices, recording verified payment, partial settlement if adopted, refund and ledger reconciliation. Paid rate drafts and legacy add-on/coupon maintenance are not purchase, settlement or ERP access workflows. |

## Endpoint inventory

Each method and suffix is relative to the base path in the first column. A slash alone means the base path. A MVC entry means a controller action and route or registered generic resource can send that request. Its service rules still govern whether the operation succeeds. A wrapper-only entry has an MVC client declaration without an identified action using it. A dash denotes an empty column. No external client or production traffic was inspected.

| Base | Angular Customer Portal | MVC action only | No identified application action | Count |
|---|---|---|---|---:|
| `/api/portal` | `GET /registration-plans`, `GET /tenant-registrations/queue`, `GET /tenant-registrations/{registrationId:guid}`, `POST /tenant-registrations`, `POST /tenant-registrations/{registrationId:guid}/resume` | — | — | 5 |
| `/api/portal/audit` | `GET /` | — | — | 1 |
| `/api/portal/catalogue` | `GET /products`, `GET /products/{id:int:min(1)}`, `GET /products/{id:int:min(1)}/plans`, `POST /products/{id:int:min(1)}/publish`, `POST /products/{id:int:min(1)}/archive`, `POST /products/drafts`, `PUT /products/{id:int:min(1)}/draft`, `GET /products/{id:int:min(1)}/editions/{editionId:int:min(1)}/edit`, `POST /products/{id:int:min(1)}/edition-drafts`, `PUT /products/{id:int:min(1)}/editions/{editionId:int:min(1)}/draft`, `GET /products/{id:int:min(1)}/plans/{planId:int:min(1)}/edit`, `POST /products/{id:int:min(1)}/plan-drafts`, `PUT /products/{id:int:min(1)}/plans/{planId:int:min(1)}/draft` | — | — | 13 |
| `/api/portal/catalogue/products/{productId:int:min(1)}` | `GET /modules/{moduleId:int:min(1)}/edit`, `POST /module-drafts`, `PUT /modules/{moduleId:int:min(1)}/draft`, `GET /modules/{moduleId:int:min(1)}/features`, `GET /modules/{moduleId:int:min(1)}/features/{featureId:int:min(1)}/edit`, `POST /modules/{moduleId:int:min(1)}/feature-drafts`, `PUT /modules/{moduleId:int:min(1)}/features/{featureId:int:min(1)}/draft` | — | — | 7 |
| `/api/portal/catalogue/products/{productId:int:min(1)}/plans/{planId:int:min(1)}/features` | `GET /`, `PUT /{featureId:int:min(1)}` | — | — | 2 |
| `/api/portal/finance/invoices` | `GET /`, `GET /{id:int:min(1)}` | — | — | 2 |
| `/api/portal/operations/overview` | `GET /` | — | — | 1 |
| `/api/portal/quotes` | `GET /`, `GET /{id:int:min(1)}`, `GET /{id:int:min(1)}/history`, `POST /{id:int:min(1)}/review`, `POST /{id:int:min(1)}/onboard`, `POST /{id:int:min(1)}/reconcile` | — | — | 6 |
| `/api/portal/subscriptions` | `GET /`, `GET /{id:int:min(1)}`, `GET /{id:int:min(1)}/history`, `POST /{id:int:min(1)}/commands` | — | — | 4 |
| `/api/portal/tenants` | `GET /`, `GET /{id:int:min(1)}`, `GET /{id:int:min(1)}/usage` | — | — | 3 |
| `/api/subscription/add-ons` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/audit` | — | `GET /` | `GET /{id:int}`, `GET /select` | 3 |
| `/api/subscription/coupons` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/invoices` | — | `GET /` | `GET /{id:int}`, `GET /select` | 3 |
| `/api/subscription/payments` | — | `GET /` | `GET /{id:int}`, `GET /select` | 3 |
| `/api/subscription/plan-features` | — | `GET /` | `GET /{id:int}`, `GET /select`, `POST /`, `PUT /`, `DELETE /{id:int}` | 6 |
| `/api/subscription/plans` | `GET /public` (also MVC) | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /comparison`, `GET /select` | 8 |
| `/api/subscription/product-editions` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/product-features` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/product-modules` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/products` | — | `POST /{id:int}/publish`, `POST /{id:int}/archive`, `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 8 |
| `/api/subscription/quotes` | `POST /submit` (also MVC) | `POST /`, `GET /`, `GET /{id:int}`, `PUT /`, `DELETE /{id:int}` | `POST /status`, `POST /convert`, `GET /select` | 9 |
| `/api/subscription/refunds` | — | `GET /` | `GET /{id:int}`, `GET /select` | 3 |
| `/api/subscription/reports` | — | `GET /dashboard`, `GET /plan-distribution`, `GET /failed-payments`, `GET /tenant-usage` | `GET /revenue` (wrapper only) | 5 |
| `/api/subscription/subscriptions` | — | — | `POST /start-trial`, `POST /activate`, `POST /upgrade`, `POST /downgrade`, `POST /renew`, `POST /cancel`, `POST /suspend` | 7 |
| `/api/subscription/subscriptions` | — | `GET /` | `GET /{id:int}`, `GET /select`, `POST /`, `PUT /`, `DELETE /{id:int}` | 6 |
| `/api/subscription/tenant-domains` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/tenant-provisioning` | — | `POST /retry/{stepId:int}`, `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /progress/{tenantId:int}`, `GET /select` | 8 |
| `/api/subscription/tenant-registration` | — | `GET /plans`, `POST /direct`, `GET /{registrationId:guid}` | — | 3 |
| `/api/subscription/tenants` | — | `POST /register`, `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `POST /validate-subdomain` (wrapper only), `GET /select` | 8 |
| `/api/subscription/usage` | — | `GET /` | `POST /check-limit`, `POST /calculate/{tenantId:int:min(1)}`, `GET /{id:int}`, `GET /select` | 5 |
| `/api/subscription/usage-snapshots` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |
| `/api/subscription/usage-violations` | — | `GET /`, `GET /{id:int}`, `POST /`, `PUT /`, `DELETE /{id:int}` | `GET /select` | 6 |

## Source trace and verification

- Route owners are the controllers under `SigmaBackend/SiGma.SubscriptionAPI/Controllers`. The inherited surfaces are defined in `SubscriptionReadController.cs` and `SubscriptionPlatformControllers.cs`. The route set was matched by HTTP method and canonical sample identifiers against `SiGmaCustomerPortal/portal-api-routes.cjs`. Each subscription ingress pattern matched a route, and no dedicated portal controller action was omitted.
- Portal request owners are the services in Catalogue, TenantRegistration, Quotes, Subscriptions, Finance, Audit and Operations. Legacy use was traced through CustomerMVC Home, Admin and TenantRegistration controllers, their clients and SubscriptionResourceRegistry. No evidence of a separate application client was found under PlatformAdminDashboard's checked directory. The ERP application authenticates through Security and reads current access from ServerAPI. The ERP internal usage endpoint is called by SubscriptionAPI, so it is an outbound dependency.
- Catalogue and scope evidence resides in `CatalogueStructureService.Modules.cs`, `CatalogueStructureService.PlanFeatures.cs`, `SubscriptionPlanService.cs` and `PublicSubscriptionPlans.cs`. Lifecycle evidence resides in `TenantRegistrationService.cs`, `SubscriptionTerms.cs`, `SubscriptionLifecycleService.cs`, `DependencyResolver.cs` and the expiry worker. The enforcement boundary is visible in Security's `SubscriptionCodeResolver.cs` and `IdentityAuthenticationService.cs`, and ERP's `CurrentAccessService.cs`.
- This review reuses the recorded Speed guide, dated administration/code references and pinned Odoo applicability decisions in the catalogue and lifecycle contracts. Those references establish no Sigma commercial enforcement or settlement policy. No screenshots were supplied.
- The verification for this turn was source inspection and a static route-method match. No build, lint, browser, database, deployment, application start or live endpoint calls were used. No application source or configuration changed. No subagent was used.

Suggested documentation commit: `Document subscription endpoint coverage and ERP entitlement boundaries`.
