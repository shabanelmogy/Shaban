# CustomerMVC Full Retirement — Final Reconciliation (Slices 1–4 + Review Follow-Up & Release Candidate)

| Item | Value |
| --- | --- |
| Status | Blocked |
| Owner verification pending | yes |
| Date | 2026-11-27 |
| Scope | Slices 1–4 fixes including `/Result/{guid}` redirect, target configuration audit, traceable local RC packages & saved manifests, Phase 5 runbook, and Phase 6–7 gate plan |
| Evidence | [Review follow-up](SUBSCRIPTION_CUSTOMERMVC_REVIEW_FIXES_FEATURE_REVIEW.md), [Redirect contract](SUBSCRIPTION_PORTAL_MVC_REDIRECTS_CONTRACT_FREEZE.md), [Phase 5 runbook](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md), [Portal manifest](SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv), [Backend manifest](SUBSCRIPTION_BACKEND_LOCAL_RC_MANIFEST.tsv) |

> [!IMPORTANT]
> Status remains `Blocked` for **hosted target deployment** because approved non-localhost hosted HTTPS origins and IIS/ARR host settings are absent from workspace configurations. All local engineering work, regression suites, IIS Express live `rewrite.dll` verification, and reproducible Release publish packages are complete and verified.

## 1. Release Candidate Provenance, Packages & Reproducible Manifests

### A. Portal Source & Local IIS Output (`SiGmaCustomerPortal`)
- Note: `SiGmaCustomerPortal` has no `.git` metadata; every source, config, and deploy file (`222` files) and every compiled output file (`78` files in `dist/sigma-customer-portal/browser`) is pinned in [SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv](SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv).
- `SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv` SHA-256: `789B4E0B528CD3A3AF36BCEA9135AB68B9CB904405C7308C39EA24AF113A7AAD`
- `SiGmaCustomerPortal-local-rc.zip` (`artifacts/rc-2026-11-27/SiGmaCustomerPortal-local-rc.zip`) SHA-256: `A05946E025AEB65889C07B67A88AFDA82DCF39314E934F0598351D6D61DE95C0`
- `package-lock.json` SHA-256: `765F0CCA64C978E3AAB7871AF5C7BF68D4AE4CA4CBAE99275C2D81D4112A7A1F`
- Local-target `web.config` (`https://localhost:7142` + `https://localhost:7120`) SHA-256: `59373457DAF899B96B845086E7C95963B4F92178D1FAF742725887AE134BE079`
- Separation note: This local IIS bundle targets `localhost` and is **NOT** the final hosted-target `web.config` package.

### B. Backend Source Pin & Release Publish Packages (`SigmaBackend`)
- Base Git commit: `ee9987f7dc31369f8c21bb413bf8d403a17fa0dd`
- Working-tree patch (`git diff HEAD`) SHA-256: `4D0A968CEF46C67A34CED7276452F9731568742E929B0657D62FCB1DFB1A7840` (`153` modified/untracked files pinned individually in [SUBSCRIPTION_BACKEND_LOCAL_RC_MANIFEST.tsv](SUBSCRIPTION_BACKEND_LOCAL_RC_MANIFEST.tsv))
- `SUBSCRIPTION_BACKEND_LOCAL_RC_MANIFEST.tsv` SHA-256: `770BB7801863DE1DA04C97F791F4E222A4A3B61D3A1FFF69BDB33A67C03D451B`
- Release publish packages (`dotnet publish -c Release` under `SigmaBackend/artifacts/rc-2026-11-27/publish/` and zipped under `artifacts/rc-2026-11-27/`, with `SiGma.ServerAPI/appsettings.Local.json` removed before packaging):
  - `SiGma.SubscriptionAPI` (`66` files): `SiGma.SubscriptionAPI.dll` `SHA256 = 4EC776B11351E5707119619985068A9964D2FB215F9776A7EDC108829CBEDD63`, ZIP `D374C456C239011347357BA05A119867F02FB518F180AEEF9EB90D83E2B71A21`
  - `SiGma.Security` (`64` files): `SiGma.Security.dll` `SHA256 = 03B42145CA1910AFEC2FB9DF0D4A6CA77FE90415F5248B9DC13639A54215A687`, ZIP `A7F0C8E9387214320A3B3A1BD02336B39046FAD753AE9A3DCFFBE97D9A9666E5`
  - `SiGma.ServerAPI` (`135` files, local settings file excluded before packaging): `SiGma.ServerAPI.dll` `SHA256 = 8D8749B129ECED12E6333598747539C60C3DF7D2A32AE50AF6D4E0A5E7EA814B`, ZIP `403A9FD7C24CE2B02FBC96330B50598B2B6E4E35CCE7CE0AA6F97768EA18FF69`
  - `SiGma.CustomerMVC` (`204` files, transitional baseline only): `SiGma.CustomerMVC.dll` `SHA256 = E0BFE793E5BDA54EFAC0EFC7B698BB13E2E4EB78BF6F933F21DBED333D2B987F`, ZIP `AD672FFAA86E29FDA8DF0A92233ECC993503D9C8E8B354374AA449544C8AC036`

