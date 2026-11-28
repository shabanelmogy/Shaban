# Sigma Customer Portal Implementation Plan

| Item | Value |
|---|---|
| Status | Blocked |
| Owner verification pending | yes |
| Date | 2026-11-24 |
| Scope | Tier L · PLAN-00 · architecture, phased delivery, verification and coexistence |
| Freeze condition | The owner selected `SiGma.Security` for identity and `SiGma.SubscriptionAPI` for portal operations. Live onboarding still requires an approved platform operator permission, session contract, registration visibility policy and portal route exposure. |
| Canonical versions | Master 1.32 · UI 1.105 · Backend 0.85 |
| Planning evidence | Recipe drift check passed for PLAN-00 and all six numbered implementation phases plus Phase 0. Application builds, tests and runtime checks are pending future implementation. |

## Goal and scope

The [platform backend evolution plan](SUBSCRIPTION_PLATFORM_MAINTENANCE_EVOLUTION_PLAN.md) owns the cross-service refactor, the existing controller and service inventory, and the lifecycle, billing, jobs and audit dependencies for later portal releases.

Create `SiGmaCustomerPortal` next to `SiGmaAngularFrontEnd` and run it alongside `SiGma.CustomerMVC`. Match the existing Angular project's folder structure and conventions. Make administrative onboarding the first usable release. A platform operator creates a company and its first administrator, sees whether it is active, and recovers an interrupted registration from a stable reference. The team keeps its existing MVC entry point during the pilot.

The first release covers the platform operator shell, direct registration, registration status, resume, and an Arabic and English in-app guide. A later release may add operational tenant and subscription screens and a redesigned public landing journey for plans and quote requests. Self-service sign-up, invitations, payments, issuing invoices, separate company databases, and broad ERP refactoring are outside the first release. Customer account self-service requires its own scope and access contract.

## Existing-state inventory and reference evidence

Source paths in this document are relative to the Sigma workspace unless indicated otherwise.

| Concern | Current owner and behavior | Consequence for the new portal |
|---|---|---|
| Angular baseline | `SiGmaAngularFrontEnd/package.json` and `.nvmrc` establish Angular 21.2, PrimeNG 21.1 and Node 22. `src/app/app.config.ts` configures PrimeNG, routing, translation, HTTP interceptors and session bootstrap. | Match the baseline and project structure. Select platform-specific providers independently. |
| Angular screen ownership | `SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner` contains route, model, service, list and detail owners. `src/app/modules/shared/components` contains step form, form section and validation summary. `src/app/modules/i18n/vocabs/{ar,en}.ts` holds the language dictionaries. | UI shape 03 for onboarding. Use the shared step-form contract, with a separate read-only registration detail page. Audit source dependencies before using shared components in a second build. Some shared files have existing working-tree changes. |
| Current portal | `SigmaBackend/SiGma.CustomerMVC` supplies the public landing page, a local platform admin login, generic resource forms, and a dedicated direct-registration journey. `Views/TenantRegistration/Result.cshtml` exposes technical IDs prominently and offers resume. | Preserve the MVC routes. Give the new client typed requests, explicit results and an operator-focused status page. |
| Domain writers | `SigmaBackend/SiGma.SubscriptionAPI/Services/TenantRegistrationService.cs` owns the registration record, request fingerprint, lease, tenant, subscription and provisioning state. It calls Security for identity and ServerAPI for the ERP owner and links them before final activation. | Both portals use this writer. The new portal has no tenant database and implements no parallel provisioning flow. |
| Backend contracts | `SiGma.ViewModels/ViewModels/SubscriptionPlatform/Onboarding` in the backend repository defines the direct-registration request and result. `SiGma.SubscriptionAPI/Controllers/TenantRegistrationController.cs` protects the service-to-service create and status actions. | Preserve the request ID, the business validation, the result envelope and service boundary. Source confirms one summary status and safe message per registration. |
| Authorization | MVC `AccountController.cs` issues a local `SubscriptionAdmin` cookie. The `SiGma.Security` token service already issues JWTs and tenant/ERP claims where applicable. The SubscriptionAPI startup has authorization middleware and the typed internal registration route uses a service filter. | Extend Security with the scoped platform operator contract and configure validation and route policies in SubscriptionAPI. Existing tenant users and service calls retain their separate access rules. |
| Public plans and leads | MVC `Views/Home/Index.cshtml` includes hardcoded fallback prices. `HomeController.cs` submits quotes and trial requests through older APIs. The public trial path saves provisioning records and differs from direct registration. | Use real plan data and explicit unavailable and empty states when the public site is built. Preserve the distinction between a lead or trial request and an active company. |
| Reports and financial rules | MVC Admin reads platform summary and reporting data. Direct registration uses the published plan and existing billing-period logic in `SubscriptionAPI`. | No calculation, billing, payment or report changes in the first release. Later dashboards must consume verified definitions and existing report owners. |
| Deployment | `SigmaBackend/SiGma.slnLaunch` starts Security, ServerAPI, SubscriptionAPI and MVC. | Run the sibling Angular dev server alongside this existing profile. Publish the Angular bundle separately and route the approved portal calls to existing .NET applications. |

