| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-07 |

# Purchasing and Suppliers findings

Scope is the five open findings in the December full-stack review. The completed
bilingual guide correction is the baseline. The review's Speed and pinned Odoo
evidence remains applicable. These repairs follow existing Sigma contracts.

| Concern | Owning contract and implementation |
|---|---|
| Native approval, Master4 and BE8/15 | Allow only the two server-owned BillDetail posting outputs on a retained same-tenant line of the bill being natively approved. Normalize those outputs in the revision hash without changing the initial null representation. Other line edits still invalidate review or block the approval save. |
| Lifecycle, Master4 and UI7 | Approval source status shows Voided for the three scoped purchasing document types where the flag exists. Retain persisted approval and decision history. A voided record has no policy start or decision action. Return grid shows the void flag separately from approval and supports a boolean grid filter. |
| List sorting, UI5 and BE9 | Keep the inherited default order. The four advertised sort headers send their actual data fields and direction. Server ordering precedes paging with the existing ID tie-breaker. |
| Lookup recovery, UI2/22 | Bind permission-scoped Branch and Supplier cache watchers before their first read. Keep eligible filters and retry failed sources through the shared status component. |
| Goods capacity, BE8/14 | Group existing receipt, bill and return data by the corresponding IDs once. Save and approval validate only selected receipt details plus relevant header-level inconsistencies. Keep company-wide capacity, pending reservations, source proofs and locks. |

Sequence is approval persistence and status, return grid and lookup recovery,
then bounded goods writes. Verify against a new draft without posting snapshots,
native and policy-enabled approvals, void and active reads, first-page and
later-page sorting, failed lookup retry and competing return reservations.
No migration or experimental-row backfill is required.
