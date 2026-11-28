# Subscription Portal Administrator Entry

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, existing operator home and operational dashboard |

The user reported that sign-in exposed only the subscription area and wanted the existing company creation and management flows available for local testing. The verified development account had only the SubscriptionManager grant. The local non-tenant account receives the existing Administrator grant through ignored Security development settings. SubscriptionAPI and the UI continue to use the role contracts.

| Concern | Decision and evidence |
| --- | --- |
| Landing | Revise the operator home freeze for sign-in without a usable return target. A session with the existing operations permission opens /admin/overview. Other sessions open /admin. The explicit /admin launcher and the safe return-link rules remain available. |
| Dashboard actions | Keep the existing read-only overview and its list and plan distribution. Surface company and owner creation as the primary existing action. Surface the other assigned workspaces using the same navigation owner as the header. Actions remain visible while the overview is loading or unavailable. |
| Priority indicators | Surface existing recorded Active, Trial and PastDue subscription counts and Interrupted registration count ahead of the complete status groups. Read the existing status rows without a new API or business calculation. Keep a missing row distinguishable from a recorded zero. |
| Registration status | Link each registration status to the queue with its existing status query parameter. The queue and overview already share the status enumeration and the Interrupted definition. Other status sections retain their worklist links. |
| Presentation | Reuse the portal feature title, workspace panel and shared navigation. Use a single dashboard content scroller and bilingual text. The operator requested web design references and a richer visual hierarchy. Place the KPIs above the focused subscription-status bars and plan table. Put the assigned workspaces in a side column on wide screens. The bars scale to the largest recorded status count and each displays its exact count in text. The earlier overview contract records Speed C0762 and Odoo Rental Order Dashboard evidence. The local Angular ERP DashboardCards component confirms the linked status-list pattern. The layout is informed by [Carbon's dashboard guidance](https://v10.carbondesignsystem.com/data-visualization/dashboards/) and the [shadcn dashboard example](https://ui.shadcn.com/blocks/dashboard). |
| Scope | No new portal API, financial calculations, new state transitions or schema actions. Existing dashboard aggregate performance is unchanged. Style, reactive links and route behavior follow UI1, UI3, UI24, UI26 and UI27. |

Verify landing with and without the existing operations permission, the exact registration status filter, the visible actions, existing reauthentication and the scoped production build and lint.