Speed evidence was reviewed at the guide, original-explanation catalog, and dated sidebar and workflow index levels. No matching platform operator subscription onboarding workflow was found. The local Odoo 19 rental reference was checked for applicability and covers rental and fleet workflows outside this scope. The frozen `SUBSCRIPTION_TENANT_DIRECT_REGISTRATION_CONTRACT_FREEZE.md`, its source acceptance update, and current source take precedence for this journey. No screenshots or new business rules were supplied.

## Architecture and option decision

| Option | Operational and delivery trade-offs | Decision |
|---|---|---|
| Independent Angular portal integrated with the existing SubscriptionAPI and Security projects | Separate frontend release and pilot access. Reuses the existing domain and identity owners. Adds portal-specific route mappings and authorization to those applications. | Selected by the owner. |
| Add portal screens inside the existing ERP Angular app | Fewer frontend deployables. Binds platform operator entry and release ownership to a tenant ERP app and shell. | Feasible with a different product boundary. |
| Independent Next.js portal | Strong fit for a content-led marketing site. Adds a React stack and different component, translation and routing conventions. | Reconsider for a standalone marketing site if its requirements justify it. |

The Angular app is deployed independently. Its HTTPS origin serves static assets and proxies only the approved portal endpoints to `SiGma.SubscriptionAPI` and the approved portal login/session endpoints to `SiGma.Security`. The browser uses one portal origin. In development, the Angular proxy mirrors those route groups. SubscriptionAPI validates the platform operator identity and calls its registered services in process. It continues to coordinate the existing internal identity calls to Security and ERP calls to ServerAPI. The MVC keeps its own origin and current service-protected access. The ingress must keep raw API origins private to approved callers and limit the portal to an explicit route and method allowlist. Keep internal provisioning, general legacy CRUD and Swagger behind their established access boundary.

```text
SiGmaCustomerPortal/
  angular.json, package.json, package-lock.json, .nvmrc
  src/
    main.ts
    styles.scss
    assets/
    environments/
    app/
      app.config.ts
      app.routes.ts
      app.theme.ts
      layout/
      pages/
      modules/
        auth/
        errors/
        i18n/vocabs/
        shared/components/
        shared/interceptores/
        shared/service/
        UserGuide/
        TenantRegistration/
          tenant-registration.routes.ts
          components/create/
          components/details/
          models/
          services/
        Tenants/                 # Later operational release
        Subscriptions/          # Later operational release
```

