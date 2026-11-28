# Trial review and company archive

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |

The owner approved converting public submissions through the existing company administrator registration and archiving companies with restoration. This extends the public trial and company disposition decisions in the CustomerMVC parity contract.

| Concern | Contract |
| --- | --- |
| Public intake | Keep the current rate-limited POST and fields. Reserve the company address and save one pending company with the optional requested plan and request type. No term or account is created at submission. |
| Review | A protected pending requests workspace uses the company directory grid, search, URL paging and existing detail. An operator with onboarding read, create and resume opens the existing step form, prefills submitted company/contact information, keeps the company address fixed and selects an eligible plan. |
| Approval | A dedicated company-scoped POST binds the company to its server-owned GUID. One onboarding and one draft term are saved on the original company, then the existing leased, retryable identity and ERP provisioning runs. A trial uses the positive trial-day allowance of a published ERP plan at reservation, including a plan with a price after the trial. The trial records no charge, invoice, payment or automatic renewal. Setup-only requests use normal free registration. Trial dates start on the UTC activation day after both services confirm activation. Failed or retried requests retain the original company, registration and draft term. |
| Company archive | An archival timestamp is independent of tenant and subscription status. Default directory excludes archived records, a dedicated archive view includes them, and direct company links and all related records remain available. Reject archive while a nonterminal term or unfinished onboarding exists. Archive and restore are idempotent, require onboarding read plus create, and log the operator. Restore does not initiate provisioning or billing. |
| Screen ownership | UI 01 for both directory variants, UI 03 for existing step form, shared confirmation for archive/restore. Existing tables, filters, paging, field controls and bilingual operator guide own presentation. Speed host tenant route supports URL filter context. Odoo rental reference adds no platform onboarding or archival invariant. |
| Data | Add nullable request fields and archive timestamp to Tenant and nullable approved trial duration to TenantOnboarding. Existing records have null values and keep their existing behavior. No historical or inferred request conversion. |

Implementation order: verify public submission and reserved address, integrate the existing onboarding lease and completion, then add directory scopes and reversible archive. Verify the real permission boundaries, ingress method pairs, UTC trial dates, retry, archive eligibility and the additive hosted migration. The grid displays company, address and company state from `PortalTenantRow`; search remains limited to company/address and the existing state filter. The approval form uses the existing company/contact fields, server-owned address and reference, an eligible plan, username and password confirmation. No raw admin password or client-supplied dates or prices are persisted.
