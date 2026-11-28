# Subscription Portal IIS Ingress Packaging

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Existing Angular portal deployment and API route integration |

The public and operator contracts require production to honor the current development path, query and HTTP method allowlist. The portal README describes that requirement without shipping an ingress configuration. Sigma ServerAPI has an IIS configuration and a file-system publish profile. This optional portal site profile uses IIS URL Rewrite and Application Request Routing, preserving the existing Angular and .NET process boundaries.

| Concern | Decision |
|---|---|
| One route owner | Extract the 41 current path patterns, methods, upstream assignments and query flags into one CommonJS module. Development Vite and the IIS build emitter consume exactly this contract. Keep development's upstream defaults and local certificate behavior. Fail closed on unlisted API and internal routes in both modes. |
| Production upstreams | Require explicit `SIGMA_SUBSCRIPTION_API` and `SIGMA_SECURITY_API` HTTPS origins. Reject credentials, non-origin URL components and missing values. Route only `POST /api/portal/session/login` to Security. The other approved routes go to SubscriptionAPI. The generated config uses IIS/ARR's normal upstream TLS trust. |
| Browser documents | Publish Angular at the root of its own HTTPS site. Rewrite declared API operations before processing document routes. Reject unlisted API, internal and Swagger routes with an HTTP error. Then allow extensionless GET and HEAD app routes to fall back to `index.html`. Existing files and directories stay with IIS. |
| Package | `npm run build:iis` builds the production browser bundle and adds `web.config` under its browser output directory. Bare `npm run build` remains host-independent. IIS and ARR are provisioned separately by the site owner. The host keeps upstream responses and allows the established three-minute registration write window. |
| Verification | Compare the emitted XML against the dev route contract, parse XML structurally, assert target, method, query conditions, deny ordering and document fallback, and build with isolated fixture origins. Actual IIS modules, certificates, network, upstream applications and browser are release verification. No hosting, API, database, UI or permissions changes are required. |

References are the existing local publishing files, the Sigma Phase 05 integration contract, and Microsoft's official [URL Rewrite reference](https://learn.microsoft.com/en-us/iis/extensions/url-rewrite-module/url-rewrite-module-configuration-reference), [ARR reverse proxy setup](https://learn.microsoft.com/en-us/iis/extensions/url-rewrite-module/reverse-proxy-with-url-rewrite-v2-and-application-request-routing) and [IIS HTTP errors behavior](https://learn.microsoft.com/en-us/iis/configuration/system.webserver/httperrors/). Speed and Odoo describe product flows and do not establish this IIS deployment topology.
