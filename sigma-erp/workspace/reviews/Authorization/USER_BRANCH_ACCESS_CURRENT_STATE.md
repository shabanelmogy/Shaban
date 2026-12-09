# User branch access

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | 2026-12-07 |

The [branch selection and access review](../CURRENT_BRANCH_FULL_STACK_REVIEW.md) records the latest cross-stack evidence. The [frozen access contract](USER_BRANCH_ACCESS_IMPLEMENTATION_CONTRACT_FREEZE.md) owns View, Record, Transfer, source/destination requirements, default eligibility, protected owners and intentional last-grant withdrawal. The [older reconciliation](USER_BRANCH_ACCESS_FINAL_RECONCILIATION.md) retains the November 15 default-branch column, November 7 domain handoffs and historical acceptance limits.

The review found gaps in open administrative dialogs, warning on last withdrawal, recovery after losing the last branch on a mounted route, selection during failed or overlapping refresh, existing-user default preservation, and refresh after branch maintenance. Development subscription 1007 has 17 active branches and seven linked active users without the protected ERP owner role, each with one readable branch. No direct recording or transfer grants were present. Stored defaults and working preferences passed the branch availability checks.

The seven approved corrections are implemented and recorded in the [implementation reconciliation](../CURRENT_BRANCH_FULL_STACK_REVIEW.md#implementation-reconciliation). Pending items include scenario acceptance in the running application, representative ordinary-user recording and transfer data, and rendered bilingual and keyboard checks.