Use standalone components, lazy feature routes, typed reactive forms, current PrimeNG theme tokens, bilingual vocabulary files and the existing visual and accessibility conventions. Keep the established root folders and feature composition. A dependency audit will choose between reuse through a stable importable owner and a scoped extraction of portable components. ERP session, branch and permission dependencies stay with the ERP application. The portal deployment supplies document fallback for frontend paths and preserves API 404 responses. The existing ERP hash routing remains a deployment detail of that application. Public routes may prerender stable content when they are added. Protected or user-specific payloads stay out of prerender and service-worker caches.

## Experience and visual acceptance

The protected landing page gives platform operators two clear tasks. Start a new registration or open an existing registration by reference. The first release uses these actions and delivery status to give the shell purpose without relying on unverified KPIs.

Keep the Sigma theme and spacing conventions with a dedicated, quieter portal shell. The step form uses one scroll owner, clear step names, a reachable action footer and a review summary. Next and forward step links validate by the same gate. Backward navigation preserves input. Submit checks the entire form. On a narrow screen the form becomes a single column and preserves access to errors and the primary action. The result header puts the status, company name and next action first. Company and administrator details sit below it, with an expandable technical section. A copied registration reference is suitable for follow-up through authorized portal routes.

Adopt `app-step-form`, `app-form-section` and `app-form-validation-summary` through the approved shared-component boundary. Use existing feedback and focus conventions. Show all important states with text and accessible names. English, Arabic, RTL, keyboard, light and dark layouts are acceptance cases.

## Proposed target contracts

| Contract | Owner | Rules and evidence |
|---|---|---|
| Entry routes | Angular `TenantRegistration` | `/admin/tenants/new` for a new request, `/admin/tenant-registrations/:registrationId` for registration details, and `/admin/tenants/new?registrationId=…` to resume. Keep ID spelling and route ownership consistent throughout. The future `/admin/tenants/:tenantId` is a company record view with a distinct key. |
| Step 1 · Company and plan | Angular form and SubscriptionAPI | Required company name, company subdomain and active published plan. Optional commercial name. Use the same subdomain format as the API. The backend decides uniqueness. Show an empty/unavailable plans state and maintain the existing billing-duration rule. Unsupported custom periods cannot be silently substituted. |
| Step 2 · First company admin | Angular form and SubscriptionAPI | Required full name, email, username, password and confirmation. Optional phone. Validate fields before advancing and direct focus to the first invalid control. Use a password field and preserve server validation. |
| Step 3 · Review | Angular form | One parent form and one final submit. Show company, address, selected plan and admin identity summary. Offer edit links to the owning step. Suppress duplicate clicks and clear password fields when resuming or after an unsuccessful attempt. Never include passwords in route data, persisted drafts, logs or the status payload. |
| Registration and result | `SiGma.SubscriptionAPI` | Proposed operations are GET `/api/portal/registration-plans`, POST `/api/portal/tenant-registrations`, and GET `/api/portal/tenant-registrations/{registrationId}`. The handlers call `ISubscriptionPlanService.GetPublicPlansAsync`, `ITenantRegistrationService.RegisterAsync` and `ITenantRegistrationService.StatusAsync` directly. Reuse the existing request and result contracts and keep one registration ID per intent. The MVC continues to use POST `/api/subscription/tenant-registration/direct` and GET `/api/subscription/tenant-registration/{registrationId}` through their existing service filter. |
| Result presentation | Angular details and SubscriptionAPI | Show company, subdomain, plan, subscription code, admin username and email, and primary status. Resolve plan name from a trusted source, with a fallback to the returned plan ID for an unavailable or retired plan. Group registration, tenant, platform subscription, identity subscription and ERP user IDs under technical details. The subscription code and IDs are independent fields. |
| State and recovery | SubscriptionAPI | Active with `IsActive` presents the success summary and a create-another action. A link to the company view becomes available when the operational tenant detail is shipped. Pending or in-progress shows refresh. Failed shows the safe error and optional resume. A successful HTTP response to GET means the status was read. A write success requires the business result and active entity. Put the non-secret registration reference in the authorized route when sending the first write, so refresh and connection loss preserve it. A timeout triggers status lookup with the same ID before another write. A confirmed not-found result allows the operator to re-enter the request under that same ID, without replaying the password automatically. A conflicting fingerprint keeps the original request and explains the mismatch. Missing status explains a not-found result. Individual backend step progress requires an additional read contract. |
| Validation, errors and loading | Angular · SubscriptionAPI | One visible activity state for each request. Distinguish form rejection, unauthorized access, forbidden access, not found, conflict, and upstream unavailability. Show field feedback where supplied. Send a stable, safe error category and correlation ID for operations support. Keep user input in the current form as appropriate and exclude secrets from diagnostics. |
| Session and endpoint access | `SiGma.Security` · `SiGma.SubscriptionAPI` | Security owns individual platform identities, role grants, login, session issuance, renewal and revoke. Freeze a portal-scoped credential, transport and lifetime contract. SubscriptionAPI verifies the credential and requires the platform operation permission plus visibility where applicable. A cookie-based transport requires same-origin antiforgery protection for writes. Apply rate limits and audit the approved portal auth endpoints through the owning service. Record the authorized actor and registration ID for create and resume with the approved audit sink. Internal provisioning credentials remain between services. |
| Persistence and billing | SubscriptionAPI · Security · ServerAPI | Keep current registration, identity and ERP writer contracts. Same registration ID, fingerprint and lease semantics across retries. No new database, data migration or pricing logic is planned for onboarding. A later auth or audit change with schema impact has its own review and migration. |

