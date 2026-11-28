# ERP Plan Access and Portal Cutover Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [ERP plan access and Customer Portal cutover](SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md) |

| Area | Source result |
|---|---|
| Commercial term | SubscriptionAPI provides a credential-protected, no-store internal read using the validated ERP Identity subscription ID. A completed registration, a single live Active or Trial term, and an eligible ERP catalogue lineage are required. The read uses the existing UTC-day boundary and fails on ambiguity. The response contains the requested Identity subscription ID and the included commercial module codes. No public ingress entry was added. |
| ERP enforcement | The existing linked-actor gate obtains a decision once per ERP request when enabled. Unknown, expired, suspended or ambiguous terms deny work. Dependency or configuration failure reports 503. The resolved permission resource is checked against the configured module map before the administrator or role bypass. Existing branch checks continue on allowed resources. |
| ERP access presentation | Current access includes blocked plan resources and filters the effective permission keys. The existing Angular route, menu and action evaluators use the same restriction for mapped permission resources. The shared recovery screen distinguishes an invalid company term from a verification outage. User credentials still originate in Security. The policy prevents ERP actions, including those from an already issued token. |
| Operations overview | The existing Administrator overview includes up to 20 plans ranked by recorded Active and Trial subscriptions. Columns are Plan, Active, Trial. The DTO also carries Id as its row key. The view uses the existing overview read, refresh and layout. It displays an empty or error state as appropriate. The bilingual in-app guide and portal README explain the workflow. |

## MVC replacement decisions

| Legacy capability | Decision |
|---|---|
| Plan distribution | Adopted in the typed portal overview. The count query uses the existing subscription population and a bounded grouped projection. Legacy MRR and ARR figures need agreed financial definitions. |
| Catalogue, registration, quote management, lifecycle, usage, audit, status counts and financial history | Use the already documented portal owners. Legacy reports and CRUD routes do not become public dependencies. |
| Recorded failed-payment filters | The portal already shows stored payment outcomes in invoice details. A centralized queue becomes useful when the real settlement and retry workflow has an owner. |
| Add-ons, coupons, tenant domains, editable usage snapshots and violations | The existing data surfaces need an operational sales, domain routing or usage policy before exposure through typed workflows. |
| Legacy trial and provisioning retry | The current MVC public trial records a request without creating an ERP owner, and the generic retry marks a step pending. The replacement continues to use the protected company-registration wizard and durable recovery. A public provisioned trial requires its own policy. |

Discovery, contract freeze, subscription read, shared authorization wiring, overview enhancement and source reconciliation apply. The new report uses the existing overview shape. No screenshot, mapper, financial calculation, database migration or data mutation applies. The entitlement read has no cross-request cache. There is no live SQL timing evidence. Check the execution plan for the onboarding Identity subscription lookup before production traffic and review indexes if it scans at representative volume.

## Verification

| Check | Result |
|---|---|
| SubscriptionAPI and shared backend tests | Focused Platform tests for ERP subscription access, overview, catalogue features and subscription lifecycle passed 21. This exercised the HTTP and relational SQLite contracts. |
| ERP authorization | Six focused ErpPlanAccessTests passed. They cover mapped access with and without the module for a regular user and tenant administrator, rejection of the term, upstream failure, and reuse within one request. An adjacent AgreementsReportPermissionTests run encountered a null HTTP context in the existing fixture before action execution. |
| Portal Angular | Production build passed. Operator entry passed 13 tests. Proxy and IIS policy passed 18 tests. Scoped ESLint passed. |
| ERP Angular | The final `npm run build -- --configuration=development` rerun passed after the last route adjustment and emitted `SiGmaAngularFrontEnd/dist/sigma` (log: `.codex-build/erp-plan-access-angular-verified.log`). The scoped current-access and route-policy run passed 128 cases and had two existing route-policy failures, for quotation and master-agreement access. The new plan restriction case passed. Scoped ESLint passed. |
| Source and rollout | Scoped Git diffs and source files were checked. All eight recipe packets passed the drift check. The standalone portal has no Git root, so its affected files were inspected directly. Target configuration, mapping completeness, TLS, database timing, deployed ERP behavior and MVC traffic switch remain pending. |

Roll out SubscriptionAPI first, then the ERP host and Angular builds. Configure the ERP upstream URL, shared service credential and reviewed resource-to-module map for the target. Verify a company with a mapped module, a company without it, and an existing session after suspension and restoration. Update ingress separately for the MVC cutover. No live browser, application deployment, database commands, commits or delegated agents were used.

Suggested commits: backend `Enforce mapped ERP module access from active subscription plans`, ERP Angular `Respect plan restrictions in current access and navigation`, portal `Show subscription counts by plan in operations overview`, documentation `Record ERP plan access and MVC cutover evidence`.
