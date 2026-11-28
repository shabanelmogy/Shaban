# Contract Freeze: Legacy CustomerMVC Redirects and Portal Cutover Packaging

Date: 2026-11-27
Owner: CustomerMVC full retirement — Slice 4 (`Deployment and navigation`)

## 1. IIS Rewrite Rule Precedence (`SiGmaCustomerPortal/deploy/iis-config.cjs`)

1. **Approved portal proxy routes** (`${proxyRules}`): exact route + method + query allowlist from `portal-api-routes.cjs`. Must match first.
2. **Legacy MVC `POST` guards** (`303 SeeOther`, `appendQueryString="false"`, case-insensitive):
   - `^Home/StartTrial/?$` -> `/#create`
   - `^Home/SubmitQuote/?$` -> `/#quote`
   - `^Account/(?:Login|Logout)/?$` -> `/admin/login`
   - `^TenantRegistration/Create/?$` -> `/admin/tenants/new`
   - Detail-capable `/Admin/Edit/{id}` or `/Admin/Details/{id}` (and query `?key=...&id={id}`) -> matching `/admin/<module>/{id}`
   - Known-key `/Admin/(?:Index|Resource|Create|Edit(?:/[^/]+)?|Details(?:/[^/]+)?|Delete(?:/[^/]+)?|RunAction)` -> matching `/admin/<module>` list
   - Generic / unknown `/Admin` `POST` -> `/admin`
3. **Legacy MVC `GET`/`HEAD` document redirects** (`302 Found` for rollback safety during staged cutover, `appendQueryString="false"`, case-insensitive, avoiding self-redirect loop on lowercase `/admin`):
   - `/Home`, `/Home/Index`:
     - `?section=plans` -> `/#plans`
     - `?section=customize` -> `/#quote`
     - `?section=create` -> `/#create`
     - default -> `/`
   - `/Account/Login` -> `/admin/login` (maps recognized local `ReturnUrl` for `/Admin`, `/TenantRegistration/Create`, `/TenantRegistration/Guide`, or valid `/admin/...` excluding `login`; drops external/protocol-relative/unrecognized `ReturnUrl`).
   - `/TenantRegistration/Create` -> `/admin/tenants/new` (preserves `registrationId` only when valid RFC 4122 GUID).
   - `/Result/{guid}` (MVC `[HttpGet("Result/{registrationId:guid}")]` root-relative link) and `/Result?registrationId={guid}` -> `/admin/tenant-registrations/{guid}` (`GET`/`HEAD`); `/Result` or `/Result/{non-guid}` fallback -> `/admin/tenant-registrations`.
   - `/TenantRegistration/Result?registrationId={guid}` -> `/admin/tenant-registrations/{guid}` (fallback `/admin/tenant-registrations` when missing/invalid GUID).
   - `/TenantRegistration/Guide` -> `/admin/guide`.
   - `/Admin`, `/ADMIN`, `/Admin/Index` -> `/admin` (lowercase `/admin` excluded from redirect so SPA fallback serves `/index.html`).
   - `/Admin/Edit/{id}` and `/Admin/Details/{id}` (plus query `?key=...&id={id}` in any parameter order) with validated `key` + positive integer `id` (`[1-9]\d*`):
     - `products` -> `/admin/catalogue/{id}`
     - `tenants` -> `/admin/tenants/{id}`
     - `subscriptions` -> `/admin/subscriptions/{id}`
     - `invoices` -> `/admin/finance/invoices/{id}`
     - `quotes` -> `/admin/quotes/{id}`
   - `/Admin/Resource`, `/Admin/Create`, `/Admin/Edit`, `/Admin/Details` (with or without non-detail trailing ID segment) explicit `key` map across all 20 legacy keys -> canonical `/admin/...` routes; unknown or missing key -> fallback `/admin`.
4. **Unlisted service route denial** (`404`): `^(?:api|internal|swagger)(?:/|$)` (ensures `/api/subscription/tenants/register` and any unlisted backend paths remain blocked).
5. **Angular SPA fallback** (`Rewrite /index.html`): `GET`/`HEAD` non-file/non-directory requests, ensuring direct loads and page refreshes of canonical `/admin/...` routes succeed.

## 2. Target Cutover Configuration Audit Checklist

- **Target HTTPS origins for `build:iis`**: `SIGMA_SUBSCRIPTION_API` and `SIGMA_SECURITY_API` are required at IIS config generation time and reject non-HTTPS origins.
- **`SiGma.ServerAPI` (`ErpPlanAccess`)**: Verified `Enabled = true`, `ResourceModules:Workshop = "WORKSHOP"`, `PlatformIntegration:ServiceKey` present; `SubscriptionApiBaseUrl` must switch from `https://localhost:7142/` to the hosted HTTPS SubscriptionAPI origin on target deployment.
- **`SiGma.SubscriptionAPI` (`IdentityProvisioning` & `PortalIngress`)**: Verified `EnableSandboxRenewals = true`, `EnableExpirySweep = true`, `IdentityProvisioning` HTTP clients configured with `30s` timeout (`TenantIdentityClient`, `ErpUserClient`) and `8s` (`ErpTenantUsageClient`), migrations up to date; `IdentityProvisioning:BaseUrl`/`ErpBaseUrl` must point to target HTTPS Security/ServerAPI origins on host, and `PortalIngress:TrustedProxyAddresses` must list exact ARR proxy IPv4/IPv6 addresses if behind ARR/reverse proxy.
- **`SiGma.Security` (`Cors:AllowedOrigins` & `PlatformPortal`)**: Currently `Cors:AllowedOrigins` contains only `http://localhost:4200` and `https://localhost:4200`; `appsettings.Production.json` / host config must include the hosted portal HTTPS origin (unless exclusively same-origin proxied via IIS ARR).