## Logic ambiguity and decision review

| Decision | Status | Evidence and proposed resolution | Blocks |
|---|---|---|---|
| Portal structure | Confirmed | Owner requested the same structure as the existing Angular project and a sibling application. Exact project names are proposed. | None |
| Administrative activation and resume | Confirmed | Existing direct-registration freeze and current writers define activation and resume. Keep existing business semantics. | None |
| Platform operator identity owner | Confirmed | Owner selected `SiGma.Security`. Reuse its identity and token/session infrastructure under an explicit portal policy. | None |
| Platform operator grant and session | Missing | Freeze the platform permission and its grant/revoke owner. Define allowed issuer, audience or session binding, lifetime, renewal, and validation rules. Preserve existing ERP consumers and reject use of ordinary tenant accounts for portal administration. | Live portal access |
| Portal exposure and hosting | Uncertain | Confirm the ingress target and demonstrate that only explicitly approved route/method pairs reach the existing services from the portal origin. | Live portal deployment |
| Who can view or resume a registration | Missing | Decide whether the operator role sees all registrations or only allowed registrations by assignment. Confirm consistent server-side enforcement and existing record impact. | Protected status and resume |
| Progress depth | Derived for first release | Use persisted summary status and safe messages. Precise stage names and stage timings require a richer contract and can be assessed after operator feedback. | Rich progress only |
| Existing shared component portability | Uncertain | Audit step-form, PrimeNG preset, translations, layout, loading and error owners for ERP-only dependencies and pending user changes. Reuse through a reviewed boundary. | Selection of reuse mechanism |
| Public trial behavior and cutover | Missing for later release | Confirm whether the CTA captures a request for staff follow-up or creates a self-service company. Approve routing switch and operations owner separately. | Public trial and public cutover only |

## Impact map and gap decisions

| Area | Decision | Impact and compatibility |
|---|---|---|
| Existing MVC | Keep | Existing users and URLs stay usable. A navigation link is optional only after readiness. |
| Direct onboarding domain and protected upstream routes | Keep | One writer, one request ID and one record per intent across both clients. Status and activation semantics remain intact. |
| Portal shell, browser API and platform session | Create and extend | Create the Angular shell on its own origin. Extend SubscriptionAPI with typed portal operations and Security with the portal identity/session contract. Preserve the current contracts consumed by MVC and ERP. |
| Shared Angular components and tokens | Extend when justified | Reuse portable owners. If extraction is selected, validate both consumers, keep existing module behavior and review the diffs independently. |
| Operator journey | Replace in the new portal | Typed step form and dedicated result replace the flat form and identifier-first result for the pilot path. |
| Operational tenant and subscription administration | Extend later | Start with read-only grid and details. Add a write or lifecycle action only after its states, permissions and error behavior are frozen. |
| Public landing and quotes | Replace in a later slice | Build localized public pages and real plan states. Ship quote requests once the lead recipient and delivery evidence are defined. Public trial and purchase keep separate business ownership. |

