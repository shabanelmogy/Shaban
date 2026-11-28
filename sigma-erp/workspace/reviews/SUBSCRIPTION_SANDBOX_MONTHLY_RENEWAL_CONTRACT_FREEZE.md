# Subscription Sandbox Monthly Renewal

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Hosted Sigma development data exercised through the local development services |

The owner selected one monthly renewal at the saved plan price, AED, and full bank-transfer confirmation by a platform operator. Store a non-tax sandbox charge outside the finance invoice, payment, accounting, and revenue tables. Use an action panel in subscription details. The platform requires both finance read and subscription management grants and an enabled development-only switch.

| Concern | Decision |
| --- | --- |
| Eligibility | Existing active or expired monthly term on an active published ERP product, active edition, and positive-price active plan. Capture and compare the current end date. Check the stored term, plan, and current sibling terms before accepting settlement. |
| Amount | Snapshot the plan base price as an exact decimal string with currency AED. The amount excludes taxes, fees, discounts, and pro-rata calculations. The flow accepts one full transfer and requires its bank reference and exact amount. |
| Effective dates | Extend from the later of the current term end day and confirmation day, using one calendar month and UTC. The persisted charge is actionable only while its anchor term and plan match. Record renewal history and audit in the same save as confirmation. |
| Replay | Identify a charge by subscription and original term end. Return the same unpaid charge if issue is retried. Replaying the same confirmation returns the stored result. Refuse a conflicting transfer identity or stale term. SQL unique indexes protect issue and bank transfer identity. |
| Migration | Add a dedicated sandbox renewal table. Preserve existing invoicing schema and data. Use the scoped additive migration with a dedicated SubscriptionAPI history table on the existing development database. |
| Deferred transitions | Initial paid activation, provider settlement, legally issued invoices, refunds, proration, and upgrades or downgrades require their own operating rules. |
