# Subscription Portal IIS Ingress Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PORTAL_IIS_INGRESS_CONTRACT_FREEZE.md |

| Concern | Result |
|---|---|
| Route ownership | `portal-api-routes.cjs` supplies 41 path patterns, verbs, query flags and upstream assignments. `proxy.conf.cjs` renders the development rules and keeps its HTTPS target behavior. The existing development rules' path and method signature matches the baseline. Its fallback now also rejects Swagger paths. |
| Release package | `npm run build:iis` builds Angular and generates `web.config` in the browser output. The generator validates each supplied HTTPS origin and requires an existing `index.html`. It routes the login POST to Security and the other allowed API rules to SubscriptionAPI. It inserts no credentials into the configuration. |
| Request boundary | API rules are ordered before a terminal rejection for other API, internal and Swagger requests, followed by extensionless GET/HEAD document fallback. The fallback checks the physical file and directory boundary. Error passthrough and default-document settings use the IIS site configuration. |
| Deployment guidance | The portal README identifies the two settings, build target, site root, server modules, trusted upstream certificates and registration timeout. The optional package uses the IIS topology evidenced by Sigma ServerAPI's publishing files. The public quote and operator authorization contracts govern API access. |

The scope uses Sigma Phase 05 integration and final reconciliation. Screen, financial and schema changes are outside the profile. No screenshot or subagent was used. Microsoft documents the [URL Rewrite rule model](https://learn.microsoft.com/en-us/iis/extensions/url-rewrite-module/url-rewrite-module-configuration-reference), [ARR reverse proxy setup](https://learn.microsoft.com/en-us/iis/extensions/url-rewrite-module/reverse-proxy-with-url-rewrite-v2-and-application-request-routing) and [error response passthrough](https://learn.microsoft.com/en-us/iis/configuration/system.webserver/httperrors/).

| Verification | Result |
|---|---|
| Package build | `npm run build:iis` passed with Node 24.18.1 and isolated example HTTPS origins. Angular produced its production browser output and the generator wrote the IIS configuration. PowerShell parsed the actual output and verified 41 HTTPS rewrites and two terminal rules. The fixture configuration was moved to `.codex-build/portal-iis-fixture-verified-20261125.web.config` to keep sample origins out of the portal output. |
| Scoped tests | `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` passed 18 tests. XML assertions compare every generated path, query condition and method against Vite. They also check upstream assignment, configuration validation, deny ordering and document fallback. The tests do not open a network connection. |
| Source and syntax | `node --check` passed for the route owner, proxy, emitter and XML test. A baseline comparison confirmed the 41 allowed development path/method entries. All eight Sigma packets passed the read-only drift check. |

IIS is unavailable on the build machine. Effective URL Rewrite and ARR execution, TLS trust, upstream timeout, application response passthrough, static delivery and browser acceptance remain pending on a configured IIS target. The profile was built with sample hosts. No live environment or deployment was changed.

Suggested portal message if placed under version control: `Build the IIS portal package from the shared API allowlist`.

Suggested documentation commit message: `Record portal ingress packaging and fixture verification`.
