# Portal Trusted Proxy Address Forwarding

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Configured ingress address attribution for Security and SubscriptionAPI |

The quote throttle and Security login policy partition by `HttpContext.Connection.RemoteIpAddress`. The original quote contract intentionally added no forwarding and identified trusted ingress as a separate deployment decision. The IIS package places a configured ARR proxy in front of both services. This follow-up provides an opt-in for the verified immediate proxy. It changes the address input to the existing policies without changing their limits, identity rules or service routes.

| Concern | Decision |
|---|---|
| Settings | Use `PortalIngress:TrustedProxyAddresses` as an optional list of exact IPv4 or IPv6 addresses in each host. A missing or empty list enables no additional forwarding. Invalid, wildcard, range and scalar entries fail startup rather than creating an open trust policy. IPv4-mapped addresses are normalized for the trust list. |
| Trust | Use ASP.NET Core's Forwarded Headers middleware with `XForwardedFor` only, `ForwardLimit` one and only the configured known proxies. Do not trust the framework default loopback range or addresses in this additional middleware. Require a known socket peer, including rejecting a missing remote address before entering the framework middleware. |
| Host wiring | Use one linked hosting source shared by Security, SubscriptionAPI and the scoped tests. It executes before the rate limiter. Pass explicit options to leave normal host middleware options separate. The selected ingress must append its observed client as the last forwarded entry and have an exact configured address as seen by the API. Keep the framework's broad environment forwarding switch unset. The selected profile expects HTTPS to upstream. |
| Response and data | Preserve both existing throttle policies, the quote 429 envelope and Retry-After, and the existing request scheme, host and routing contract. No data persistence, migrations, access grants or frontend changes. |
| Verification | Use TestServer with the existing login and quote limiter policies. Exercise independent client partitions, changed headers from an untrusted connection, the one-hop bound, absent and malformed peers or headers, configuration rejection, and an unconfigured host. No public network or database is needed for these tests. |

This is a scoped backend hosting slice supported by the existing IIS ingress profile. Speed and Odoo product flows do not specify forward-header trust. Source owners are the two rate-limit extensions and Microsoft's [.NET 10 forwarding guide](https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/proxy-load-balancer?view=aspnetcore-10.0) and [middleware implementation](https://raw.githubusercontent.com/dotnet/aspnetcore/v10.0.0/src/Middleware/HttpOverrides/src/ForwardedHeadersMiddleware.cs). IIS/ANCM deployment topology remains a separate acceptance check.
