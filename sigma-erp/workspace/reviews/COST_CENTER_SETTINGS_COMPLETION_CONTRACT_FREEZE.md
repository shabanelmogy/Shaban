# Cost center settings completion

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M administrative settings editor, Screen 06 structure without internal tabs, backend pattern 4 single row. |
| Evidence | Owner request “راجع الشاشة وظبط المطلوب”, screenshot costcenters.png, Speed Settings 38, controller C0431, and the Sigma CostCenter masters. The pinned Odoo rental source index provides no corresponding setting. |

| Screenshot element | Sigma evidence and decision |
| --- | --- |
| Cost Center Group 1, mandatory for P&L/prepaid | Keep the existing IsMandatory field as a saved setting. Source has no confirmed enforcement consumer. |
| Default Cost Center (Group 1) | Keep CostCenterId, rendered through the real active tenant cost center directory. Exclude centers belonging to the group selected as Group 2, like Speed's division. Ungrouped centers may remain eligible. |
| Cost Center Group 2 for External Vehicle | Save a nullable ExternalVehicleCostCenterId. Sigma groups are tenant-defined masters with no fixed Group 2 role. The form exposes a nullable ExternalVehicleCostCenterGroupId to designate which group plays that role. The chosen center must belong to it. Reviewer decision under the standing source-supported rule. Group changes clear an incompatible center in the draft and ask for correction when the existing default would become a Group 2 center. No assignment or posting consumer is inferred. |
| Save | Single tenant write through the singleton settings owner. Failed saves retain the draft. |

| Boundary | Contract |
| --- | --- |
| Route and UI | /Settings/costCenters, existing tenant admin requirement. Use two always-mounted compact, icon-bearing collapsible FormSections in one pane, searchable clearable PrimeNG selects, fixed Save, and the existing draft discard guard pattern. No need for internal tabs. |
| Read/write | GET/PUT SettingsCostCentersModel/Mine. Result<Entity>. Detail includes ID where inherited and fields isMandatory (boolean), costCenterId, externalVehicleCostCenterGroupId, externalVehicleCostCenterId (positive nullable integer IDs). All fields required in the Angular write shape, with nullable selections explicitly sent. GET may return null on first open. Existing row endpoints are preserved, and legacy writes preserve the new settings. |
| Options | GET SettingsCostCentersModel/MineOptions, admin-only Result with entity { groups: [{ id, name }], costCenters: [{ id, name, groupId }] }. Tenant groups are nondeleted masters, centers are nondeleted and active. Filter from this bounded option set in the UI. Backend validates scope, positive IDs, active centers, group allocation, and archived row semantics at save. |
| Validation | Group 2 is optional, but required to select an external center. Default center may be blank independently of the mandatory policy. Reject a Group 1 default from the configured Group 2. Reject external centers from other groups. Preserve persisted draft IDs on load so obsolete choices can be explicitly cleared or replaced. No automatic mutation on GET. |
| Persistence | Add only the two nullable ID columns to SettingsCostCentersModel. Existing settings copied as-is by the additive migration. The experimental database has one tenant with eight live rows. The shared latest-row rule selects the existing effective row consistently, and the existing tenant lock serializes writers. Index creation and duplicate-row cleanup are outside this migration. |
| Access and reuse | Existing Settings admin route and backend SettingsWorkspaceAdminEndpointRules. Keep independent legacy CostCenterSettings API and Cost Center master CRUD. UI1/13 and the Settings shell own layout; UI16 owns option collection; BE16 owns the singleton and ServiceHelper reuse; current User Management/Limousine shared controls show the same lifecycle. |
