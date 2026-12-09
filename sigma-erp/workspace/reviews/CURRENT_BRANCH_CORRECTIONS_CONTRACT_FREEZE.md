# Branch selection and access corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Source | [Branch full-stack review](CURRENT_BRANCH_FULL_STACK_REVIEW.md) |

| Concern | Canonical owner and accepted behavior |
|---|---|
| Branch catalog | UI shape 01 and BE pattern 1. The Branches list keeps the shared filter/data table and opens the modal editor. Its local catalog mutations refresh session access through CurrentAccessService after success, so the selector and opt-in reference cache can receive the new revision. |
| Permission while the dialog is open | UI13 access while open and UI26. Branch-user administration is a TenantAdmin action. EditorDialog owns hiding its body and disabling primary commands. The administrative read and withdrawal confirmation expire with access. The draft and previously sent save retain their respective lifetimes. |
| Last-grant withdrawal | Existing grant contract permits deliberate withdrawal and protects historical data. The branch-side batch confirms a view withdrawal and states the consequence if it is the last assignment. The patch contains all drafted changes across pages, with the versions each draft reviewed. |
| Session and selection | UI22, UI26 and UI28. A mounted route displays the existing no-branch message and permits retry without dropping the outlet. Mine null clears the selection. Failed Options cannot publish capabilities from an earlier revision. A successful PUT crossing a selection revision triggers a fresh read before publishing the resulting selection. |
| Existing-user default | A deliberate empty default survives unrelated changes to grants. Only creation automatically suggests the single granted branch. |

The existing [working branch](CURRENT_BRANCH_API_CONTRACT_FREEZE.md) and [grant administration](Authorization/USER_BRANCH_ACCESS_IMPLEMENTATION_CONTRACT_FREEZE.md) endpoints, storage and domain permissions apply. The source-only conditional observation about unnamed verified principals remains outside these seven confirmed defects. The ordinary issuer supplies a name.
