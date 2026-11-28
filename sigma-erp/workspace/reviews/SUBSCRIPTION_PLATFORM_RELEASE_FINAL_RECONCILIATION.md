# Sigma Customer Portal and Platform Release Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Plans | [Portal](SUBSCRIPTION_CUSTOMER_PORTAL_MAINTENANCE_EVOLUTION_PLAN.md), [platform services](SUBSCRIPTION_PLATFORM_MAINTENANCE_EVOLUTION_PLAN.md) |

## Implemented scope

| Decision and owner | Source and result |
|---|---|
| Portal layout and customer intake | `SiGmaCustomerPortal/src/app/pages/landing` uses the frozen public site contract with a responsive fleet image, light and dark display, Arabic/RTL and English. Plans and their comparison use published catalogue data. Quote submission saves a request and returns a lookup reference. |
| Company and owner setup | `modules/TenantRegistration` follows screen 03 and UI12. A single typed wizard covers company, owner and review. The authenticated API uses the existing registration writer. Its durable reference, fingerprint and lease guard repeated work. Activated results show the saved subscription code and administrator email used by ERP sign-in. A saved failed attempt opens the recovery action allowed by its current state. |
| Session and route ownership | `PlatformSessionService` clears the credential at its deadline. The interceptor attaches it to protected portal calls and rejects the current credential when its request receives 401. The layout waits for sent writes to settle before reauthentication and uses the actual location, including the reference inserted by the wizard. The wizard regression submits through the real form, exercises a 401 while the write is pending, completes the sent write and checks the same reference after signing in again. UI22, UI26 and UI28 govern this wiring. |
| Administrator and operational permissions | `SiGma.Security/Services` owns role assignment by Identity ID and session validity, including the current grants and authenticator flow. `SiGma.SubscriptionAPI/Authorization` applies policy checks at each portal action. Administrator covers the full portal. Separate onboarding, sales, catalogue, subscription and finance roles limit daily work. Quote conversion requires sales and onboarding grants. CustomerMVC administration also validates the Administrator grant. |
| Subscription operations | Typed SubscriptionAPI controllers and services own the company directory, operational worklists, catalogue editing, publication, quote processing and supported subscription transitions. The lifecycle service checks status and term on writes. The expiry worker is opt-in. `SiGma.ServerAPI` provides the internal read used to measure active users, vehicles, branches and drivers. The finance viewer uses recorded data and the audit viewer shows attributable events. |
| Shared owners and read contracts | The portal reuses its workspace title, pager, step form, state feedback and bilingual guide. It keeps the ERP application as a separate consumer. A company list projects Id, Company, Subdomain and Status. The field and query decisions for other worklists are in the corresponding feature reconciliations. Catalogue drafts assign editable properties in the writer. Existing financial read maps and the backend's ownership of derived operations remain in force. |
| Ingress and data | The same allowlist drives the development proxy and the IIS generator. The browser exposes the portal surface and public customer endpoints. The registration writer and internal ERP usage endpoints keep their service boundary. There is no new migration or database change in the session and release-verification slice. Destination schema and key-ring setup are environment acceptance items. |

Discovery and contract freeze, typed read and write changes, domain actions, integration and source reconciliation are covered by the feature records. The existing Speed guide and original explanations, followed by the dated code index, did not establish a subscription onboarding equivalent. The pinned Odoo references informed the distinction between viewing recorded finance and settling payment. The accepted Sigma contracts and implemented routes establish the portal workflow. No new screenshots were used. The operator guide at `/admin/guide` is bilingual and covers onboarding, recovery and the role-accessible workspaces.

## Checks

| Check | Evidence |
|---|---|
| Portal build | `npm run build` succeeded. The output includes `dist/sigma-customer-portal/browser/index.html`. |
| .NET build | `dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc -v quiet` passed with zero warnings and errors. The filtered Platform test build compiled Security, SubscriptionAPI and CustomerMVC through project references. |
| Portal tests | `npm test -- --watch=false` with five focused session, onboarding and quote-history specs passed 38 cases. A separate four-spec run for landing, quote form, public plans and app display passed 14 cases. |
| Platform tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs` with authorization, session, onboarding, data protection, lifecycle and legacy finance filters passed 42 cases. The catalogue, directory, usage, finance, audit, quotes and forwarding filter passed 37 cases. All used isolated fixtures. |
| Routing and lint | `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` passed 18 cases. `npm run lint` and ESLint for the eight session-related files passed. `Generate-SigmaRecipes.ps1 -Check` passed all eight packets. |
| Source | Backend scoped `git diff --check` passed. The standalone portal has no Git root so the affected session, layout, interceptor, wizard, route and test files were reviewed directly. The existing ERP frontend repository reported a clean status. |

The session correction adds no server round trip to a successful sign-in and uses the existing protected status read after reauthentication. No query-performance measurements or new indexes were required by this slice. No browser, deployment, live services, database operation or Git mutation was used. Work was integrated in sequence without delegation.

## Release boundary

Operational acceptance still covers the configured Security and ERP hosts, the target SQL schema, an assigned administrator and restricted operator, ingress TLS and rewrite behavior, and actual tenant creation, interrupted registration recovery and ERP sign-in for the same saved record. The customer site still needs visual, keyboard, RTL and mobile review on its HTTPS origin. The previously accepted direct MVC flow does not establish acceptance of the Angular rollout.

The frozen commercial contract exposes recorded finance as read-only. Invoice issuance, collecting real payments, refunds and paid subscription changes depend on an approved legal issuer, currency and tax rules, price and term policy, verified settlement authority and accounting ownership. The usage reads are observations and do not enforce a quota at the ERP write boundary. The earlier one-time invitation deferral stays recorded in the direct-registration contract.

Suggested commit messages:

- Portal if put under version control: `Add the Sigma customer portal and recover operator registrations after reauthentication`
- Backend: `Refactor platform identity and subscription operations behind typed policies`
- Documentation: `Reconcile Sigma portal implementation and release acceptance`