### C. Reproducible Manifest Re-Verification Command
```powershell
Get-Content "F:\My Work\Sigma\reviews\SUBSCRIPTION_PORTAL_LOCAL_RC_MANIFEST.tsv" | Where-Object { $_ -and $_[0] -ne '#' -and $_ -notmatch '^kind\t' } | ForEach-Object { $k,$p,$h,$b = $_ -split "`t"; $base = if ($k -eq 'source') { 'F:\My Work\Sigma\SiGmaCustomerPortal' } elseif ($k -eq 'dist_browser') { 'F:\My Work\Sigma\SiGmaCustomerPortal\dist\sigma-customer-portal\browser' } else { 'F:\My Work\Sigma\SigmaBackend\artifacts\rc-2026-11-27' }; $actual = (Get-FileHash (Join-Path $base ($p -replace '/','\')) -Algorithm SHA256).Hash; if ($actual -ne $h) { throw "Hash mismatch on $k`:$p" } }; "PORTAL_MANIFEST_VERIFIED=OK"
```

## 2. Hosted Target Configuration Audit (Non-Secret Values)

| Setting Key | Current Workspace Value | Status & Where to Configure for Target Host |
| --- | --- | --- |
| `SIGMA_SUBSCRIPTION_API`, `SIGMA_SECURITY_API` | Build-time env vars tested locally with `https://localhost:7142`, `https://localhost:7120` | **Missing for hosted build**. Supply target HTTPS origins before running `npm run build:iis` in `SiGmaCustomerPortal` |
| `SiGmaCustomerPortal` `environment.prod.ts` (`useLocalSecurityServer`, `remoteSecurityUrl`) | Historical legacy pointer `http://hassannla-002-site21.ctempurl.com/` noted in `SiGma.Security/README.md` (IIS uses relative `/api/portal/session/login` proxy via `portal-api-routes.cjs`) | Verify IIS ARR proxies `/api/portal/session/login` -> hosted `SiGma.Security` HTTPS origin |
| `SiGma.SubscriptionAPI` (`IdentityProvisioning:BaseUrl`, `ErpBaseUrl`) | `https://localhost:7120/`, `https://localhost:7178/` in `appsettings.Local.json` | **Missing for host**. Set in host `appsettings.Production.json` or IIS app env vars (`IdentityProvisioning__BaseUrl`, `IdentityProvisioning__ErpBaseUrl`) |
| `SiGma.SubscriptionAPI` (`PortalIngress:TrustedProxyAddresses`) | Unset locally | Set `PortalIngress__TrustedProxyAddresses__0` (exact ARR proxy IPv4/IPv6) on hosted SubscriptionAPI & Security hosts |
| `SiGma.SubscriptionAPI` registration & expiry (`EnableExpirySweep`, `EnableSandboxRenewals`, timeouts) | `EnableExpirySweep = true`, `EnableSandboxRenewals = true` in `appsettings.Local.json` (defaults `false`); `HttpClient` timeouts `30s` (Identity/ERP) & `8s` (Usage); Angular `timeout(180_000)` | Set `SubscriptionPlatform__EnableExpirySweep=true` (and `EnableSandboxRenewals` only on staging/sandbox hosts), and set IIS/ARR proxy upstream timeout `>= 180` seconds |
| `SiGma.ServerAPI` (`ErpPlanAccess`, `Servers:AuthenticationServer`) | `Enabled = true`, `SubscriptionApiBaseUrl = https://localhost:7142/`, `ResourceModules:Workshop = WORKSHOP`, `AuthenticationServer = https://localhost:7120/` (`C:\Publish\appsettings.json` is an old HTTP pre-feature publish without `ErpPlanAccess`) | **Missing hosted URLs**. Set `ErpPlanAccess__Enabled=true`, `ErpPlanAccess__SubscriptionApiBaseUrl`, `ErpPlanAccess__ResourceModules__Workshop=WORKSHOP`, `Servers__AuthenticationServer`, and remove `appsettings.Local.json` from any publish output |
| `SiGma.Security` (`Cors:AllowedOrigins`, `JWT:TokenValidityInMinutes`, `SecurityDataProtection`) | `Cors:AllowedOrigins` = `localhost:4200`; `SecurityDataProtection` absent (uses host default) | Add hosted portal HTTPS origin to `Cors__AllowedOrigins__0` if cross-origin; configure `SecurityDataProtection__ApplicationName`, `KeyRingPath`, `CertificatePath`, `CertificatePassword` on multi-instance / IIS recycled hosts |
| Database migrations (`db_a82a9c_sigmaoperations1`) | `20261126090454_AddSandboxMonthlyRenewal`, `20261126143602_AddTrialReviewAndCompanyArchive` applied | Confirmed matching all files in `SiGma.SubscriptionAPI/Migrations` |

