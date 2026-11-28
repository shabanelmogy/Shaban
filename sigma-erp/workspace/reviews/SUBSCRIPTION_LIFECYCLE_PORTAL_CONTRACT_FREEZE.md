# Sigma Portal Subscription Lifecycle Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Operator list, details, history, and administrative transitions within SubscriptionAPI |

| Concern | Contract |
|---|---|
| Read shape | Paged subscriptions, filtered by company, address and status. Show company, plan label, status, term end and next billing date. The details endpoint returns term and tenant state with action eligibility. History pages return action, old/new state, reason, actor and date. Stable sort is descending ID for records and descending action date then ID for history. |
| Access | Existing approved operator session receives subscription management permission. Legacy subscription CRUD and commands require the protected MVC service route. The portal exposes only exact routes and verbs. |
| Allowed state changes | Suspend Active with a reason. Restore Suspended to Active only within its current term. Immediate cancellation applies to Trial, Active, PendingPayment, PastDue and Suspended with an explicit reason. Other source states return a conflict. These commands change platform state without issuing, voiding, refunding or paying an invoice. |
| Renewal | An operator may renew Active or Expired only when the source plan has zero base, setup and yearly amounts. The term uses the existing 1/3/6/12 month policy, anchored to the later of current term end or current UTC date. A required expected term prevents accidental double extension. Paid renewal stays owned by settlement. |
| Trial and plan changes | The existing internal start-trial command accepts a Pending or Expired tenant and an eligible published plan with a positive trial duration, when there is no current subscription and no previous trial. Paid activation, planned cancellation, plan changes with entitlement or financial impacts and scheduling are withheld pending their own contracts. |
| Tenant aggregation | A live Active subscription has precedence over Trial. Fall back to existing provisioning state while provisioning is incomplete. With no applicable live subscription, evaluate PastDue/PendingPayment, Suspended, Expired or Cancelled from the remaining states. A cancelled/suspended secondary subscription never changes a company with another live primary subscription. This administrative state does not revoke ERP credentials. |
| Expiry sweeps | A Trial expires at TrialEndDate where known, otherwise EndDate. Active and Suspended expire at EndDate. UTC day boundaries are exclusive. The opt-in worker calls the same transition owner using bounded oldest-first batches and records Expired once. Registration and billing rules stay separate. |
| Consistency | Require the displayed status and end date on portal commands. Read and write the affected tenant set in one serializable transaction on the relational provider, record a single history row in the same save, and keep an optimistic update guard. Legacy commands use the same domain service. No new table or column. |
| UI and reference | Sigma list with protected read-only drill-down and UI09 action form. Use existing sibling portal title and paging owners. The approved Workshop action reference informs the typed action form. The Speed guide and dated code index contain no corresponding SaaS platform operator lifecycle. The local Odoo rental collection does not own this platform policy. |
