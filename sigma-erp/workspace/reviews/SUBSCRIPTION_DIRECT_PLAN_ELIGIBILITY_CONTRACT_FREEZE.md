# Direct Registration Plan Eligibility

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

The lifecycle contract defers paid activation until settlement is defined. The catalogue contract permits new zero-fee public plans and preserves existing public records. The direct onboarding workflow activates identity and ERP without recording payment. Apply those boundaries to explicit signup eligibility while keeping discovery separate.

| Concern | Decision |
|---|---|
| New registrations | Use a single server query for both plan dropdowns and new direct or quote-linked registrations. Eligible plans are published, public and active with public active parent edition and active published product. Require monthly, quarterly, semiannual or yearly billing and zero base, yearly and setup charges. A null yearly rate is valid. |
| Recovery | Keep the saved plan and term of the same request. Before resuming an unfinished record, require that its saved plan still has zero charges and its recorded term remains supported and matches that plan. Do not require publication for an already reserved request. An already active request returns its existing result. Reject before external provisioning when a saved plan is ineligible. |
| Transport | Keep the protected Angular registration-plans GET and add a service-authenticated MVC plans GET within the existing tenant-registration surface. Return only ID, name and term. Existing public discovery, internal trials and accepted quote amount semantics retain their current contracts. |
| Test data and guidance | Add an eligible evaluation plan to the existing opt-in empty-database seed owner. Existing data is untouched. The onboarding guide and form identify eligible free plans. No billing, payment, schema or migration changes. |