## 3. Rollback Package & Compatibility Plan

- **Compatible rollback artifact**:
  - `SiGma.CustomerMVC` transitional release archive (`artifacts/rc-2026-11-27/SiGma.CustomerMVC-release-rc.zip`, `SHA256 = AD672FFAA86E29FDA8DF0A92233ECC993503D9C8E8B354374AA449544C8AC036`, where `HomeController.StartTrial` already uses `POST api/subscription/trials/submit`) combined with the host's archived pre-cutover `CustomerMVC` publish backup (`<host-backup>\CustomerMVC\`) and archived IIS site bindings / prior `web.config` (`<host-backup>\iis\`), plus any prior `SiGmaCustomerPortal` `dist/sigma-customer-portal/browser` snapshot.
  - Note: Do NOT roll back `SiGma.ServerAPI` to the stale `C:\Publish` HTTP snapshot (missing `ErpPlanAccess` and using deprecated HTTP identity URL).
- **Restore steps**:
  1. Re-point IIS site / app pool bindings to the archived pre-cutover `CustomerMVC` / prior portal folder and restore its backed-up `web.config` and `appsettings*.json`.
  2. Never roll back additive EF Core migrations (`AddSandboxMonthlyRenewal`, `AddTrialReviewAndCompanyArchive`) and never overwrite committed `Tenant` / `Subscription` / `TenantOnboarding` / Identity / ERP records.
  3. Keep `POST /api/subscription/tenants/register` disabled/unused; `CustomerMVC`'s `HomeController.StartTrial` already submits through `POST api/subscription/trials/submit`.
  4. Verify rollback health on staging host (`/` public landing, `/Account/Login` / portal login, and existing ERP logins).

## 4. Verification Results Observed After Latest Edits

