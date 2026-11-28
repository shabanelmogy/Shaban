# Completed Registration ERP Sign-in Handoff

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Existing Angular registration tracker and MVC result presentation |

The registration result already returns a saved subscription code, administrator email and identity username. The ERP Angular form requires subscription code, email and password. Security's `ConsoleLoginAsync` resolves the code and finds the user by email before checking the password. The current result lists these values among technical details without separating the first sign-in action. Existing registration, read permission and no-store contracts govern the handoff.

| Concern | Decision |
|---|---|
| Create | Explain next to the administrator email that the ERP sign-in uses this value. Preserve the separate identity username input, form validation and save request. |
| Completed result | After recorded activation, show a dedicated ERP sign-in section when both the saved code and email are present. Place it before technical identifiers. Show the saved code and email once, with guidance to open the ERP sign-in page and use the password already set for the account. If either value is absent or setup is incomplete, preserve the ordinary result and recovery display. |
| Copy | In the Angular tracker, an explicit button copies the two labeled fields to the local clipboard. Announce success or explain how to copy manually if the browser cannot perform the operation. Do not include passwords, account IDs or references in the copied text. The MVC result supports direct text selection. |
| Access and routes | Keep the current Angular read-onboarding permission and MVC administrator policy. Use the same registration reference for direct and quote-backed setup. Data comes from the existing protected response. The operator guide covers the saved setup result. Do not infer a deployment-specific ERP URL or claim current sign-in health from the registration record. |
| Shape and cost | Existing routed read-only tracker and MVC result. Use the portal's shared summary grid, theme tokens and current scroll region. No API, database, authorization, route or pricing changes. |
| Verification | Exercise active and incomplete result branches, successful clipboard output, blocked clipboard and registration filter/recovery regression in the existing Angular route harness. Verify scoped Angular and Razor builds and changed-file lint. Browser sign-in and clipboard permissions on the deployed origin remain acceptance checks. |

The Speed Tenants guide, R0037 and dated C0291 reflect the separation of the company worklist and account actions. The pinned Odoo Rental customer handoff reference illustrates keeping guidance with the completed operation. Sigma's own ERP login and Security sources determine the verified fields. No screenshot was supplied.
