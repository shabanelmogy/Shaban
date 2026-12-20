# Z5-20261220-10 — post-deployment hosted smoke test

Date: 2026-12-20
Environment: HostedDevelopment trial sites
Backend commit: 7af519001820f541c2976ba8d393337defe9b65b (Test)
Frontend commit: 3e69acee4aabb7f9ddd0266067ca373a294091b (master)

## Deployment

`Publish-Trial.ps1 -Deploy` published all five sites successfully. Web Deploy reported zero warnings.

## Hosted checks

- Frontend 75: HTTP 200
- ServerAPI 74 root Swagger: HTTP 200
- ServerAPI 74 `Authorization/me` without a session: HTTP 401
- Security 81: HTTP 200
- SubscriptionAPI 10: HTTP 200
- CustomerPortal 14: HTTP 200

## Authenticated demo smoke test

Account: subscription `101007`, demo admin `string1005@string1005.com`

- Login through Security: 3/3 HTTP 200
- `Authorization/me` through ServerAPI over the active HTTP trial endpoint: 3/3 HTTP 200
- `Authorization/workspace`: HTTP 200
- Company and branch select data: HTTP 200
- Desktop dashboard at 1366×768: passed
- Mobile dashboard at 390×844: passed. Sidebar collapsed, filters compacted, cards and figures remained visible without horizontal layout failure.
- Browser console errors during the smoke test: none

Timing samples, login then access restoration:

| Attempt | Login | Access |
| ---: | ---: | ---: |
| 1 | 1015 ms | 822 ms |
| 2 | 818 ms | 813 ms |
| 3 | 801 ms | 866 ms |

## Remaining status

This is a hosted demo-admin smoke test. A restricted-role account and independent financial/external approval remain open. ServerAPI 74 is intentionally HTTP in this trial environment and currently rejects HTTPS.

## Hosted HRM UI verification

- Process Payroll route loaded successfully. Processing December 2026 loaded the saved approved revision with 12 employee rows and totals of Basic 24,000.00, Allowances 9,600.00, Gross 33,600.00, and Net Pay 33,600.00. The Save action stayed disabled because the revision is already saved and approved.
- Pay Slips route loaded 12 approved slips for December 2026. View / Print opened a pay-slip dialog showing the salary month, overtime month, revision, approval state, payment state, line items, and Print action.
- Final Settlement Process route loaded with its required staff and last-working-day inputs. No unintended calculation or save was triggered.
- Browser console errors and warnings during HRM route checks: none.

## Permission-boundary status

- The hosted tenant contains an active demo user `test` with role `Test`.
- The admin access inspection endpoint reports only `IndividualPartner.View` and `IndividualPartner.Create` as effective permissions for that role.
- Unauthenticated access to `Authorization/me` is rejected with HTTP 401, while the tenant-admin session restores access with HTTP 200.
- The limited user password was reset through the authorized tenant-admin identity action for this trial. The credential is intentionally omitted from the evidence file.

## Restricted-user browser verification

- The existing demo `Test` user was provisioned with a new trial password through the tenant-admin identity reset action. The password is intentionally not stored in this evidence file.
- Login through the hosted ERP UI succeeded and opened the Individuals function as the available landing function.
- The restricted navigation exposed Customers and Administration only.
- Direct navigation to `ProcessPayroll` showed the Workspace access page with the message that the account does not have permission to open the requested function.
- The restricted-user boundary test passed without creating, editing, approving, or paying any ERP document.

