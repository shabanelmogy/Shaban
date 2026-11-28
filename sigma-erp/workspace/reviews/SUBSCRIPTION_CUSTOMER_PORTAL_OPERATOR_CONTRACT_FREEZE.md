# Sigma Platform Operator Onboarding Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

The owner asked to use the existing services, then delegated implementation choices and asked to review the final result. A platform operator is an individually approved non-tenant Security account. The Security configuration key PlatformPortal:OperatorUserIds grants the onboarding permissions to exact immutable Identity IDs. An empty list denies all portal access. The platform deployment identity administrator owns these grants. ERP and service-only provisioning roles convey no portal access. First-release operators can read and resume any platform onboarding record.

| Surface | Rule |
|---|---|
| Security browser route | POST /api/portal/session/login takes username and password. It reuses the existing Identity password and lockout checks and IP rate limit. Success issues a 30-minute audience-isolated opaque bearer credential with no refresh token. Angular keeps it in memory, clears on sign-out or 401, and requires a new sign-in after reload. No password or token is stored in browser persistence. |
| Security internal validation | POST /internal/platform/session/validate uses the existing server service-key filter. Validate credential expiry, current allowlist membership, account tenant scope, current lockout and matching security stamp. Return only the immutable operator ID. Deploy Security with persistent key storage. |
| SubscriptionAPI | Protected typed GET /api/portal/registration-plans, POST /api/portal/tenant-registrations, GET /api/portal/tenant-registrations/{registrationId}, and POST /api/portal/tenant-registrations/{registrationId}/resume. Validate credential with Security before applying the portal operation policy. Require matching ID for resume. Expose only existing plan and direct onboarding contracts. |
| Recovery | Use the existing state, fingerprint and lease writer. Check current status before attempting resume and never send a fresh ID to resume an existing request. Resume re-enters passwords and reuses stored non-secret inputs. Log operator ID, registration ID, operation and result without credentials or contact fields. |
| Presentation | UI shape 03 for the three steps. The details view puts company, administrator, state and next action before technical fields. Language and document direction use the shared bilingual vocabularies. |
| Deployment | Exact proxy path and method allowlist. Publish Angular independently. Keep protected service routes usable by MVC and keep /internal routes out of browser ingress. Configured development/test is required for end-to-end acceptance. |
