# Phase zero · shared rules and environment evidence

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Initial cycle | Z0-20261214-01 · 14 December 2026 · Cairo |
| Reviewer | Codex · source, configuration, existing client artifacts and selected automated tests |
| Candidate | Angular 88c9d3f1 · backend a177d6a8 plus the three test-only changes recorded below |
| Scope | [Wave 0](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [start checklist](EXECUTION_READINESS.md#start) · [attempt index](QA_EXECUTION_TRACKER.md#zero-runs) · [dashboard](QA_PROGRESS_DASHBOARD.md) |

## Decision

**Latest status** · [Cycle 04](#closure) closed phase zero for the trial only. [I12](#profile-test) failed in cycle 03 and the owner deferred Production work. See the [decision and limits](#trial-exit). Earlier cycles retain their original outcomes.

### Cycle 01 decision

The source baseline covers 21 roots and the two additional access entries. The automated checks below use isolated data or local artifacts. The five-site runtime gate remains open. No deployed build IDs, signed fixture manifest, tenant operator or recovery point were supplied by these checks. Do not treat route coverage or individual test counts as acceptance of a complete business case. Wave 1 transactions have not started.

### Findings for the release and data owners

1. **Data isolation.** All three base connection strings resolve to distinct hosted catalog names. The local Development profile enables DatabaseReset and the inspected user-secret overlays do not replace the connection strings. Local process execution alone would not prove database isolation. Confirm the effective database, tenant and approved recovery point before any live test. No application database connection, reset, migration, provisioning or posting was performed.
2. **Entitlement scope.** Security [checks the subscription before token issue](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Security/Services/IdentityAuthenticationService.cs#L210) for a company identity. ServerAPI has a separate [plan switch](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/ErpPlanAccess.cs#L42). Development enables one Workshop mapping. Neither HostedDevelopment nor Production sets Enabled or a resource map in the reviewed files. The inspected private trial overlay contains the integration section only. The [default switch](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/ErpPlanAccessOptions.cs#L5) is off. Confirm the intended rollout and any host override before accepting module restrictions. Enabling the switch with no usable map produces an unavailable result. Successful decisions may be cached for 60 seconds. Recheck after expiry. No live enforcement claim.
3. **A read can write.** An authorized administrator reading months for an open year can [insert missing months](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/MonthClosing/MonthCloseService.cs#L90). Treat this action as a write for fixture selection and rollback. Non-admin and closed-year reads return persisted months. The close action also [checks depreciation](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/FiscalYearService.cs#L511). Use an isolated copy and verify the open/closed and concurrent paths.
4. **Temporary host dependency.** The [platform test project](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj#L22) references CustomerMVC even for a filtered build. Resolve the build dependency and legacy tests before removing MVC. Its views remain outside the active acceptance count. The active portal still needs a verified landing route for retained links.

<a id="profiles"></a>

## Profiles and clients · I01, I09 and I12

| Evidence | Result | Limits |
| --- | --- | --- |
| Development | Ten configured origin comparisons matched. ERP and portal clients point to the local APIs. Security and ERP agree on the subscription destination. The three local integration keys were present, matched and met the length check. | Host overrides, DB isolation and running sessions remain unverified. |
| HostedDevelopment | Ten destination comparisons and four browser-origin checks matched. Sites 75 → 74 use HTTP. Sites 14 → 81 and 10, 75 → 81, 74 → 81 and 10, 81 → 10 and 10 → 81 use HTTPS. Provisioning from 10 to 74 uses HTTP. | The private trial file parsed and the integration key met the configured minimum. No package upload, IIS inspection or request to any hosted site. Temporary HTTP remains outside production acceptance. |
| Existing hosted client output | Found all 15 local script/style references for ERP and all 9 for the portal. Main output contains the expected API origins. Both have an index fallback. The ERP file had no redirect rule. No matches for the three checked private setting identifiers in top-level JS bundles. | Pre-existing output has no verified release identity. This narrow check cannot establish the absence of other sensitive material. |
| Production | All ten configured service destinations use the expected HTTPS origins. ERP and Security match their three expected browser origins. SubscriptionAPI enables its [direct portal CORS policy](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.SubscriptionAPI/Program.cs#L22) only in HostedDevelopment. | The fourth direct-host comparison does not apply to same-origin proxy mode. Confirm the actual production proxy and effective API profiles. No verified ERP production client package at the inspected standard output path. |

The ten comparisons cover two ERP destinations (Angular and provisioning), five identity destinations (login, refresh, portal, ServerAPI and provisioning) and three SubscriptionAPI destinations (portal, ERP and Security). Origin comparison excludes path and response. The four hosted rules cover ERP allowing 75, Security allowing 75 and 14, and SubscriptionAPI allowing 14. See the [hosted portal interceptor](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGmaCustomerPortal/src/app/modules/shared/interceptores/hosted-api.interceptor.ts#L6), [ERP client profile](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/environments/environment.prod.ts#L4) and [five-site publish map](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.PublishAll/Publish-Trial.ps1#L17). No key, database address, account or raw traffic is reproduced.

<a id="intake"></a>

## Root intake and absence handling

A TypeScript syntax-tree check matched all 68 route registrations to path and component class or redirect declaration at the indexed location. There are 62 component registrations and 6 redirects. All 27 Settings child keys matched the matrix. The counts of 946 field entries across 35 groups agreed with the field inventory. This count check does not prove all fields are effective. Links in the last column of the [screen tracker](SYSTEM_SCREEN_REVIEW_TRACKER.md) retain the relevant K and core cases.

| Root | Routes | Evidence | Source behavior and next comparison |
| --- | ---: | --- | --- |
| <a id="z01"></a>[/access](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-access) | [1](ROUTE_AND_MENU_INVENTORY.md#area-access) | Identity and tenant selection · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/CurrentAccessService.cs#L56) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L645) | The user must match the authenticated identity and subscription. No linked branch has a distinct recovery state. Verify a restricted user after a scope change. |
| <a id="z02"></a>[/auth](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-auth) | [8](ROUTE_AND_MENU_INVENTORY.md#area-auth) | Company sign-in · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Security/Services/SubscriptionAccessClient.cs#L15) · [Screen](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/auth/auth.component.ts#L1) | Security distinguishes an expired or refused term (403) from an unverifiable one (503). Compare login and recovery with the ERP session. Registration and password recovery are separate modes. |
| <a id="z03"></a>[/AccountSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountsetting) | [1](ROUTE_AND_MENU_INVENTORY.md#area-accountsetting) | Account classification · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/AccountTypeDefinitionService.cs#L52) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L574) | Invalid type or absent definition stops the update. Compare placement in the account tree and the statement after reclassification. |
| <a id="z04"></a>[/LinkAccounts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-linkaccounts) | [1](ROUTE_AND_MENU_INVENTORY.md#area-linkaccounts) | Account links · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/LinkAccountsService.cs#L77) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L575) | The editor collapses duplicate reads and adds required rows. An empty row is not proof of a posting link. Require account resolution on the consuming voucher independently. |
| <a id="z05"></a>[/FinancialReportSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-financialreportsettings) | [1](ROUTE_AND_MENU_INVENTORY.md#area-financialreportsettings) | Report options · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/FinancialReportSettings/FinancialReportSettingsService.cs#L34) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L571) | Missing configuration yields a template based on eligible types. Duplicate configuration is a failure. Check statement membership after save. |
| <a id="z06"></a>[/Account](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-account) | [2](ROUTE_AND_MENU_INVENTORY.md#area-account) | Account tree · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/ChartOfAccounts/AccountService.cs#L46) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L573) | Subaccount creation rejects a blank name or missing parent. Compare cost-center flags with posting prerequisites. D06 is still open. |
| <a id="z07"></a>[/FiscalYear](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fiscalyear) | [1](ROUTE_AND_MENU_INVENTORY.md#area-fiscalyear) | Financial year · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/FiscalYearService.cs#L118) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L569) | Overlapping ranges fail. Missing periods cannot be closed. Separate list access from administrator close eligibility. |
| <a id="z08"></a>[/MonthClose](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-monthclose) | [1](ROUTE_AND_MENU_INVENTORY.md#area-monthclose) | Month close · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/MonthClosing/MonthCloseService.cs#L29) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L570) | Missing year fails. A verified administrator reading an open year can persist missing months. Other readers receive stored rows. Use a disposable copy for this path. |
| <a id="z09"></a>[/BillSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-billsettings) | [3](ROUTE_AND_MENU_INVENTORY.md#area-billsettings) | Bill rules · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Billing/Settings/BillSettingsService.cs#L15) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L309) | The list projects cost-center and custom-field requirements. No consumer precedence follows from a missing list row. Compare account and purchase rules under D06. |
| <a id="z10"></a>[/LeaseCostSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecostsetting) | [1](ROUTE_AND_MENU_INVENTORY.md#area-leasecostsetting) | Lease costs · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Lease/CostSettings/LeaseCostSettingService.cs#L38) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L298) | Invalid make or model fails. An absent saved setting fails edit. Compare a new quote and retained agreement independently. |
| <a id="z11"></a>[/AccountLinking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountlinking) | [2](ROUTE_AND_MENU_INVENTORY.md#area-accountlinking) | HR account links · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/LinkAccountsController.cs#L24) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L576) | The HR endpoint accepts only HR replacement scope. The generic legacy path checks administrator status for HR. Check payroll consumption with one missing link. |
| <a id="z12"></a>[/HrmSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrmsetting) | [2](ROUTE_AND_MENU_INVENTORY.md#area-standalone-hrmsetting) | HR settings · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/HRM/Settings/HrmSettingService.cs#L19) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L649) | Malformed pay structure returns a failure. A missing singleton and an invalid structure require distinct handling. Compare both editors and D07. |
| <a id="z13"></a>[/EmailTemplates](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-emailtemplates) | [1](ROUTE_AND_MENU_INVENTORY.md#area-emailtemplates) | Email templates · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/CustomersAndCommunication/EmailTemplateService.cs#L65) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L649) | Missing template returns its requested type with empty body. Confirm permissions and template selection before using an isolated delivery stub. |
| <a id="z14"></a>[/Branch](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-branch) | [1](ROUTE_AND_MENU_INVENTORY.md#area-branch) | Branch directory · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/CompanyAndMasterData/BranchService.cs#L27) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L351) | Selection includes activity and falls back to branch number for an empty label. No active branch is a separate access failure. Check the current branch after changing scope. |
| <a id="z15"></a>[/CostCenter](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-costcenter) | [1](ROUTE_AND_MENU_INVENTORY.md#area-costcenter) | Cost center · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/CostCenterService.cs#L27) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L577) | Group lookup limits rows to active centers within the requested group. An empty list cannot waive an accounting requirement. Compare historical postings. |
| <a id="z16"></a>[/Currency](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-currency) | [1](ROUTE_AND_MENU_INVENTORY.md#area-currency) | Currency · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/CurrencyService.cs#L52) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L649) | A missing base prerequisite blocks the relevant operation. Compare saved precision and base currency with the financial policy before voucher entry. |
| <a id="z17"></a>[/ExchangeRate](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-exchangerate) | [2](ROUTE_AND_MENU_INVENTORY.md#area-exchangerate) | Exchange rate · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/CurrencyController.cs#L21) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L649) | Currency owns the rates API. Missing dated quote fails and a stale version conflicts. Selection alone does not establish posting eligibility. |
| <a id="z18"></a>[/Role](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-role) | [5](ROUTE_AND_MENU_INVENTORY.md#area-role) | Role workspace · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/RoleController.cs#L7) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L352) | Tenant administrator policy also governs the API. Check the current permission snapshot after a role change and a denied action. |
| <a id="z19"></a>[/User](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-user) | [3](ROUTE_AND_MENU_INVENTORY.md#area-user) | User workspace · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/UserController.cs#L7) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L353) | Tenant administrator policy governs management. Verify identity linkage, saved branch grants and effective activity on the next access read. |
| <a id="z20"></a>[/ApprovalDocuments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-approvaldocuments) | [1](ROUTE_AND_MENU_INVENTORY.md#area-approvaldocuments) | Approval inbox · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/DocumentApprovalController.cs#L20) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L357) | Linked users can reach the entry. Catalog, documents and decisions have separate checks. Availability of a task is not authority to decide it. |
| <a id="z21"></a>[/Settings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-settings) | [29](ROUTE_AND_MENU_INVENTORY.md#area-settings) | Company settings · [API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Settings/SettingsCommonModelService.cs#L18) · [Entry](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L356) | Tenant administrator route with separate operational reads. Missing Common data can return an empty entity. Test failure, draft preservation and refresh separately. |

<a id="access"></a>

## Access reconciliation · D11

The [historical adoption inventory](../Authorization/ROUTE_PERMISSION_ADOPTION_INVENTORY.json) has 263 rows, including retired and repeated entries. Comparing normalized root names gives 256 matches among 258 ERP roots. The two unmatched ERP roots are ApprovalDocuments and DataReset. The additional auth and error shells are tracked separately. Of the 21 wave roots, the historical labels are 14 operation-confirmed, 2 resource-only, 2 unknown, 1 context-only and 2 outside the older inventory. These labels do not grant access.

- [ApprovalDocuments](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L357) accepts a linked session at entry. The [inbox API](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/DocumentApprovalController.cs#L20) distinguishes View and ManageApproval. Check assigned, unassigned, view-only branch and stale revision separately. The [four direct approval exclusions](DOCUMENT_LIFECYCLE_MATRIX.md#exceptions) still apply.
- [DataReset](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Controller/DatabaseResetController.cs#L14) uses TenantAdmin independently of the [assignable catalogue](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/ApiPermissionCatalog.cs#L34). Availability and preview are separate. Disabled preview returns 404. No new permission is implied. No reset endpoint was called.
- The [route fallback](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/authorization/route-access-policy.ts#L644) admits tenant administrators on unmatched paths. No explicit matching entry was found for the standalone HR settings, EmailTemplates, Currency or ExchangeRate in the inspected policy. Verify intended ordinary-user access with the owner. The API does expose [email operations](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/ReviewedPermissionOperations.cs#L191) and [currency rate reads](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.ServerAPI/Authorization/ReviewedPermissionOperations.cs#L142). Do not infer an assignable route or an implementation defect solely from those operations.

## Settings and numbering · T20

- [Common read](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Settings/SettingsCommonModelService.cs#L18) uses the [singleton helper](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Shared/Infrastructure/ServiceHelper.cs#L83). Absent data can be a successful empty entity. The client [invalidates on successful save](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/Administration/Settings/services/common.service.ts#L36) and [scopes the lookup cache](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/88c9d3f1d42b86d2037c7a90543808751bf8a2db/src/app/modules/shared/service/reference-lookup-cache.service.ts#L363) by company, user, branch, language and session state. Missing, denied and failed reads need separate observations. A mounted draft and a second tab still require an isolated two-user check.
- [Number settings](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Settings/SettingsDocumentNumberModelService.cs#L17) return null for an absent profile. The [journal generator](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Resolver/Vouchers/JournalsAndAdjustments/Journals/JournalNumberGenerator.cs#L21) reads the latest profile, uses JV and four digits when unspecified, conditionally appends branch code and year/month and starts the tenant counter from issued history. Check [T27](END_TO_END_TEST_SCENARIOS.md#t27) separately. Other document generators need their own evidence.
- The [dated currency quote](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Accounts/Settings/CurrencyService.Rates.cs#L180) requires a single active base, validates precision and selects the latest eligible date on or before recognition. A missing foreign rate is a failure. A selectable currency does not establish posting eligibility.
- Preserve D06, D08, D10, D12 and D15 for the affected comparisons. No precedence, compatibility mapping, threshold or replay rule has been approved through this run.

<a id="tests"></a>
## Isolated execution and retest

The latest observation for each of 419 selected tests was a pass across runs. The 334 BranchAccess cases include ten Payment and Receipt checks. The remaining 85 checks cover the platform and portal. This is a scoped count across revisions. The final build reran 44 cases, including the five earlier failures. The other 290 BranchAccess passes came from Z0-07. The [attempt log](QA_EXECUTION_TRACKER.md#zero-runs) retains the failing observations. No selected case was skipped.

| Area | Baseline and follow-up | Observation |
| --- | --- | --- |
| Platform | Z0-02 · six classes | 56/56 using isolated stores, test hosts and controlled transports. Includes environment destinations, access decisions, session and authorization behavior. |
| Portal | Z0-03 · Node | Proxy 21/21 and IIS rendering 8/8. Covers configuration and retained redirects. Deployed IIS behavior requires a separate check. |
| BranchAccess | Z0-04 to Z0-07 | Initial compilation failed. A diagnostic run temporarily excluded the uncompilable file on the command line and passed 319/322. Rebuilding with that file included yielded 2/2 for migration tests. Running the expanded selection against this binary yielded 329/334. |
| Fiscal and migration | Z0-08 and Z0-09 | Separate output 34/34. Rebuilt at the default location and confirmed the three fiscal failures and two branch tests passed together, 5/5. |
| Closing selection | Z0-10 · 17:54–17:56 UTC | Normal project build and test, exit 0. Fiscal 32/32, migration 2/2, Payment 2/2 and Receipt 8/8. Matched all 44 names to Z0-07 and all five failed names to passing outcomes. Build output contained 31 warning lines, none attributed to the three changed test files. |

### What changed in the test project

All changes are confined to `tests/SiGma.BranchAccess.Tests`. There was no change to application services, migrations, database contents, project exclusions or expected payment or fiscal outcomes.

- **RequiredExecutionBranchMigrationTests.cs** — [original test](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/tests/SiGma.BranchAccess.Tests/RequiredExecutionBranchMigrationTests.cs#L13) referenced the absent `updateauth` type at lines 13 and 35, producing CS0246 even with unrelated filters. The consolidated baseline has no such backfill operations. Two checks now inspect the latest migration target discovered by EF and the current context model without connecting. For Job, LubricationJob, WorkshopMovement and Accident each requires a non-null integer BranchId, no generated or default value, a concurrency token and a required Branch relationship with restricted deletion. No historical upgrade or physical schema was tested.
- **FiscalYearDateBoundaryTests.cs** — the integrity check ignoring deleted, foreign and voided records, invalid-year recheck and completed-year close all reached `CountUncoveredAssetsAsync` with SQLite error 1, missing Asset. Moved the existing empty Asset table definition from the profit-transfer case to common SQLite setup. The three original assertions now run.
- **PaymentWriteScopeTests.cs** — both variants stopped at `UnitOfWork.ExecuteUniqueWriteAsync` while acquiring a relational connection. SQLite also lacks the SQL Server application lock used here. Reused the suite's `InMemoryFinancialWriteScope` for that boundary with the real repository and branch filter. For actor branch 10, customer branch 20 returned `PaymentPartyPurposeMismatch`. Customer branch 10 reached `PaymentMethodUnavailable` for the missing method. Both were the original expected failures. This covers validation before persistence. It does not exercise SQL Server locks, contention, posting or rollback.

### Reproduction

Use the backend checkout with these test edits and restored dependencies, .NET SDK 11.0.101 targeting net10.0 and Node v26.15.0. Run the following PowerShell from the backend root. Keep the three fixture changes in place. No exclusion is required.

```powershell
$platform = 'HostedDevelopmentEndpoint SecuritySubscriptionAccess ErpSubscriptionAccessEndpoint SubscriptionDatabaseConfiguration PlatformPortalSession PortalAuthorization'
$shared = 'DocumentNumberSettingsMapping SettingsCommonEmptyTenant LinkAccountsSaveAuthorization FiscalYearAdministratorAuthorization MonthCloseEndpointAuthorization BillSettingsAccess ErpDocumentApprovalAccessProvider AccountCostCenter BranchAccessSnapshot CurrentBranchDefault ErpPlanAccess FinancialStatementAuthorization FiscalYearDateBoundary MonthCloseAdministrator PartnerCurrency SettingsCostCentersWorkspace FieldsSettingsWorkspace SettingsWorkspaceAdminEndpoint'
$focused = 'RequiredExecutionBranchMigration FiscalYearDateBoundary PaymentWriteScope ReceiptBackendRemediation'
$expanded = "$shared RequiredExecutionBranchMigration PaymentWriteScope ReceiptBackendRemediation"
function Invoke-SigmaSelectedTests([string]$Project, [string]$Cases) {
    $filter = ($Cases.Split(' ') | ForEach-Object { "FullyQualifiedName~${_}Tests" }) -join '|'
    dotnet test "tests/$Project/$Project.csproj" --no-restore --filter $filter
    if ($LASTEXITCODE -ne 0) { throw "Failed $Project" }
}
Invoke-SigmaSelectedTests SiGma.Platform.Tests $platform
Invoke-SigmaSelectedTests SiGma.BranchAccess.Tests $expanded
# Focused retest when only these fixtures change
Invoke-SigmaSelectedTests SiGma.BranchAccess.Tests $focused
node --test SiGmaCustomerPortal/proxy.conf.spec.cjs
node --test SiGmaCustomerPortal/deploy/iis-config.spec.cjs
```

### Checks carried from cycle 01

1. Release and data owners should confirm the effective five builds, isolated databases, synthetic tenant, roles and recovery reference in [ENV-02](EXECUTION_READINESS.md#dependencies). Confirm plan enforcement scope and host overrides.
2. Check I01, I09 and I12 against the running profile, then I02–I05, I07 and I08 with known allowed and denied records. Capture transport status separately from session or data failures.
3. Verify T20 across two sessions and T26 with allowed, denied and unavailable subscription outcomes. Record each applicable variant before accepting any operation. The [voucher pilot](QA_EXECUTION_TRACKER.md#pilot) remains open.

<a id="runtime"></a>
## Five-site runtime check · Z0-20261214-02

**Decision on 14 December 2026.** All five components ran together on loopback against isolated SQL Server databases. The local subscription decision and recovery checks passed. The five public sites were also reached individually. Authenticated hosted acceptance remains blocked by [ENV-02](EXECUTION_READINESS.md#dependencies). Successful local results cannot prove which databases the deployed services actually use. No hosted login, tenant operation, deployment or change to application source or settings was made in this cycle.

Codex ran the checks from approximately 18:00 to 18:13 UTC, 20:00 to 20:13 Cairo. See the [runtime attempts](QA_EXECUTION_TRACKER.md#runtime-runs). Earlier Z0-01 through Z0-10 refer to the previous cycle. The 419 automated checks are counted there only.

<a id="isolation"></a>
### R01 · Isolation and candidate identity

- Used the same checkout revisions as cycle 01. Ran the two Angular development servers from the working trees and the existing Debug net10.0 builds. Verified the processes bound only to localhost. A separate, newly created LocalDB instance named `SigmaPhase0_20261214` reported IsLocalDB = 1 and zero user databases before setup. Existing LocalDB discovery inspected database names, state and the table count of the existing subscription database only.
- Created three empty QA catalogs in that instance. Used EF model scripts for Identity and ERP. Used the subscription application's schema creation and seed on first start only. No existing data was copied. The test used a fresh schema, so it cannot validate upgrades of older data.
- Used process-only connection overrides, local service URLs, fresh test signing and integration keys, disabled reset, expiry sweep, automatic renewal and warm-up. Verified effective SQL sessions by matching their database, application name and host process to the active listeners before and after service restarts. No connection strings or tokens are recorded.
- Recovery was by recreating synthetic fixtures from the application models in a fresh isolated instance. There was no destructive reset or hosted restore. No import into the existing databases was authorized or performed.

| Project | Development endpoint | Artifact SHA-256 prefix or client mode | Observed store |
| --- | --- | --- | --- |
| Angular ERP | HTTP localhost 4200 | Development server, 88c9d3f1 | ERP and Security via browser |
| ServerAPI | HTTPS localhost 7178 | 9502B6231B04 | QAErp · 440 tables |
| Security | HTTPS localhost 7120 | 3625AB9AF474 | QAIdentity · 8 tables |
| SubscriptionAPI | HTTPS localhost 7142 | 4CC1680DE859 | QAPlans · 27 tables |
| CustomerPortal | HTTP localhost 4201 | Development server and configured proxy, a177d6a8 | Security and SubscriptionAPI through proxy |

<a id="public"></a>
### R02–R04 · Public sites without a session

| Site | Observation | Interpretation |
| --- | --- | --- |
| 14 · Portal HTTPS | Root 200. Browser displayed the sign-in form at /admin/login. All 9 referenced script and style files returned 200 and matched the existing HostedDevelopment package by SHA-256. Main prefix AAC56EECE90F. | Public portal rendering verified. No login submitted. |
| 75 · ERP HTTP | Root 200 without a redirect. The 15 referenced script and style files returned 200 and matched the corresponding local hosted package. Main prefix 67EDC475AECD. | The in-app browser blocked HTTP navigation with ERR_BLOCKED_BY_CLIENT. Direct HTTP checks passed. Rendering in that browser remains unverified. |
| 81 · Security HTTPS | Root 302 to swagger/index.html, destination 200. | The UI route works. The initial no-redirect PowerShell check raised a client exception. A no-follow HTTP client captured the redirect. |
| 10 · SubscriptionAPI HTTPS | Anonymous catalogue GET returned 401 with the portal origin allowed. | Expected rejection before any operator data. |
| 74 · ServerAPI HTTP | The first anonymous GET /Authorization/me did not finish within the 22-second request budget. Two retries returned 401 in 567 ms and 438 ms, both allowing origin 75. | No forced HTTPS observed. The cause of the initial interruption is unknown. These are individual observations, without an approved latency target. |

All four OPTIONS requests returned 204 with the exact requesting origin and the requested method and header allowed. These were explicit HTTP checks against 14 → 81 portal login, 14 → 10 catalogue, 75 → 81 console login and 75 → 74 current access. The two login checks requested POST with Content-Type. The reads requested GET with Authorization. No user credentials or authorization values went to these hosts. The 24 matched files are the JS/CSS references on the two index pages, excluding lazy chunks and server binaries.

<a id="sessions"></a>
### R05–R12 · Isolated application results

| Run | Input and operation | Observed outcome |
| --- | --- | --- |
| R05 · Portal roles | Sign in through 4201 with catalogue access. Read products and plans, try the finance register and repeat the catalogue read without a session. | Session 200. One published 7STARSS ERP product and two plans returned 200. Finance 403 and anonymous read 401. No finance data returned. |
| R06 · Operator | In a separate administrator run, sign in through the browser, open overview, catalogue, provisioning steps and sign out. | Before adding the second tenant, the overview API returned one active company, registration and subscription. The browser showed one active subscription, Professional Monthly, the published product and one completed Create company step. Sign-out returned to login. |
| R07 · Identity outage | Stop only the local identity service after portal login. Read the catalogue before, during and after restarting it with the same test role. | The first timing check was inconclusive. Controlled repeat using the same session returned 200 with one product, 503, then 200 with one product. Browser rendering of the outage was not exercised. |
| R08 · Subscription policy | Check company login while suspended, active, expired and with SubscriptionAPI stopped. Restore the active subscription and service. | Suspended and expired returned 403, unavailable returned 503, all without a token. Active login returned 200. After recovery, branch and catalogue reads returned 200 with the original data. The Workshop resource remained blocked as expected for a plan without that module. |
| R09 · ERP session | Sign in with a branch-scoped account. Read /Authorization/me and renew the session. Reopen the UI, sign out and reload. | The first successful current-access read took 21,768 ms, then 165 ms after refresh. Renewed access succeeded. The browser opened /#/access, retained the assigned branch on reopen and stayed on login after sign-out and reload. No forced expiry or Web Locks fallback was tested. |
| R10 · Tenant and branch boundaries | Alpha has branches A and B with access only to A. Beta has its own branch. Alternate Alpha → Beta → Alpha API sessions, then sign out and switch users within one browser tab. | Each response contained one permitted branch, never B or the other tenant's branch. The browser showed only Alpha QA for Alpha and Other company QA for Beta. Permission counts were 1, 0, 1 in the repeated API check. No report or export was tested. |
| R11 · Common settings | Read before and after granting only the operational common-setting read to Alpha. Compare with Beta. | Initial 403. Alpha → Beta → Alpha returned 200 with an empty entity, 403, 200 with an empty entity. Zero common-setting rows after reads. Concurrent edits and draft preservation remain open. |
| R12 · Localization | A new ERP model had empty localization tables. The browser retained fallback text and offered Retry translations. English runtime read returned 503. | Generated the release catalog with the existing export tool and imported it only into QAErp using the built-in importer. Verified 24,794 keys and 53,339 values. English and Arabic runtime reads returned 200 with success. Neither new browser login showed the warning. |

The localization catalog version starts with `ddc183e3c31d3a60`. On a fresh installation verify the catalog independently of the schema. A case-insensitive PowerShell JSON parser rejected differently cased translation keys. The case-sensitive read succeeded. Import also emitted EF warning 10622 on the Branch and UserBranchAccess relationship. The scoped access tests above passed. Filtered or deleted principal cases need separate evidence.

Fixture preparation for Beta initially hit a composite branch foreign key, then a normalized username uniqueness check. The affected statements were rejected. Correcting the fixture scope and synthetic identity allowed the second login. Final checks showed two ERP users, two branch grants, three branches, two companies and terms, one provisioning step, zero subscription payments and zero journal vouchers. No real registrations, delivery, billing or postings occurred.

<a id="shutdown"></a>
### R13 · Shutdown and remaining scope

Signed out of both interfaces. Stopped the five test processes and verified zero listeners on the five ports. Disabled all three temporary identities, cleared their password hashes and refresh tokens and rotated their security stamps. Stopped the isolated LocalDB instance and removed the temporary catalog export. The three QA databases remain in the stopped instance. No database was dropped. The checked-in connection defaults still point at hosted databases. Do not assume a normal Development launch inherits these temporary overrides.

- Hosted acceptance requires confirmation of the deployed API build IDs, effective database destinations, dedicated synthetic tenant and approved recovery reference. The hosted ERP pair still uses HTTP. No authenticated trial on that pair was attempted.
- Complete the browser outage display, session-expiry fallback, concurrent draft, reporting and export variants separately. Registration and interrupted provisioning in I06 and I11 require their own run. No wave 1 transaction or module sign-off follows from this cycle.

<a id="hosted"></a>
## Hosted trial and remaining checks · Z0-20261214-03

**Decision · 14 December 2026.** Hosted login and data retrieval passed for the two approved test accounts. Database separation by service was confirmed for this trial. Production isolation is still open. The ERP production bundle fails the literal HTTP destination check in I12. The in-app browser could not render hosted 75 over HTTP, so ERP data retrieval below is an API result. See the [attempt ledger](QA_EXECUTION_TRACKER.md#hosted-runs) and [release findings](DEFECT_REGISTER.md#z0-host).

Codex ran these checks from approximately 18:18 to 18:32 UTC. The owner confirmed the hosting environment has only test data and authorized the temporary ERP session over HTTP for reads. Password submission and session renewal used HTTPS on 81. No database writes were issued directly against hosting. Sign-in and renewal update the application's session records. No deployment, configuration change, production activation or change to application or test code occurred in this cycle.

### H01 · Deployed targets and database evidence

Read the deployed IIS application files with the existing publication profiles, without publishing. The first file-level read failed. The site-level read succeeded. The three web.config files selected HostedDevelopment and contained zero connection-string overrides. Base SQL destination, catalog, login and hosted profile matched the corresponding checkout. The private overlays had no connection overrides. The integration key matched across the three sites and the local trial overlay. Only equality was recorded.

| Site | Deployed DLL SHA-256 prefix | SQL tables | Domain markers found |
| --- | --- | ---: | --- |
| Security 81 | 9F1B2E68D4F2 | 9 | AspNetUsers, TenantIdentity |
| SubscriptionAPI 10 | 315303ED4435 | 27 | SubscriptionPlan, TenantOnboarding, SubscriptionPayment, ProductEdition |
| ServerAPI 74 | 89B931DC27AB | 447 | JournalVoucher, UserBranchAccess, SettingsCommonModel, FiscalYear |

Three distinct SQL server addresses, catalogs and logins were observed. Each direct SQL check used encryption with certificate validation and returned the intended database name. None of the listed markers appeared in either of the other two catalogs. The owner confirmed there are no customers. The identity account, active company mapping, ERP actor and one eligible term agreed. A fresh login timestamp in the designated Security catalog and SQL-to-response counts provided additional runtime evidence.

This confirms service separation for the selected trial. There was no independent Production database override in the inspected project profiles. A profile switch alone may reuse the trial catalogs. Machine-wide overrides, production capacity, other applications' connections and a tested restore point were outside this evidence. No destructive tests or outage injection ran on the host.

<a id="host-login"></a>
### H02–H05 · Hosted sign-in and retrieval

| Run | Request and result | Independent comparison |
| --- | --- | --- |
| H02 · Portal | 14 → 81 POST /api/portal/session/login returned 200 twice. Browser login reached /admin/overview and displayed one active subscription. Sign-out returned to the sign-in form. | Portal identity matched the configured operator grant. The session gave access to the protected catalogue on 10. |
| H03 · Data | 14 → 10 GET overview, products and provisioning steps all returned 200 with the expected origin. The browser showed the published 7STARSS ERP product and completed steps. | Both API samples matched SQL for one active company, one active subscription, one product and 14 steps. These checks used existing trial records. No registration was created. |
| H04 · ERP | POST /auth/consolelogin on 81 with origin 75 returned 200. GET /Authorization/me on 74 returned 200 for the expected company and administrator. The current branch appeared among 17 branch options. | The count matched SQL for active branches. Common settings returned 200 with data and SQL had one live row. Arabic localization returned 200 with a populated RTL dictionary. |
| H05 · Renewal | Refresh on 81 returned 200. The renewed access read on 74 returned 200 with the same company and ERP user. | The protected calls returned the expected origin. Direct HTTPS attempts to 74 and 75 were reset. No browser-originated authenticated navigation on 75 is claimed. |

**Timing observation.** Portal overview took 32,982 ms on the first request and 715 ms on repeat. ERP current access took 28,008 ms and 1,092 ms after renewal. Both initial successes exceeded the earlier 22-second diagnostic budget. This may explain the earlier timeout but does not establish the cause. No latency threshold was approved.

<a id="profile-test"></a>
### H06 · I12 production artifact check

Built both clients with their production configurations to separate temporary directories. The portal completed with zero warning lines and the ERP with seven. The two builds resolved all 8 and 14 index JS/CSS references respectively. The portal's 70 JS files contained only HTTPS site origins. Among 708 ERP JS files, `chunk-5MR7XSOI.js` contained both HTTP and HTTPS addresses for 74. The selector uses HTTPS by default and switches with SIGMA_HOSTED_DEVELOPMENT. This fails the requirement that no trial HTTP destination ship in the production output. It does not prove an actual HTTP request from a production deployment. The limited scans found no matches for the checked private configuration signatures. No production package was uploaded. Temporary build outputs remain outside the repository because automatic review blocked recursive cleanup.

<a id="local-followup"></a>
### H07–H10 · Isolated follow-up only

- **H07 · T20.** Used the prior dedicated LocalDB instance and two synthetic administrators for separate companies. Both started with an absent numbering profile. In two Alpha tabs on /Settings/documentNumber, left one rental quotation prefix unsaved and saved a different prefix in the second tab. The first draft remained visible after the second tab reloaded its persisted value. After account switch, the old tab withheld the form and offered access retry. Beta displayed an empty prefix. API reads and SQL showed only Alpha's saved row. No stale draft was submitted.
- **H08 · I04.** With two active local subscriptions, signed into the portal, stopped only local Security and reloaded the protected catalogue. The page retained the session and showed a load error with Try again instead of an empty result. Retry while unavailable still failed. Retry after restart returned the original single product. The prior R07 run recorded HTTP 503 for this failure.
- **H09 · I08.** Set one-minute access validity only on the local Security process. The same branch read returned 200, then 401 after expiry. Refresh returned 200 and the renewed read returned 200 on the same branch. An isolated execution of the actual TypeScript renewal method with no Web Locks passed the original credential through without starting a rotation. A browser without Web Locks was not available to verify the resulting manual sign-in experience.
- **H10 · I07.** Ran the four selected DailyRevenueReportTests methods for branch scope, tenant filtering and separate read/output grants from the existing test build. All 16 cases passed without skips. This extends R10. Comparing the contents and totals of downloaded reports from two signed-in companies remains open.

**Cleanup.** Stopped all five local processes and verified no listeners remained on their ports. Disabled the three synthetic identities, invalidated their test credentials and removed the temporary local admin assignments. The first cleanup transaction was rejected by a child foreign key. Removed the 41 test-owned invoice-type rows and their single profile in a scoped transaction, confirmed both counts returned to zero and stopped the test instance. No hosted role or business setting was changed.

**Exit.** The four direct wave-zero definitions have evidence. T20 and T26 passed locally, I01 passed on the trial and I12 failed. Other open items are the full two-company export comparison, no-Web-Locks browser flow and the HTTP browser path on 75. Registration, deployment upgrade and interrupted provisioning remain separate I06, I10 and I11 scenarios. No acceptance of production or later waves is recorded.

<a id="closure"></a>
## Trial browser and export checks · Z0-20261214-04

**Scope · 14 December 2026.** The owner confirmed the hosted environment has test data only and requested that Production findings be deferred. The browser used the approved trial identity on 75, with authentication against 81 and read-only access to 74. Report fixtures and exports stayed on the isolated local stack. No source, application settings, host configuration or deployment changed in this cycle.

<a id="export-check"></a>
### C01–C02 · Two-company report and Excel comparison · I07

On the [local stack](#runtime) give each synthetic account its own company administrator access for this report. Create two makes, two models and five vehicles in QAErp. Group the independent reference counts by company, model and year. Open Vehicle Ageing Report for 2026 in Chrome, sign out and switch companies in the same tab, then reopen the same report. Repeat the switch and use **Export all categories to Excel** in the in-app browser. The first Chrome attempts provided no download path. Only the two confirmed downloads below count.

| Local fixture | Model in the downloaded Data sheet | 2026 | 2025 | 2024 | Each of 2023–2017 and Other years | Total | XLSX SHA-256 prefix |
| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| Alpha | AlphaModel QAALPHA | 1 | 1 | 0 | 0 | 2 | 10092a055980 |
| Beta | BetaModel QABETA | 1 | 0 | 2 | 0 | 3 | f2302a9977cf |

- **C01 · Pass locally.** Both Read and Export calls under VehicleAgeingReports returned HTTP 200 and success for each identity. SQL, report data and the rendered table agreed. The active branch and model changed with the account. The second screen showed no model from the first company.
- **C02 · Pass locally.** Parsed both downloaded XLSX files. Each contained one Data sheet, a header, one Uncategorized model and one total row. Every annual count and the footer matched the reference counts. Neither workbook contained the other model. [R10](#sessions) covers the restricted directory and [H10](#local-followup) covers branch and output grants. The administrator exports alone cannot establish restricted-role behavior.
- **Cleanup.** Signed out, stopped the local services, removed only this cycle’s data and temporary role, and disabled the two local login identities. Verified zero vehicles, models, makes and temporary roles, two locked identities with cleared passwords and refresh tokens, a stopped test LocalDB instance and no listeners on the five test ports.

<a id="edge-trial"></a>
### C03 · Hosted ERP routing · I09

The managed Chrome attempt returned ERR_BLOCKED_BY_CLIENT, consistent with the [earlier in-app result](#public). A separate Edge InPrivate window loaded 7STARSS ERP over HTTP on 75. The page initially displayed an empty shell, then the login form. Sign-in reached /#/dashboard. The account menu, current branch and dashboard metrics appeared. The selector listed exactly **17 branches**, including the current one, matching the [SQL and API comparison](#host-login). Reload created a new document with the same branch and populated dashboard.

**Pass on the tested trial route.** [R02–R04](#public) recorded four explicit OPTIONS responses with status 204. [H02–H05](#host-login) recorded the allowed origins and authenticated responses. Edge adds rendering evidence for 75 alongside the prior portal flow on 14. The browser observations do not include a capture of each network exchange. The managed-client restriction remains recorded. No browser security setting was changed.

<a id="trial-session"></a>
### C04 · Session recovery · I08

**Pass for the observed trial flow.** Kept the same Edge InPrivate window on HTTP site 75 from about 18:44 UTC through the configured 30-minute access lifetime. At 19:14:29 UTC the dashboard had a successful snapshot. It displayed a live-update reconnect warning shortly afterwards. By 19:15 UTC the login form replaced the protected page. Neither the branch nor the dashboard data remained visible.

Started manual sign-in on that form. Observation was interrupted during input. On reconnect the same private window showed the original account and branch, all 17 options, the same totals of 63 vehicles and 11 open agreements, and connected live updates at 19:21:28 UTC. Sign Out returned to login. Reload produced a fresh login document with empty account fields and no dashboard. The final submit action and network exchange during recovery were not captured. No Web Locks instrumentation was used. [H09](#local-followup) separately verifies the no-lock code path and local expiry, and [H05](#host-login) verifies hosted renewal by API.

<a id="trial-exit"></a>
### C05 · Trial decision · 14 December 2026 · 19:22 UTC

**Phase zero closed for the test environment.** The [21-root intake](#intake) and [D11 reconciliation](#access) form the shared baseline. T20 and T26 passed locally and I01 passed on the hosted trial. I07 adds local file comparison. I08 and I09 cover the trial session and routing results above. See the [attempt ledger](QA_EXECUTION_TRACKER.md#close-runs).

**Production deferred by the owner.** [H06](#profile-test) remains a failed artifact check. Keep the trial separate from customer data. Before the first production deployment or onboarding real customers, reopen I12 and [DEF-Z01 and ENV-02](DEFECT_REGISTER.md#z0-host). Verify the rebuilt production package, runtime destinations, encrypted site routing, independent database connections and recovery evidence. Deferral expires at that boundary.

No module or individual root receives business sign-off. I06, I10 and I11 remain outside this cycle. The next planned exercise is the [Payment and Receipt pilot](QA_EXECUTION_TRACKER.md#pilot).

## Trial data follow-up · 16 December 2026

[Cross-phase check](DATA_CORRECTION_REGISTER.md#batch-05) found no broken branch references in the sampled seven access and two preference rows. Duplicate and missing branch codes remain under review. No access change or repeat of hosted sign-in. The earlier trial closure remains limited to its recorded checks.
