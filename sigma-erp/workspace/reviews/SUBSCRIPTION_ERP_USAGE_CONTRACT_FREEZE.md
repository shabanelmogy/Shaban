# Tenant ERP Usage Measurement Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | On-demand, read-only operational measurement on the portal company details screen and the legacy advisory limit check |

| Decision | Evidence and contract |
|---|---|
| ERP ownership | The completed TenantOnboarding record contains the ERP owner ID, Identity subscription ID and registration reference written by the existing provisioning workflow. SubscriptionAPI resolves this tuple from its requested platform company ID. ERP requires the existing service credential and independently verifies the tuple against its User table before reading any counts. |
| Metrics | Count ERP rows for that tenant only. Users require User.Active, and all four measurements exclude deleted and explicitly inactive rows using the ERP nullable flag semantics. Vehicles, branches and drivers use their authoritative ERP entity sets. A valid linked company may have zero rows for a metric. These are operational counts, without billable seat or concurrent enforcement semantics. |
| Report layout | UI20/BE17 bounded detail section with current count and plan limit per metric. Current ERP counts include the observation time and are not cached. The report is requested from Company Details. A missing link, missing applicable plan and an unavailable ERP response have distinct UI states. No individual ERP records are exposed. |
| Plan comparison | A single current Active or Trial subscription with a present plan supplies limits. Current terms follow existing exclusive end-day handling, including TrialEndDate when present. With no unique current plan, show source counts and no applicable limits. An explicitly null limit on a resolved plan means unlimited. |
| Legacy usage | Route the protected calculate operation to live observation without writing placeholder counters. The protected check-limit operation compares nonnegative integer requests against the same measured populations and rejects unsupported metrics or ambiguous plans. It is advisory. Existing stored usage rows remain historical reads. |
| Freshness and transport | Each request captures its own observation timestamp from ERP. The platform verifies returned IDs and complete, nonnegative counts. Server-to-server calls use HTTPS and the configured service credential, without redirects. No observations, cache, schema, periodic job, or enforcement state are introduced. |
| Excluded metrics | Storage, API calls, trips and invoices need approved authoritative source and reporting-window contracts. Their apparent historical zeros are not consumed by the measurement. |
| References | Speed's dated vehicle list and Odoo's pinned Fleet references establish separate operational vehicle records. Sigma's ERP User active checks, entity flags and onboarding tuple define these populations. The Statement of Account report shape informed the read-only table; the sibling portal owns the detail shell and existing bilingual controls. No screenshot supplied. |
