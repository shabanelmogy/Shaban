# Portal Trusted Proxy Address Forwarding Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PORTAL_TRUSTED_PROXY_CONTRACT_FREEZE.md |

| Concern | Result |
|---|---|
| Ownership and order | Security, SubscriptionAPI and their scoped tests link the same `PortalIngressForwarding.cs`. Both hosts register it ahead of their rate limiter. Its explicit framework options are separate from the host's normal forwarding configuration. There is no new shared runtime dependency. |
| Configuration | `PortalIngress:TrustedProxyAddresses` accepts explicit addresses. Startup rejects invalid, wildcard, range and scalar values. An empty or absent list leaves the host-reported connection address in use. IPv4-mapped configured addresses normalize to IPv4. |
| Trust | The additional middleware accepts a single `X-Forwarded-For` entry from a configured socket peer. It clears implicit loopback trust before adding the configured peers and requires a non-null connection address. Unknown, missing or malformed input does not replace the current address. The scheme, host and request paths are outside the opt-in forwarding policy. |
| Throttle reconciliation | Both existing policies partition using the resulting connection address. The actual login and quote limiters were exercised in memory with separate client partitions and stable direct-peer partitions. Quote intake continues to return the existing Retry-After response on throttling. Authentication, API writes, pricing, schema and existing operators' grants do not change. |
| Deployment | The portal README states the setting on both hosts, the required rightmost observed address behavior, the HTTPS-upstream profile and the need to verify the actual immediate peer. The opt-in is disabled until configured. |

This is a scoped backend and hosting integration. No UI shape, screenshots, database query, migration or subagent is involved. The implementation follows the [ASP.NET Core forwarding guide](https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/proxy-load-balancer?view=aspnetcore-10.0) and guards null peers explicitly because the [framework middleware](https://raw.githubusercontent.com/dotnet/aspnetcore/v10.0.0/src/Middleware/HttpOverrides/src/ForwardedHeadersMiddleware.cs) permits that starting condition for some hosts.

| Check | Result |
|---|---|
| Scoped build and tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to PortalTrustedForwardingTests, QuoteRequestServiceTests, MvcQuoteIntakeTests, PlatformPortalSessionTests, PortalAuthorizationTests and IdentityTokenValidationTests. The affected .NET projects built and all 31 selected tests passed. |
| Regression evidence | Before the implementation, both rate-limiter fixtures observed the upstream proxy address for the configured scenario. The corrected fixtures exercise the shared linked source, exact peer attribution, the one-hop bound, mapped IPv4, null and unknown peers, malformed headers, no settings and invalid settings. TestServer uses stub connection addresses. Security uses ephemeral Data Protection and does not open its configured database. |
| Source | Reviewed the scoped backend diff, shared source, tests and portal documentation. All eight recipe packets passed the read-only drift check. No frontend build or lint is required for the README-only portal change. |

Live IIS acceptance is pending. Verify ARR emits the observed client as the last forwarded address, each application sees the intended trusted peer after host integration, and rate-limit responses reach the public site. No live systems, databases, IIS settings, browser, deployment, commits or pushes were used for verification.

Suggested backend commit message: `Attribute portal rate limits through configured proxy peers`.

Suggested portal message if placed under version control: `Document trusted ARR addresses for the portal services`.

Suggested documentation commit message: `Record portal forwarded-address trust and verification`.
