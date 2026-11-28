# Subscription Portal Super Administrator Design

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, authenticated portal shell and operations dashboard |

The owner explicitly chose the platform administrator interface in the ERPSYSTEM Angular project as the design reference. This revises the overview design in the administrator entry freeze. The prior Speed and Odoo functional evidence and the portal authorization and API contracts still govern the work.

| Concern | Reference and target |
| --- | --- |
| Shell | ERPSYSTEM ApplicationFrame and MainShell use a short primary toolbar, expandable desktop navigation and small-screen drawer. Adapt the structure in the portal LayoutComponent with a single permission-filtered sidebar, current-route indicator and localized disclosure. Keep theme, language and sign-out in the toolbar. Apply UI1, UI25, UI26 and UI27. |
| Header | ERPSYSTEM DashboardPage has a compact page header with tenant management prominent. Reuse the portal FeatureTitle, expose existing company directory and company creation actions, and keep refresh available. Apply UI3. |
| Dashboard | Adapt the compact six-metric grid and paired surface cards from DashboardPage and dashboard-layout. Use total companies, active subscriptions, trials, past-due subscriptions, interrupted registrations and new quotes from the existing recorded groups. |
| Subscription overview | Adapt the reference segmented status bar and count legend. Use total subscription records, exact status counts and proportional segment widths. Maintain the plan table and related worklist links. Keep registration statuses linked to the existing filtered queue. |
| Data coverage | ERPSYSTEM also shows capacity, upcoming expirations, recent tenants and geography. Sigma's current dashboard response supplies status groups and plan distribution. Use the existing company, registration and quote panels in the corresponding workspace positions. New data contracts and geography are outside this design change. |
| Delivery | Scope colors to authenticated routes. Preserve RTL, light and dark modes and one content scroller. Preserve entry routes, semantic feedback, authorization and data. Update the bilingual guide. No API, mapper, financial or schema change. |