## Dependency-ordered implementation plan

Each slice has a separate completion gate. Execution is a later request under Sigma permissions.

| Slice | Work and intended file owners | Depends on | Phase and acceptance |
|---|---|---|---|
| 0 · Discovery and contract freeze | Map Angular, SubscriptionAPI and Security routes and access policies. Define platform role grants, session validation and revoke behavior, per-registration visibility, and the public ingress allowlist. Pin the frontend baseline and capture the existing MVC success and resume behavior. | Owner decisions for live protected operations. | PHASE-00 and 01. Accepted role matrix, contract mapping, exposure rules and baseline. |
| 1 · Foundation | Create the sibling Angular workspace. Configure layout, language, theme, local proxy and static hosting fallback. Reuse the existing .NET launch profile and document Angular startup. Wire the portal only to the agreed Security session endpoints and SubscriptionAPI portal routes. | Structure and a stubbed boundary can start independently. Live session requires slice 0. | PHASE-05. New and existing URLs coexist. Scoped builds and route smoke checks. |
| 2 · Direct registration | Add matching typed models, the Angular registration client, policy-protected portal operations in SubscriptionAPI, and platform identity support in Security. Build the three-step form and guard concurrent submission. Reuse the existing registration orchestrator. Verify safe error categories, password handling, correlation and attributable audit. | Slices 0 and 1. | PHASE-01, 03, 04 and 05. Valid flow creates one entity set and reaches Active. Rejected operations reach the right user feedback. |
| 3 · Details and recovery | Add registration detail components, status service method, resume on same ID, read-only company and admin summaries, technical IDs and bilingual operational guide. Use real status outcomes after timeouts and validate route deep links. | Slice 2. | PHASE-03, 04, 05 and 06. A controlled partial failure can be resumed without duplicate tenant, subscription, identity or ERP user. |
| 4 · Parallel pilot | Enable a bounded operator group on the new origin in a verified dev/test environment. Compare the user-visible state and persisted record consistency with MVC. Practice reverting entry traffic and retrieving a registration by ID. Publish support notes and confirm ownership of pilot access. | Slices 0–3 and explicit runtime authorization. | PHASE-05 and 06. Accepted test evidence and operator journey. |
| 5 · Operational screens | Inventory current admin resources by workflow. Deliver a tenant list and detail first with typed read contracts, filters, paged counts and defined visibility. Add subscription views next. Freeze each lifecycle write independently. | Pilot acceptance and scoped permission/read contract. | PHASE-01, 02, 03 and 04 where warranted. Real-data behavior reconciled per screen. |
| 6 · Public site and cutover decision | Build bilingual landing, plan comparison and quote capture, plus shareable public routes as needed. Verify accessible mobile layout and plan-data fallback. Treat trial flow as a separate owner decision. Decide whether and when to move entry traffic, and whether to retain or retire MVC after coverage reconciliation. | Public contracts and separate approval for deployment or traffic changes. | PHASE-01, 03, 05 and 06. Verified public journey, readiness, and rollback drill. |

### Initial file ownership

