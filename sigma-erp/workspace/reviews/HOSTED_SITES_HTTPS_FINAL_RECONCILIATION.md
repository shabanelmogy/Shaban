# Five-site HTTPS reconciliation

14 December 2026

## Scope and result

All five trial deployments retain HostedDevelopment. Site75 uses Site74 and Site81. Site14 calls Site81 for portal login and Site10 for other portal and subscription requests. The three APIs now use HTTPS for hosted service connections. The previous HTTP exception was removed. The Security root still redirects to Swagger in the trial environment. No database, account, service credential, local endpoint or production URL changes were made.

Both hosted frontends redirect HTTP page visits to HTTPS and preserve query parameters. The portal no longer downgrades HTTPS, allows the two HTTPS endpoints in its connection policy, and sets a one-day HSTS lifetime for the trial. IIS passes preflight requests to the APIs. Updated local Visual Studio launch URLs on six profiles covering five sites. Only the launch scheme changed. Local publish profiles should remain private.

## Offline verification

- Both hosted Angular builds completed. ERP reported a non-blocking stylesheet budget warning for editable-collection-table (19.66 kB vs 10 kB).
- Portal routing and IIS tests passed 28 of 28. Angular routing, login and application tests passed 25 of 25. Targeted ESLint passed.
- Release builds of Security and SubscriptionAPI via the platform test project and a separate ServerAPI Release build succeeded. All 48 selected .NET tests passed.
- The 15 profile URLs matched the intended routes and browser origins. Built scripts and IIS XML contained only HTTPS links for the five hosts. Checked redirect conditions, query preservation, API preflight configuration, profile XML and scoped Git whitespace checks.

## Pending owner verification

No site was published or started. The owner will upload and test. Confirm live certificate bindings, IIS scheme forwarding, Swagger on Site81, Site10 health and plans, portal login and the ERP session on the hosted sites. No live requests or database migrations were made.

## Suggested commits

- Backend and customer portal — Require HTTPS for trial services and portal routing
- ERP frontend — Use HTTPS for hosted ERP and identity requests
- Workspace — Record verification of the five hosted HTTPS sites
