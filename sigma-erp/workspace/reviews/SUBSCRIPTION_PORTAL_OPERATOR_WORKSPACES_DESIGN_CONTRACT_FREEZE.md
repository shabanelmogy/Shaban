# Subscription Portal Operator Workspaces Design

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier L, company directory and details, company registration, registration worklist and tracker, and subscription workspaces |

The owner supplied the ERPSYSTEM platform administrator design as the implementation reference. The earlier shell and dashboard update left the operational pages on the portal's initial templates. This change applies the approved reference to the operational routes. The existing company directory, registration and subscription-lifecycle contracts remain authoritative for data and permissions. Their Speed guide, dated code and Odoo functional evidence apply.

| Concern | Reference, owner and decision |
| --- | --- |
| Directory and list presentation | ERPSYSTEM TenantManagementPage and TenantCollectionView group view controls and create action in the header, separate criteria from results, and support grid and cards. Reuse Sigma FeatureTitle, workspace filters, native table and PortalPager. Company list columns and cards use Company, Address and Status from company, subdomain and status, with id for navigation. Subscription list keeps Company, Plan, Status, Term end and Next billing from company, plan, status, endDate and nextBillingDate, with id for navigation. Existing queue fields remain unchanged. |
| Collection state | Copy the existing Sigma registration queue URL-state approach for the directory and subscription list. Persist search, status and the 1-based page. Only the company directory adds a cards view parameter. Switching presentation does not request data. Preserve state through record drill-down and back links. Keep existing filters, page size and ordering. |
| Registration editor | ERPSYSTEM TenantEditorWorkspace uses a title, main form and draft summary. Keep the Sigma three-step flow, existing StepForm owner and reference recovery. Put the form in a surface, add a read-only live summary with company, address, plan and administrator email only, and stack the panels at narrow widths. Keep the existing validation, step gates, submission, fields and payload. Never include a password in the summary. |
| Details | Apply the reference surface grouping to the company details, registration tracker and subscription details using the fields already supplied. Preserve the ERP usage action, recovery links, subscription commands, confirmations and history. Status text remains visible with a semantic visual treatment. |
| Route and data | Existing authenticated routes, scope, API, filters, direct operational reads and write contracts apply. No new backend calls, financial calculations, mapping or schema. UI1, UI3, UI4, UI6, UI12, UI22, UI24, UI26 and UI27 own shared rendering and access. |

Verify the collection state links and card mode using the actual Angular routes, the registration summary and existing submission recovery, production build and changed-file lint. Keep browser and mobile visual acceptance pending absent a requested browser run.
