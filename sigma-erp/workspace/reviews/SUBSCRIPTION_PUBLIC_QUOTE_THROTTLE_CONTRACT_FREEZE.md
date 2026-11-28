# Public Quote Intake Throttle

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, anonymous quote submission and existing client error states |

The public intake contract owns the route, fields and durable receipt. Security already uses ASP.NET Core fixed-window throttling for anonymous login. Apply the same framework mechanism with a separate policy for public quote submission.

| Decision | Contract |
|---|---|
| Policy | The public quote POST has a fixed one-minute window and a default of 60 attempts per connection address per SubscriptionAPI instance. Configure the positive attempt count through QuoteIntake:RequestsPerMinute. Unknown connection addresses share one partition. No queued requests. |
| Trust | Use HttpContext.Connection.RemoteIpAddress. This change adds no processing of client-supplied forwarding headers. Shared connections, reverse proxies and MVC can share the same upstream quota. Configure verified trusted forwarding or edge quotas in the deployment environment when individual client attribution is needed. |
| Rejection | Reject before model binding or persistence with HTTP 429, Retry-After and a no-store Result response. An invalid request consumes an attempt. Reads and protected operations have their existing policies. |
| Consumers | Angular displays translated retry guidance and retains the current form. MVC recognizes HTTP 429 even when an intermediary changes its body and returns the same values with a retry message. Clients perform no automatic retry. |
| Data | Preserve the existing quote writer, DTO, persistence, valid input and successful receipt. No schema or financial effect. |
| Verification | Use ASP.NET Core TestServer with a two-attempt test configuration and isolated quote storage. Verify Angular form retention after 429, scoped build and lint. MVC browser retention and production proxy behavior remain separate verification. |

Framework behavior and trust boundary were checked against Microsoft's ASP.NET Core rate limiting and trusted proxy documentation. The change reuses feedback on the existing public landing shape and adds no new screen.
