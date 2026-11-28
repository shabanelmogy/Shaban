# CustomerMVC retirement release candidate r2

| Item | Value |
| --- | --- |
| Date | 2026-11-27 |
| Status | Blocked |
| Owner verification pending | yes |
| Scope | Rebuild the local release candidate from archived source and reconcile the hosted acceptance prerequisites |
| Governing evidence | [Local candidate review](SUBSCRIPTION_CUSTOMERMVC_LOCAL_RC_FEATURE_REVIEW.md), [hosted acceptance runbook](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md), [retirement plan](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_MAINTENANCE_EVOLUTION_PLAN.md) |

## Local source and package provenance

The local candidate was rebuilt from clean directories extracted from the two source archives. The earlier candidate and its manifests remain historical evidence.

- The backend snapshot contains all 6,953 present tracked and non-ignored untracked paths from the checkout at base revision `ee9987f7dc31369f8c21bb413bf8d403a17fa0dd`. Independent comparison confirms it covers all 262 modified and untracked paths, including the overlooked EF migrations, model snapshot, public-trial input and MVC route test. The extracted files were checked against their SHA-256 and byte counts before building.
- The portal snapshot pins all 222 entries from the verified portal source manifest. All entries matched during comparison. The 78 files in the rebuilt local browser output also matched the prior local output manifest byte for byte, including `web.config`.
- Build tools used .NET SDK 10.0.401, Node 24.18.1 and npm 11.16.0. The extracted frontend received its dependencies with `npm ci`. The local IIS generator used `SIGMA_SUBSCRIPTION_API=https://localhost:7142` and `SIGMA_SECURITY_API=https://localhost:7120`. The four .NET projects used `dotnet publish <project> -c Release -o <output>` from the extracted backend. This records the exact build inputs and actual package outputs. A bit-for-bit comparison of the backend builds across different source paths was outside this work.
- The source archives contain private project source and are held in the local workspace. The deployable archives contain build outputs and exclude `appsettings.Local.json`. `SiGma.CustomerMVC` is a transitional rollback input pending rehearsal with the target configuration.

Files are stored under `F:\My Work\Sigma\SigmaBackend\artifacts\rc-2026-11-27-r2`. The two source TSVs cover the extracted source trees. `release-files.tsv` records each member's path, size and SHA-256 for the five deployable ZIPs. Each ZIP was reopened and every member compared with its build output. `SHA256SUMS.txt` pins every archive and manifest in the table.

| Archive | Files | SHA-256 |
| --- | ---: | --- |
| `SigmaBackend-source.zip` | 6953 | `BB43D4A93DD485DDEC654AC7DB17716C06C555706F1BF32BF8ED9D4117ED996F` |
| `SiGmaCustomerPortal-source.zip` | 222 | `EEE425ACBB1327EFA66774D13FF5BBC62DE4C04DDD46025BA0A31A1CCFBDC52E` |
| `SiGmaCustomerPortal-local-rc-r2.zip` | 78 | `47BA62BEB542745EDAAB40C9A30853EFC60300DF159EDBD28D5FD72DE7E95283` |
| `SiGma.SubscriptionAPI-release-rc-r2.zip` | 66 | `FE4FE28C4348BFDC48EE1764B7A061E1959D548F6718A605823ABD6B440808F1` |
| `SiGma.Security-release-rc-r2.zip` | 64 | `79FAE7139C4C7A8401C5ECAB698E81B162BA3852CFE625EE720DDE5A85ABACB0` |
| `SiGma.ServerAPI-release-rc-r2.zip` | 135 | `D4CE1D7130E72CAD42756D9DA61DD3339470F3613F05C8CF8F8DEFF9C26F049B` |
| `SiGma.CustomerMVC-release-rc-r2.zip` | 204 | `1CD6A0885DE5B2043D0FA35918B6082B167499B8D2AEF52C858D187D2EB0F7D5` |

`SHA256SUMS.txt` SHA-256 is `0319FBD847CA9F8B49AB87EEE3CC7C37A101C94FF408FC2B89FF1ACD2F2C006A`.

To check the package set, open PowerShell in the artifact directory and run:

~~~powershell
Get-Content -LiteralPath 'SHA256SUMS.txt' | ForEach-Object {
    $expected, $name = $_ -split '  ', 2
    if ((Get-FileHash -LiteralPath $name -Algorithm SHA256).Hash -ne $expected) {
        throw "Hash mismatch for $name"
    }
}
~~~

## Verification and phase status

| Check | Observed |
| --- | --- |
| .NET targeted platform suite, Release | 88 passed, zero failed or skipped. Includes legacy URL generation, registration recovery, onboarding access, workspace operations and sandbox renewal cases. Full test filter is recorded in the prior reconciliation. |
| .NET Release publish | All four scoped projects published from the same backend snapshot. Existing compiler warnings were present. |
| Portal proxy and IIS rule tests | `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` passed 24 tests. |
| Portal Angular tests | 39 passed on rerun. The first run reported 38 passes and a five-second timeout in the worklist navigation test. The unchanged rerun passed, and no cause was proven for the first timeout. |
| Portal lint and local IIS build | Targeted ESLint on the two IIS files and the queue route spec passed. `npm run build:iis` completed with the existing initial-bundle and Operations stylesheet budget warnings. |
| Scope checks | Eight Sigma packet drift checks passed. No application source files or project settings were edited. No browser, IIS Express, database, hosted acceptance, traffic changes, or deployments were run in this follow-up. |
| Phase 5 runbook | The positive AED renewal case now requires the approved hosted development sandbox, effective ASP.NET Core environment `Development`, and `SubscriptionPlatform:EnableSandboxRenewals=true`. When the gate is absent, an otherwise authorized operator must see the action hidden and receive 404 from the renewal routes. |
| Hosted readiness and rollback | The target Portal, SubscriptionAPI, Security and ServerAPI HTTPS origins remain unconfirmed in available configuration. The deployed packages and IIS bindings must be captured on the target and the compatible release and rollback rehearsed with Phase 5. |
| Phases 6–7 | Traffic switch, monitoring and removal of CustomerMVC remain pending Phase 5 acceptance and their separate authorizations. |

Suggested documentation commit message — Record verified CustomerMVC source snapshots and rebuilt release candidate
