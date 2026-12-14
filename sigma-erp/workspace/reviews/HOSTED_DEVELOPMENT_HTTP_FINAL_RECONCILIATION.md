# Hosted development site configuration reconciliation

2026-12-13. Implemented locally. The [HTTP decision](HOSTED_DEVELOPMENT_HTTP_CONTRACT_FREEZE.md) supersedes the [initial mixed-scheme assumption](HOSTED_DEVELOPMENT_SITES_CONTRACT_FREEZE.md). The owner requested all five HTTP sites for development and retains responsibility for hosted database names and settings. This is a separate deployment profile, with no database, migration, permission or deployment actions.

| Owner | Effective behavior |
|---|---|
| ERP frontend 75 | Hosted Angular output points to 74 and the two Security routes on 81. No service worker in this test build. |
| Portal 14 | IIS config routes exact login to 81 and the remaining approved routes to 10. Both profiles generated 61 proxy rules. |
| Security 81 | Calls 10. Hosted origins cover 75 and 14. |
| ServerAPI 74 | Calls 81 for identity and 10 for configured plan checks. Browser origin 75 replaces wildcard access. Without configuration, the origin list defaults to the local ERP on port 4200. |
| SubscriptionAPI 10 | Calls 81 for identity and 74 for ERP. Explicit hosted SQL connection required. |
| Transport | Only the HostedDevelopment test profile accepts HTTP on the exact designated service roots. Production keeps HTTPS, local profiles retain localhost API URLs. Real credentials and real data are inappropriate on HTTP. ERP automatic session renewal requires HTTPS. |
| Builds | Release build for ServerAPI and filtered Release tests building Security and SubscriptionAPI succeeded. Both hosted Angular builds passed via npm run build:hosted. ERP initially exceeded the stylesheet size limit. Shortening private table variables and grouping equivalent selectors saved 1,002 compiled characters. Build warnings remain, including the table stylesheet at 19.66 kB under the 20 kB error threshold. Standard ERP production was not rebuilt after that fix. |
| Tests | dotnet test SiGma.Platform.Tests filtered to HostedDevelopmentEndpointTests, SecuritySubscriptionAccessTests, PortalAuthorizationTests, ErpTenantUsageClientTests, SubscriptionDatabaseConfigurationTests and ErpSubscriptionAccessEndpointTests passed 45/45. PostConfigure restores the stub Identity URL after actual configuration binding. node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs passed 27/27. Both hosted UUID scripts passed 200 generated UUID cases each plus native preservation. Checked all JSON routes, generated IIS destinations, ERP bundle addresses, script syntax, portal deploy ESLint and normalized compiled CSS. |
| Pending | No public request carrying data was made and no app was deployed. Prior TLS negotiation alone succeeded for 10, 14 and 81 and was closed for 74 and 75. Hosting must provide isolated SQL, disposable test settings, operator grants and the required IIS routing modules. No hosted login, browser runtime or end-to-end acceptance. |

Deployment details are in SigmaBackend/SiGmaCustomerPortal/DEPLOYMENT-AR.md. To exit this profile use encrypted endpoints and rebuild the normal production outputs with Production host settings. Suggested commit messages for the frontend, backend and documentation repositories are respectively “Add a separate ERP hosted development build”, “Isolate temporary site routing from production”, and “Record the hosted HTTP test profile and verification”.
