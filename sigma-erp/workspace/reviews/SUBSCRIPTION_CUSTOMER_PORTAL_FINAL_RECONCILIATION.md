# Sigma Customer Portal Public and Onboarding Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Public catalogue and quotes, platform session and direct tenant onboarding, incremental backend refactor |
| Date | 2026-11-25 |

## Reconciled implementation

| Concern | Owning contract and source | Implementation and evidence |
|---|---|---|
| Public product surface | Public portal freeze; existing public plan and quote actions | Independent Angular 21 workspace using the current Sigma folder conventions and PrimeNG base preset. Responsive hero photo, light/dark, bilingual content, published plans, typed quote form and server-issued reference. |
| Authenticated onboarding | UI shape 03, UI12 and operator contract | Three gated steps within one typed form, portal shared step header, read-only registration result and same-ID resume, in-app bilingual guide at /admin/guide. The sibling ERP stepper depends on its local ngx-translate setup, so this portal owns a standalone step header with the same navigation contract. Cross-project extraction and visual equivalence remain open. |
| Browser routing | UI1, UI26 and operator contract | Lazy customer and operator routes, protected shell, session-only interceptor for portal endpoints, dedicated login, and exact local proxy mapping. Existing MVC internal routes are outside the browser proxy. |
| Tenant and administrator | Accepted direct-registration service contract | The portal controller reuses ITenantRegistrationService. Status and resume retain the existing writer, fingerprint and lease. Status has an additive nullable plan name read from the catalog. Detail and resume preserve identity, ERP and platform identifiers as separate values. |
| Authorization | Operator contract | Security rechecks the explicitly configured individual Identity ID, non-tenant scope, stamp and lockout. SubscriptionAPI applies read, create and resume policies to every protected endpoint and calls the existing Security authority server-to-server. Only the approved scope is returned by the validation endpoint. Operator and registration IDs correlate writes in structured logs. |
| Refactor | Backend organization and compatibility | Centralized existing JWT validation parameters in Security. Separated lifecycle, billing, payment, and quote controllers and services by owner in SubscriptionAPI. Scoped source comparison preserves their routes and method bodies except for quote estimated-price arithmetic using decimal coefficients to avoid integer overflow. Adjusted the affected projects' PKCS package resolution to 10.0.13. |
| Database and finance | Existing direct-registration contract | No DB schema change or migration in this slice. Existing billing, settlement, subscription lifecycle and usage operations remain outside the new portal workflow. |

The public site uses the accepted landing feature contract rather than an ERP editor shell. Reference work used the existing Speed guide/code index and scoped Odoo applicability check from the review. This round had no new screenshots or relevant reference portal cycle. Source paths and hosting setup are in the sibling portal README. The workspace's existing Angular ERP folders and MVC host were retained. No agents were delegated.

## Verification and next scope

The project build, focused Angular and .NET tests, proxy tests, lint and the recipe drift check were executed. The scoped .NET test project includes in-memory HTTP policy tests and an in-memory quote calculation test. Test hosts do not contact configured Sigma services or databases. An initial .NET build hit output locks from a running SubscriptionAPI instance. Subsequent verification used distinct artifacts directories.

Runtime review still needs an approved end-to-end environment with a configured operator grant, verified identity and ERP target, and an ingress that matches the exact route/method policy. Validate actual registration and recovery with different controlled fixtures, then Arabic/RTL, mobile, keyboard and theme behavior in a browser. No browser, live identity, external systems or live database runs were performed in this round.

The next cross-service work follows the backend evolution plan. Typed catalogue and quote operations precede lifecycle transitions, invoice and settlement, refunds, quotas, jobs and reporting. The complete platform release remains open.

Suggested commits:

- Portal: feat: create customer portal and platform onboarding screens
- Backend: feat: add scoped portal sessions and reuse tenant onboarding
- Documentation: docs: freeze public portal and operator onboarding contracts
