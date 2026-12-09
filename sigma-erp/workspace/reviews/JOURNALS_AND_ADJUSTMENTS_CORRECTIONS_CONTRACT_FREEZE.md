| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Approved | 2026-12-07 |

# Journals and Adjustments corrections

Implement the confirmed findings in the [end-to-end review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md). The owner selected rejection of regular amortization coverage before funding on December 7. The posted source date is the inclusive lower bound, checked by the schedule writer and by source revalidation before recognition. Existing history is retained. The posted/Pending sample is a separate provenance review with no authorized status conversion rule.

| Slice | Contract and owning evidence | Acceptance |
|---|---|---|
| Accrual preparation and approval | BE15 and Master4. Preserve the prepared display row when its amount is unknown. Only valid rows feed the snapshot. Treat the first dated, posted journal pair as approval output. Keep the reviewed draft fingerprint and block unrelated edits or replacement links. | Valid rows and visible issues coexist. A completed approval records both links; changed source data, missing links or wrong journal identity remains blocked. |
| Provision definition and posting | BE8/14 and the existing monthly posting contract. Share line text bounds with the posting validator and enforce the ledger amount limit on the balanced template total at definition save. Keep posting-time revalidation. | Sublookup 150 and description 1,000 are accepted at the boundary. Overlong fields and out-of-range totals are rejected before occurrences are written. |
| Amortization funding | BE3/15 and UI19. The source amount is a decimal in the domain and an exact JSON string on the existing source endpoint. Both Angular consumers keep that text. The ordinary coverage boundary uses inclusive calendar dates from the existing bill and opening journal sources. | The exact last cent survives the picker and reaches the existing amount comparison. Coverage on the funding date is valid. Earlier coverage is rejected before save or recognition. |
| Plans register and guide | UI17 topic 03 and the shared date utilities, using the two-month range as in the Workshop Job list. The existing group reader registers the custom plans route. The bilingual guide describes required mappings and ledger direction. | Initial query and Reset send the full current month. Explicit clear permits all dates. The Plans topic is reachable from the group guide. |

No model or schema migration is required. The source endpoint's two consumers, the affected definitions and the approval boundary are reviewed together. Scoped builds, regression tests and changed-file lint precede source reconciliation. Browser and operational posting acceptance remain owner checks.