| Proposed area | Responsibility |
|---|---|
| `SiGmaCustomerPortal/src/app/layout` and `app.routes.ts` | Portal navigation, protected shell, route boundaries and route loading. |
| `SiGmaCustomerPortal/src/app/modules/TenantRegistration/models` and `services` | Typed request, status and plan contracts. One client maps the three portal operations. |
| `SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/{create,details}` | Parent form, step composition, submit orchestration, registration summary and resume routing. |
| `SiGmaCustomerPortal/src/app/modules/{auth,i18n,UserGuide}` | Portal session client, language vocabularies and onboarding guide. |
| `SigmaBackend/SiGma.SubscriptionAPI/Program.cs`, `Controllers/PortalTenantRegistrationController.cs` and `Authorization/` | Configure the scoped authentication and authorization policy, expose typed portal operations, and call the existing services in process. Retain the current service-protected registration routes. |
| `SigmaBackend/SiGma.Security/Controllers`, `Authorization`, `Services` and `Extensions` | Own the portal login/session, role grant and token or session issuance. Reuse the identity infrastructure and preserve tenant administrator provisioning through the existing internal routes. Select exact auth owners and files during contract freeze. |
| `SigmaBackend/SiGma.slnLaunch` and portal startup documentation | Use the existing backend profile and document Angular startup with the local portal proxy. |

## Compatibility, environments and rollback

Keep separate portal and MVC URLs and isolate portal session state. Use verified development/test targets for the existing SubscriptionAPI and Security services during pilot. Publish the Angular assets and the narrowly routed portal entry independently. Both clients use the same registration orchestrator. Operators start each real registration from one portal and carry the same ID into any authorized status lookup or resume. Compare writes with distinct controlled onboarding cases. Deploy additive API and Security changes first, then Angular and the portal ingress configuration. Pause the new entry independently if pilot acceptance fails.

The first release has no proposed backfill or data migration. Confirm the existing schemas and accepted onboarding migrations at the pilot target before operations. If the new portal is disabled, direct operators back to the MVC entry point and reconcile unfinished requests by registration ID. Successfully activated records remain in their owning stores. Changes to routing, deployment, databases or data cleanup follow the separately applicable authorization.

## Verification matrix and release gates

| Risk | Scoped verification planned | Release evidence |
|---|---|---|
| Permissions and secret handling | Cover anonymous, wrong role, tenant administrator, valid platform operator and allowed registration scope. Verify invalid and expired portal credentials, renewal and revoke behavior, and antiforgery rejection if cookie transport is selected. Assert the portal origin cannot reach legacy CRUD, Swagger or internal provisioning routes. Check no-store and diagnostic handling for credentials. | Security, SubscriptionAPI and browser permission results, plus approved ingress and policy tables. |
| Correct onboarding | Cover required and optional fields, incompatible or unavailable plans, valid publish state, duplicate address and failed upstream operations. Verify successful activation and link consistency in the approved test environment. | Tenant, platform subscription, identity subscription and ERP record reconcile for the controlled case. |
| Interruption and state | Cover repeated clicks, two requests with the same registration ID, modified fingerprint, timeout after upstream success, missing registration and retry after partial failure. Assert lookup-before-retry and stable IDs. | One entity set per original request and correct display of resulting status. |
| UX and accessibility | Check focus and keyboard navigation, step validation, full-page and inline loading ownership, deep links, translations, dark and light themes, RTL and mobile. | Operator can create, understand the result and resume without guessing the next action. |
| Build and integration | Run the scoped Angular build, affected Angular specs and changed-file lint, then scoped `SiGma.SubscriptionAPI` and `SiGma.Security` builds and affected tests. Verify existing MVC registration and Security client contracts if affected. Browser checks require explicit authorization. | Record commands, targets, counts, outcomes and remaining owner checks. |
| Pilot and rollback | Confirm both portals can open independently, status agrees, a controlled activation can be verified, and disabling new traffic does not remove records. Review application logs using correlation IDs and record timing observations before setting performance targets. | Signed-off pilot, documented support path and tested rollback procedure. |

## Handoff

The backend location and identity owner are confirmed. The first write-enabled slice depends on the platform operator grant and session contract, registration visibility and verified route exposure. The structure and read-only shell can be planned independently. This round changes the plan only. Application builds, tests, browser checks and deployment remain implementation or release evidence. No agents were delegated. The existing Angular shared changes belong to their current owners.

