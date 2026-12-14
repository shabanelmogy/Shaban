# Temporary HTTP for Site74 and Site75

14 December 2026

## Completed

HostedDevelopment uses HTTP only for the Site74 ERP API and Site75 web client. The API and IIS frontend no longer redirect these requests to HTTPS. The frontend revalidates index.html. Security and ServerAPI allow the HTTP Site75 origin. Site10 uses the configured HTTP Site74 origin for the two ERP clients only in the hosted trial. Site81, Site10, Site14 and Web Deploy remain HTTPS. Production and local profiles were preserved. Deployment notes were updated.

## Verification

Release API build succeeded. 53 targeted tests passed. The hosted ERP build succeeded with an existing non-blocking stylesheet budget warning. Confirmed all 15 hosted routes, both Web Deploy browser launches, compiled HTTP API and HTTPS identity URLs, retained SPA fallback, absence of HTTP-to-HTTPS ERP redirects, IIS handler configuration and scoped whitespace checks.

## Pending

Owner deploys Security, SubscriptionAPI, ServerAPI and Angular ERP. No Site14 deployment is required for this change. No remote upload or live login performed. Check for separate hosting-level redirects after upload. Use trial-only credentials and data. HTTP exposes session and service traffic. Web Locks may be unavailable on HTTP and a fresh login may be needed on expiration. Restore HTTPS and rotate trial credentials once TLS is available.

## Suggested commits

- Backend — Limit temporary HTTP to the ERP trial endpoint and frontend origin
- Frontend — Use Site74 HTTP in the hosted trial and remove the Site75 redirect
