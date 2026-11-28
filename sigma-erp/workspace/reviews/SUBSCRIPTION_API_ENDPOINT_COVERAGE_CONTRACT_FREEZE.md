# Subscription API Endpoint Coverage and Provisioning Recovery

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | ASP.NET controller inventory, actual consumers, and legacy provisioning retry |

Count each HTTP method and attribute route once using ASP.NET MVC action descriptors from the SubscriptionAPI assembly. Include inherited actions. Record Swagger middleware separately. Match browser endpoints against the shared portal ingress and concrete application calls. Trace CustomerMVC's registry to controller actions and ServerAPI's plan-access call to its configuration gate.

The onboarding and resume contracts assign recovery to the registration workflow. The legacy step retry changes the status to Pending, clears the error, and increments the retry count. The recorded code has no worker that consumes that pending step. Preserve the route and service credential boundary and return HTTP 410 with recovery guidance. Retain the read surface and present MVC provisioning as a read-only view with guidance to the Angular registration queue. Keep the Angular registration forms and existing recovery route as the execution owner. Existing legacy generic writes need a separate compatibility and lifecycle decision.

No new screen shape applies. The existing registration queue and step-form recovery own the workflow. Backend block 6 owns the controller response and the onboarding contract owns workflow writes. The review does not change commercial pricing, plan or module associations, permissions, or schema.