- **Backend `.NET` suite (`dotnet test`)**:
  - Command: `dotnet test "F:\My Work\Sigma\SigmaBackend\tests\SiGma.Platform.Tests\SiGma.Platform.Tests.csproj" --filter "MvcLegacyUrlGenerationTests|LegacyFinancialRoutesTests|RegistrationRecoveryAndDashboardTests|PortalOperationsOverviewTests|MvcTrialIntakeTests|MvcQuoteIntakeTests|MvcRegistrationTimeoutTests|LegacyProvisioningRetryTests|PortalInputValidationTests|PortalAuthorizationTests|PortalCompanyParityTests|PortalTenantRegistrationControllerTests|CatalogueArchiveEligibilityTests|SubscriptionLifecycleTests|ErpSubscriptionAccessEndpointTests|SandboxMonthlyRenewalTests"`
  - Result: **88 passed, 0 failed, 0 skipped**.
- **Release builds (`dotnet publish -c Release`)**:
  - `SiGma.SubscriptionAPI`, `SiGma.Security`, `SiGma.ServerAPI`, `SiGma.CustomerMVC`: all **4** built cleanly and published into `SigmaBackend/artifacts/rc-2026-11-27/publish/`.
- **Portal Node IIS/proxy tests (`node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs`)**:
  - Result: **24 passed, 0 failed, 0 skipped** (both `GET` and `HEAD` tested for `/Result/{guid}`, `/Result?registrationId={guid}`, `/Result`, `/TenantRegistration/Result?registrationId={guid}`, `/Admin/Edit/{id}?key=...`, `POST` `303`, `/admin` refresh).
- **Portal Angular specs (`npx ng test --watch=false --include="src/app/modules/TenantRegistration/**/*.spec.ts" --include="src/app/modules/Operations/**/*.spec.ts"`)**:
  - Result: **6 files, 39 passed, 0 failed, 0 skipped** (including `/admin/tenant-registrations/:registrationId` login + `readOnboarding` permission guard).
- **Portal ESLint & IIS build (`npm run build:iis`)**:
  - ESLint on `deploy/iis-config.cjs`, `deploy/iis-config.spec.cjs`, `registration-queue.routes.spec.ts`: **0 errors, 0 warnings**.
  - `npm run build:iis`: **78** files + `web.config` generated cleanly (with pre-existing budget warning 501.60 kB / `operations-overview.component.scss` 6.85 kB).
- **Live Microsoft `IIS Express` + `rewrite.dll` HTTP rehearsal (`localhost:43188` serving generated `web.config`)**:
  - Result: **17/17 passed**, including `GET /Result/{guid} -> 302 /admin/tenant-registrations/{guid}`, `HEAD /Result/{guid} -> 302 /admin/tenant-registrations/{guid}`, `GET /Result -> 302 /admin/tenant-registrations`, `GET /Result/not-a-guid -> 302 /admin/tenant-registrations`, `GET /Admin/Edit/42?key=tenants -> 302 /admin/tenants/42`, `POST /Admin/Edit/42?key=tenants -> 303 /admin/tenants/42`, `GET /admin -> 200` (no redirect loop), `POST /Home/StartTrial -> 303 /#create`, `POST /api/subscription/tenants/register -> 404`.
- **Hosted SQL Server (`db_a82a9c_sigmaoperations1`)**: Prior-session verified concurrency probe (**3/3** rounds serialized cleanly) and read-only queue inventory (**0** pending MVC trials, **3** active linked companies preserved); re-verify before Phase 5/6 execution.

## 5. Stage Status Overview

- **Step 1 (`/Result/{guid}` & redirect fixes)**: Complete & verified (`88` .NET, `24` Node, `39` Angular, `17/17` IIS Express HTTP rehearsal).
- **Step 2 (Release candidate & target configuration audit)**: Local RC + Release publishes + saved verifiable SHA-256 manifests complete (`Blocked` only on missing hosted target HTTPS origins & host settings for regenerating hosted `web.config` and taking live host backup).
- **Step 3 (Phase 5 hosted acceptance)**: Runbook prepared ([SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md)); execution pending hosted build & explicit Phase 5 authorization.
- **Step 4 (Phases 6 & 7 switch, monitoring & removal)**: Gated and pending Phase 5 acceptance + separate Phase 6 and Phase 7 authorizations.
