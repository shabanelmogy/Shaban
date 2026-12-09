| Field | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |

# HRM override and forwarding decisions

Companion to the [entry-to-close review](HRM_CURRENT_FEATURE_REVIEW.md#stored-data-and-implementation-coverage). Source snapshot reviewed on 2026-12-06. Decisions are for a future implementation.

## Counting rules and boundaries

The C# syntax inventory covered the HRM business services, their menu controllers, the holiday settings service, account-link and month-close services/controllers. It includes explicit override properties and methods, single invocation bodies and local invocation followed by return. Some candidates perform projections, validation inside a transaction callback or response adaptation. Each declaration is counted once. Angular covers non-test class members in the HRM module, including both actual superclass families, component/template entry points and typed HTTP adapters. A class member with one call expression qualifies even when its callback contains business logic. Imported shared libraries, ordinary calculations, interface declarations and the unrelated CRUD of upstream Staff and downstream Accounts are outside the member count. The route review follows the relevant external contracts separately. Counts describe these source boundaries and syntax forms.

- C# has 192 candidates, including 102 explicit overrides and 90 additional members. All 102 overrides are retained. See the reason for each family below.
- Angular has 161 single-call methods, zero explicit or same-name inherited overrides. Decisions are 152 Keep, eight Simplify and one Remove. Runtime rendering and a whole-application unused-code analysis were outside this review.

## Backend

The public CRUD dispatcher is `Controller/SiGmaControllerBase.cs:26–65`. Public list, detail, add/update, delete, select and activation actions call their corresponding virtual service methods. Bulk service signatures also have interface callers and have no generic HTTP bulk route here. In `Services/Shared/Bases/Service.cs`, Add/Update own generic validation and persistence, Update calls UpdateCoreAsync, list composition calls search/filter/grid/order and materialization, and generic detail uses entity mapping. Empty search/unique columns are the defaults. The settings subclass also uses `Shared/Bases/SingleRowSettingsService.cs:35–52`. No inherited method supplies feature-specific projections, transaction scope or route metadata by itself.

### DepartmentService

Source `SigmaBackend/SiGma.Business/Services/HRM/Administration/DepartmentService.cs`.

The name search and SQL list projection feed the paged grid. Writes supply duplicate/not-found results and check Staff references before delete. Reusing base persistence would require preserving these responses and verifying validation equivalence.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `SearchColumns:18` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:22` | Override | `scoped query / operation` | Keep |
| `AddAsync:26` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:43` | Override | service contract / dispatched action | Keep |
| `RemoveAsync:63` | Override | service contract / dispatched action | Keep |

### StaffRoleService

Source `SigmaBackend/SiGma.Business/Services/HRM/Administration/StaffRoleService.cs`.

The two base hooks select name search and uniqueness. Add/update normalize text before the base write. Delete checks references.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `UniqueColumns:16` | Override | base query / validation hooks | Keep |
| `SearchColumns:19` | Override | base query / validation hooks | Keep |
| `AddAsync:21` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:28` | Override | service contract / dispatched action | Keep |
| `RemoveAsync:35` | Override | service contract / dispatched action | Keep |

### AttendanceService

Source `SigmaBackend/SiGma.Business/Services/HRM/Attendances/AttendanceService.cs`.

Paged/navigation reads use the Attendance filter and projection. Write signatures normalize single/bulk inputs into the same per-staff checked transaction, including deletion. Generic persistence omits the schedule rules.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetManyAsync:124` | Override | service contract / dispatched action · GetManyWithNavigationsAsync:151 | Keep |
| `GetManyWithNavigationsAsync:150` | Override | `GetManyAsync` | Keep |
| `ApplyGridFilters:153` | Override | base query / validation hooks | Keep |
| `ApplyListFilters:162` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:183` | Override | `scoped query / operation` | Keep |
| `AddAsync:187` | Override | `SaveBatchAsync` · SaveBatchAsync:302 | Keep |
| `UpdateAsync:191` | Override | `SaveBatchAsync` | Keep |
| `AddListAsync:195` | Override | `SaveBatchAsync` | Keep |
| `UpdateListAsync:199` | Override | `SaveBatchAsync` | Keep |
| `SaveBatchAsync:203` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` · AddAsync:188 | Keep |
| `RemoveAsync:332` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |

### ShiftService

Source `SigmaBackend/SiGma.Business/Services/HRM/Attendances/ShiftService.cs`.

The grid has clock exclusions, creation-date boundaries and a name projection. Writes trim names and check clocks/duplicates. Update preserves its localized 404, and delete invokes guarded removal.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `SearchColumns:19` | Override | base query / validation hooks | Keep |
| `ApplyListFilters:21` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:41` | Override | `query.ProjectTo<ShiftListVM>(Mapper.ConfigurationProvider).ToListAsync` | Keep |
| `ApplyGridFilters:44` | Override | base query / validation hooks | Keep |
| `AddAsync:53` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:66` | Override | service contract / dispatched action | Keep |
| `RemoveAsync:82` | Override | `RemoveWithChildrenAsync` | Keep |

### StaffTimesheetService

Source `SigmaBackend/SiGma.Business/Services/HRM/Attendances/StaffTimesheetService.cs`.

The list and detail paths resolve historical branch/shift data, stable sorting and field exclusions. Writes validate time and branch context. Unsupported bulk, selection and activation methods explicitly close generic service operations with 405.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `ApplyListFilters:78` | Override | base query / validation hooks | Keep |
| `GridFilterProjection:153` | Override | `ProjectList` · ApplyGridFilters:162 | Keep |
| `ApplyGridFilters:156` | Override | base query / validation hooks | Keep |
| `ApplyListOrder:167` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:187` | Override | `ProjectList(query).ToListAsync` | Keep |
| `GetManyAsync:190` | Override | service contract / dispatched action · GetManyWithNavigationsAsync:233 | Keep |
| `GetManyWithNavigationsAsync:232` | Override | `GetManyAsync` | Keep |
| `DetailAsync:235` | Override | `DetailWithNavigationsAsync` | Keep |
| `DetailWithNavigationsAsync:238` | Override | service contract / dispatched action · DetailAsync:236 | Keep |
| `AddAsync:260` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:295` | Override | service contract / dispatched action | Keep |
| `RemoveAsync:323` | Override | service contract / dispatched action | Keep |
| `Unsupported:388` | Callback, adapter or helper | `BusinessFailure` · HandleActiveAsync:405 | Keep |
| `HandleActiveAsync:404` | Override | `Task.FromResult` | Keep |
| `AddListAsync:407` | Override | `Task.FromResult` | Keep |
| `UpdateListAsync:410` | Override | `Task.FromResult` | Keep |
| `CheckUniqueAsync:413` | Override | `Task.FromResult` | Keep |
| `GetAllWithNavigationsAsync:422` | Override | `Task.FromResult` | Keep |
| `SelectAsync:425` | Override | `Task.FromResult` | Keep |

### DeductionService

Source `SigmaBackend/SiGma.Business/Services/HRM/Deductions/DeductionService.cs`.

List/detail reads project the saved branch and schedule. Single/bulk writes and import use the schedule validator and per-staff lock. Delete checks the saved state and branch. Generic off-contract actions return unsupported results.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `ApplyListFilters:25` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:33` | Override | `scoped query / operation` | Keep |
| `DetailAsync:36` | Override | service contract / dispatched action · DetailWithNavigationsAsync:45 | Keep |
| `DetailWithNavigationsAsync:45` | Override | `DetailAsync` | Keep |
| `GetManyWithNavigationsAsync:47` | Override | `GetManyAsync` | Keep |
| `AddAsync:50` | Override | `SaveDeductionsAsync` | Keep |
| `UpdateAsync:53` | Override | `SaveDeductionsAsync` | Keep |
| `AddListAsync:56` | Override | `SaveDeductionsAsync` | Keep |
| `UpdateListAsync:59` | Override | `SaveDeductionsAsync` | Keep |
| `RemoveAsync:63` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |
| `HandleActiveAsync:74` | Override | `Task.FromResult` | Keep |
| `CheckUniqueAsync:77` | Override | `Task.FromResult` | Keep |
| `GetAllWithNavigationsAsync:81` | Override | `Task.FromResult` | Keep |
| `SelectAsync:84` | Override | `Task.FromResult` | Keep |
| `SaveDeductionsAsync:94` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` · AddAsync:51 | Keep |
| `ImportAsync:166` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |

### LeaveOpeningBalanceService

Source `SigmaBackend/SiGma.Business/Services/HRM/Leaves/LeaveOpeningBalanceService.cs`.

Search and grid materialization supply the staff/type display. Detail uses a direct projection. Writes validate the pair, date, days and uniqueness under the write lock. UpdateCore checks row version and conflict responses.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `SearchColumns:22` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:25` | Override | `scoped query / operation` | Keep |
| `DetailWithNavigationsAsync:29` | Override | service contract / dispatched action | Keep |
| `AddAsync:42` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<LeaveOpeningBalance>` · AddCoreAsync:59 | Keep |
| `UpdateAsync:67` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<LeaveOpeningBalance>` | Keep |
| `UpdateCoreAsync:70` | Override | UpdateAsync · UpdateAsync:68 | Keep |
| `DuplicateExistsAsync:126` | Callback, adapter or helper | `UnitOfWork.Repository.ExistsAsync<LeaveOpeningBalance>` · AddCoreAsync:54 | Keep |

### LeaveService

Source `SigmaBackend/SiGma.Business/Services/HRM/Leaves/LeaveService.cs`.

The ledger and list use different query contracts. Detail/navigation preserve the bounded read. Single/bulk writes share date, reference, overlap and branch rules. Approval and rejection pass distinct targets into the same version-checked decision. Generic actions outside the contract remain guarded.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `ApplyListFilters:38` | Override | base query / validation hooks | Keep |
| `ApplyListOrder:61` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:70` | Override | `query.ProjectTo<LeaveListVM>(Mapper.ConfigurationProvider).ToListAsync` | Keep |
| `DetailAsync:73` | Override | service contract / dispatched action · DetailWithNavigationsAsync:82 | Keep |
| `DetailWithNavigationsAsync:82` | Override | `DetailAsync` | Keep |
| `GetManyWithNavigationsAsync:84` | Override | `GetManyAsync` | Keep |
| `AddAsync:87` | Override | `SaveRequestsAsync` · SaveRequestsAsync:223 | Keep |
| `UpdateAsync:90` | Override | `SaveRequestsAsync` | Keep |
| `AddListAsync:93` | Override | `SaveRequestsAsync` | Keep |
| `UpdateListAsync:97` | Override | `SaveRequestsAsync` | Keep |
| `SaveRequestsAsync:101` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` · AddAsync:88 | Keep |
| `RemoveAsync:240` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |
| `ApproveAsync:252` | Callback, adapter or helper | `DecideAsync` | Keep |
| `RejectAsync:255` | Callback, adapter or helper | `DecideAsync` | Keep |
| `HandleActiveAsync:258` | Override | `Task.FromResult` | Keep |
| `CheckUniqueAsync:261` | Override | `Task.FromResult` | Keep |
| `GetAllWithNavigationsAsync:265` | Override | `Task.FromResult` | Keep |
| `SelectAsync:268` | Override | `Task.FromResult` | Keep |

### LeaveTypeService

Source `SigmaBackend/SiGma.Business/Services/HRM/Leaves/LeaveTypeService.cs`.

Add/revise reconcile ordered approver children and verify ownership. Removal checks opening balances and removes owned approvers under the guarded delete.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `AddAsync:16` | Override | service contract / dispatched action | Keep |
| `UpdateCoreAsync:36` | Override | UpdateAsync | Keep |
| `RemoveAsync:73` | Override | service contract / dispatched action | Keep |

### OvertimeService

Source `SigmaBackend/SiGma.Business/Services/HRM/Overtimes/OvertimeService.cs`.

Single and bulk writes, import and delete use a common staff write boundary. Reads preserve the dated grid and nested staff projection. Staff loading includes the salary history needed to select the effective rate.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `CompanyOvertime:41` | Callback, adapter or helper | `UnitOfWork.Context.Set<Overtime>().IgnoreQueryFilters() .Where` · PrepareDailyAsync:169 | Keep |
| `GetManyAsync:45` | Override | service contract / dispatched action · GetManyWithNavigationsAsync:68 | Keep |
| `GetManyWithNavigationsAsync:67` | Override | `GetManyAsync` | Keep |
| `ApplyListFilters:70` | Override | base query / validation hooks | Keep |
| `MaterializeListAsync:80` | Override | `scoped query / operation` | Keep |
| `ApplyGridFilters:83` | Override | base query / validation hooks | Keep |
| `AddAsync:94` | Override | `SaveDailyBatchAsync` · SaveDailyBatchAsync:137 | Keep |
| `UpdateAsync:98` | Override | `SaveDailyBatchAsync` | Keep |
| `AddListAsync:102` | Override | `SaveDailyBatchAsync` | Keep |
| `UpdateListAsync:106` | Override | `SaveDailyBatchAsync` | Keep |
| `SaveDailyBatchAsync:110` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` · AddAsync:95 | Keep |
| `LoadStaffAsync:210` | Callback, adapter or helper | `scoped query / operation` · PrepareDailyAsync:173 | Keep |
| `RemoveAsync:224` | Override | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |
| `ImportAsync:337` | Callback, adapter or helper | `UnitOfWork.ExecuteUniqueWriteAsync<Staff>` | Keep |

### PayrollDisbursementService

Source `SigmaBackend/SiGma.Business/Services/HRM/Payroll/PayrollDisbursementService.cs`.

Read, pay and void use different callbacks under the executor. Formatting and hashing contribute stable persisted or returned values.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetAsync:44` | Callback, adapter or helper | `ExecuteAsync` | Keep |
| `PayAsync:47` | Callback, adapter or helper | `ExecuteAsync` | Keep |
| `VoidAsync:226` | Callback, adapter or helper | `ExecuteAsync` | Keep |
| `DateText:463` | Callback, adapter or helper | `date.ToString` · PayAsync:60 | Keep |
| `Hash:466` | Callback, adapter or helper | `Convert.ToHexString` · PayAsync:58 | Keep |

### PayrollRunService

Source `SigmaBackend/SiGma.Business/Services/HRM/Payroll/PayrollRunService.cs`.

Retain the period, version, money, scoped revision-read and accounting helper boundaries. The calculation and settlement callers must correct component inputs under H1–H4.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `LoadRevisionAsync:455` | Callback, adapter or helper | `scoped query / operation` · SaveAsync:93 | Keep |
| `ScaleAccountingComponents:1100` | Callback, adapter or helper | `scoped query / projection` · CalculateCoreAsync:822 | Keep |
| `TryDate:1177` | Callback, adapter or helper | `DateTime.TryParseExact` · CalculateCoreAsync:585 | Keep |
| `Period:1180` | Callback, adapter or helper | `date.ToString` · CalculateCoreAsync:901 | Keep |
| `Money:1181` | Callback, adapter or helper | `FinancialNumberPolicy.RoundMoney` · CalculateCoreAsync:741 | Keep |
| `Hash:1184` | Callback, adapter or helper | `Convert.ToHexString` · CalculateCoreAsync:876 | Keep |
| `Version:1210` | Callback, adapter or helper | `StateVersion` · ApproveAsync:331 | Keep |
| `StateVersion:1212` | Callback, adapter or helper | `Hash` · ApproveAsync:333 | Keep |

### PaySlipService

Source `SigmaBackend/SiGma.Business/Services/HRM/Payroll/PaySlipService.cs`.

The saved-slip identity and exact date parsing supply the slip read contract. The distinct paid-status defect is H6.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `SlipNo:181` | Callback, adapter or helper | `FormattableString.Invariant` · ListAsync:113 | Keep |
| `TryDate:217` | Callback, adapter or helper | `DateTime.TryParseExact` · IsValidSettlementSnapshot:207 | Keep |

### HrmPayStructureCatalog

Source `SigmaBackend/SiGma.Business/Services/HRM/Settings/HrmPayStructureCatalog.cs`.

The gross membership check and default configuration projection encode catalogue rules.
| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `IsGrossSalaryItem:54` | Callback, adapter or helper | `IsItemInSection` | Keep |
| `CreateDefaultPayStructure:61` | Callback, adapter or helper | `scoped query / projection` · CreateOptions:108 | Keep |

### HrmPayStructureSerializer

Source `SigmaBackend/SiGma.Business/Services/HRM/Settings/HrmPayStructureSerializer.cs`.

Serialization normalizes configured rows and their formulas before writing the setting.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `Serialize:13` | Callback, adapter or helper | `scoped query / projection` | Keep |

### HrmSettingService

Source `SigmaBackend/SiGma.Business/Services/HRM/Settings/HrmSettingService.cs`.

The singleton catches malformed stored policy, normalizes before create/update and supplies the HRM option catalogue.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetMineAsync:19` | Override | service contract / dispatched action | Keep |
| `SaveMineAsync:36` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:47` | Override | service contract / dispatched action | Keep |
| `GetOptionsAsync:56` | Callback, adapter or helper | `Task.FromResult` | Keep |

### SettingsHolidayModelService

Source `SigmaBackend/SiGma.Business/Services/Administration/UsersAndSystem/Settings/SettingsHolidayModelService.cs`.

The list implements date/name filtering and delete calls the shared guarded deletion owner.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `ApplyListFilters:15` | Override | base query / validation hooks | Keep |
| `RemoveAsync:31` | Override | `RemoveWithChildrenAsync` | Keep |

### MonthCloseService

Source `SigmaBackend/SiGma.Business/Services/Accounts/MonthClosing/MonthCloseService.cs`.

The lifecycle enforces fiscal period identity and close/reopen/deletion rules. The read check endpoints delegate distinct validations. Mapping and legacy response adaptation preserve their public contract.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `MapMonths:96` | Callback, adapter or helper | `scoped query / projection` · GetByFiscalYearAsync:47 | Keep |
| `AddAsync:111` | Override | service contract / dispatched action | Keep |
| `UpdateAsync:150` | Override | service contract / dispatched action | Keep |
| `RemoveAsync:157` | Override | service contract / dispatched action | Keep |
| `ToggleStatusAsync:170` | Callback, adapter or helper | `LegacyResult` | Keep |
| `CloseMonthAsync:173` | Callback, adapter or helper | `ChangeStatusAsync` | Keep |
| `ReopenMonthAsync:176` | Callback, adapter or helper | `ChangeStatusAsync` | Keep |
| `VerifyValidMonthAsync:179` | Callback, adapter or helper | `ReadCheckAsync` | Keep |
| `VerifyVoucherApprovalsAsync:182` | Callback, adapter or helper | `ReadCheckAsync` | Keep |
| `VerifyDataInconsistencyAsync:185` | Callback, adapter or helper | `ReadCheckAsync` | Keep |

### LinkAccountsService

Source `SigmaBackend/SiGma.Business/Services/Accounts/Settings/LinkAccountsService.cs`.

Group, map and query helpers encode catalogue ordering, deduplication, eligible posting accounts and selected reconciliation scope. Shared non-HRM classifications were not assessed as independent business processes.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `MapStoredItems:403` | Callback, adapter or helper | `storedMappings .Select(MapStoredItem) .ToList` · GetByTypeAsync:74 | Keep |
| `GetLinkedValueIds:602` | Callback, adapter or helper | `scoped query / projection` · BuildContactItemsAsync:457 | Keep |
| `CollapseDuplicateReadMappings:610` | Callback, adapter or helper | `scoped query / projection` · GetByTypeAsync:77 | Keep |
| `PostingAccountsQuery:638` | Callback, adapter or helper | `scoped query / operation` · GetSelectionOptionsAsync:244 | Keep |
| `GroupIntoSections:819` | Callback, adapter or helper | `scoped query / projection` · GetByTypeAsync:100 | Keep |
| `LoadReconciliationScopeAsync:1187` | Callback, adapter or helper | `replaceTypes .Select(type => (int)type) .ToList` · SaveAsync:311 | Keep |

### AttendanceController

Source `SigmaBackend/SiGma.ServerAPI/Controller/AttendanceController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `StaffDutySchedule:14` | Callback, adapter or helper | `Service.GetStaffDutyScheduleAsync` | Keep |

### LeaveController

Source `SigmaBackend/SiGma.ServerAPI/Controller/LeaveController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `DashboardAsync:14` | Callback, adapter or helper | `ToActionResult` | Keep |
| `ApproveAsync:18` | Callback, adapter or helper | `ToActionResult` | Keep |
| `RejectAsync:22` | Callback, adapter or helper | `ToActionResult` | Keep |

### OvertimeController

Source `SigmaBackend/SiGma.ServerAPI/Controller/OvertimeController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetProcessRunsAsync:15` | Callback, adapter or helper | `ToActionResult` | Keep |
| `ProcessAsync:19` | Callback, adapter or helper | `ToActionResult` | Keep |
| `ImportAsync:23` | Callback, adapter or helper | `ToActionResult` | Keep |

### DeductionController

Source `SigmaBackend/SiGma.ServerAPI/Controller/DeductionController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `ImportAsync:8` | Callback, adapter or helper | `ToActionResult` | Keep |

### HrmSettingController

Source `SigmaBackend/SiGma.ServerAPI/Controller/HrmSettingController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetOptionsAsync:13` | Callback, adapter or helper | `ToActionResult` | Keep |

### PayrollRunsController

Source `SigmaBackend/SiGma.ServerAPI/Controller/PayrollRunsController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `List:17` | Callback, adapter or helper | `Response` | Keep |
| `Approve:21` | Callback, adapter or helper | `Response` | Keep |
| `Logs:26` | Callback, adapter or helper | `Response` | Keep |
| `Calculate:30` | Callback, adapter or helper | `Response` | Keep |
| `LeaveSalaryStaff:34` | Callback, adapter or helper | `Response` | Keep |
| `SettlementStaff:38` | Callback, adapter or helper | `Response` | Keep |
| `Save:42` | Callback, adapter or helper | `Response` | Keep |
| `Get:46` | Callback, adapter or helper | `Response` | Keep |
| `Revisions:50` | Callback, adapter or helper | `Response` | Keep |
| `Revision:54` | Callback, adapter or helper | `Response` | Keep |

### PayrollDisbursementController

Source `SigmaBackend/SiGma.ServerAPI/Controller/PayrollDisbursementController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `Get:16` | Callback, adapter or helper | `Response` | Keep |
| `Pay:20` | Callback, adapter or helper | `Response` | Keep |
| `Void:24` | Callback, adapter or helper | `Response` | Keep |

### PaySlipsController

Source `SigmaBackend/SiGma.ServerAPI/Controller/PaySlipsController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `List:15` | Callback, adapter or helper | `Response` | Keep |
| `Staff:19` | Callback, adapter or helper | `Response` | Keep |
| `Get:23` | Callback, adapter or helper | `Response` | Keep |

### PayrollsReportController

Source `SigmaBackend/SiGma.ServerAPI/Controller/PayrollsReportController.cs`.
The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetAsync:20` | Callback, adapter or helper | `service.GetReportAsync` | Keep |

### DriverTimeSheetReportController

Source `SigmaBackend/SiGma.ServerAPI/Controller/DriverTimeSheetReportController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetAsync:20` | Callback, adapter or helper | `service.GetReportAsync` | Keep |
| `GetOptionsAsync:31` | Callback, adapter or helper | `service.GetOptionsAsync` | Keep |

### MonthCloseController

Source `SigmaBackend/SiGma.ServerAPI/Controller/MonthCloseController.cs`.

HTTP methods carry distinct endpoint bindings, result conversion and/or privileges. UpdateAsync calls base.UpdateAsync and adds TenantAdminOnly. Removing the override would discard that action metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `GetByFiscalYearAsync:19` | Callback, adapter or helper | `Service.GetByFiscalYearAsync` | Keep |
| `UpdateAsync:28` | Override | `base.UpdateAsync` | Keep |
| `ToggleStatusAsync:33` | Callback, adapter or helper | `Service.ToggleStatusAsync` | Keep |
| `VerifyValidMonthAsync:43` | Callback, adapter or helper | `ToActionResult` | Keep |
| `VerifyVoucherApprovalsAsync:48` | Callback, adapter or helper | `ToActionResult` | Keep |
| `VerifyDataInconsistencyAsync:53` | Callback, adapter or helper | `ToActionResult` | Keep |
| `CloseMonthAsync:58` | Callback, adapter or helper | `ToActionResult` | Keep |
| `ReopenMonthAsync:63` | Callback, adapter or helper | `ToActionResult` | Keep |

### LinkAccountsController

Source `SigmaBackend/SiGma.ServerAPI/Controller/LinkAccountsController.cs`.

The action binds a named HTTP route to its service method and maps the result to the endpoint contract. Keep the adapter and its route metadata.

| Member and source line | Declaration | Target or caller boundary | Decision |
|---|---|---|---|
| `SaveMappingsAsync:41` | Callback, adapter or helper | `service.SaveAsync` · Save:27 | Keep |
| `GetByType:47` | Callback, adapter or helper | `service.GetByTypeAsync` | Keep |
| `GetHrm:55` | Callback, adapter or helper | `service.GetHrmAsync` | Keep |
| `GetOptions:62` | Callback, adapter or helper | `service.GetOptionsAsync` | Keep |
| `GetSelectionOptions:69` | Callback, adapter or helper | `service.GetSelectionOptionsAsync` | Keep |
| `GetAutoLinkPlan:77` | Callback, adapter or helper | `autoLinkService.GetPlanAsync` | Keep |
| `ApplyAutoLink:84` | Callback, adapter or helper | `autoLinkService.ApplyAsync` | Keep |
| `GetHrmAutoLinkPlan:91` | Callback, adapter or helper | `autoLinkService.GetHrmPlanAsync` | Keep |
| `GetRepairPlan:98` | Callback, adapter or helper | `autoLinkService.GetRepairPlanAsync` | Keep |
| `ApplyRepair:105` | Callback, adapter or helper | `autoLinkService.ApplyRepairAsync` | Keep |
| `ApplyHrmAutoLink:113` | Callback, adapter or helper | `autoLinkService.ApplyHrmAsync` | Keep |

## Angular

Source paths are relative to `SiGmaAngularFrontEnd/src/app/modules/HRM/`. A component caller cited as self is in the declaring file. A template caller is in its paired HTML. Service caller file names identify a consumer of that injected service. BaseService and BaseComponentService are in `modules/shared/service/`. Typed request paths, query mapping, pagination, error presentation and cancellation remain observable behavior. RxJS pipelines and callbacks in the table own the behavior inside their one outer call.

The three private list-state aliases each call writeRouteState with no arguments or extra behavior. Redirect their existing list callers to the same local method. Five settlement HTTP adapters duplicate the ordinary PayrollRuns adapter in URL, request/response and headers/context. Reuse the resolved PayrollProcessService methods while retaining the separate settlement staff selector and the component's access/cancellation rules. The shared log dialog already calls PayrollProcessService.getLogs and the settlement logs wrapper has no caller in the inspected feature. In an implementation run scoped compilation and check external consumers before deleting it.

### Administration/Account Linking/LinkAccounts/services/linkaccounts.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getLinks:20` | `this.http.get` | list.component.ts:133 | Keep |
| `getAutoLinkPlan:27` | `this.http.get` | shared Accounts auto-link dialog via useExisting | Keep |
| `applyAutoLink:34` | `this.http.post` | shared Accounts auto-link dialog via useExisting | Keep |
| `saveLinks:42` | `this.http.post` | list.component.ts:174 | Keep |

### Administration/Departments/Department/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `openCreate:189` | `this.openEditor` | template:14 | Keep |

### Administration/Departments/Department/services/department.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getDetails:38` | `this.http.get` | details.component.ts:266 | Keep |
| `add:45` | `this.http.post` | details.component.ts:231 | Keep |
| `update:49` | `this.http.put` | details.component.ts:230 | Keep |
| `deleteDepartment:53` | `this.http.delete` | list.component.ts:242 | Keep |

### Administration/Leave Opening Balance/LeaveOpeningBalance/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `requestList:249` | `this.requests.next` | self:114 | Keep |

### Administration/Leave Opening Balance/LeaveOpeningBalance/services/leave-opening-balance.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:19` | `this.http.get` | list.component.ts:94 | Keep |
| `getAllList:25` | `fetchAllPages` | list.component.ts:199 | Keep |
| `getDetails:29` | `this.http.get` | details.component.ts:243 | Keep |
| `add:35` | `this.http.post` | details.component.ts:178 | Keep |
| `update:39` | `this.http.put` | details.component.ts:177 | Keep |
| `deleteBalance:43` | `this.http.delete` | list.component.ts:228 | Keep |

### Administration/Settings/HrmSetting/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `ngOnInit:130` | `this.load` | Angular initialization hook | Keep |

### Administration/Settings/HrmSetting/services/hrmsetting.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getSettings:17` | `this.http.get` | list.component.ts:139 | Keep |
| `getOptions:22` | `this.http.get` | list.component.ts:139 | Keep |
| `saveSettings:27` | `this.http.put` | list.component.ts:179 | Keep |

### Administration/Staff Roles/StaffRole/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `openCreate:191` | `this.openEditor` | template:17 | Keep |

### Administration/Staff Roles/StaffRole/services/staffrole.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getDetails:37` | `this.http.get` | details.component.ts:244 | Keep |
| `add:44` | `this.http.post` | details.component.ts:209 | Keep |
| `update:48` | `this.http.put` | details.component.ts:208 | Keep |
| `deleteRole:52` | `this.http.delete` | list.component.ts:239 | Keep |

### Attendances/Attendance/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `openCreate:294` | `this.openEditor` | template:8 | Keep |
| `bindList:341` | `this.listQueries.pipe(…)` | self:191 | Keep |
| `writeListState:457` | `this.writeRouteState` | self:290 | Simplify |
| `writeRouteState:458` | `writeListRoute` | self:218 | Keep |

### Attendances/Attendance/services/attendance.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:21` | `this.http.get` | list.component.ts:348 | Keep |
| `getDetails:28` | `this.http.get` | details.component.ts:259 | Keep |
| `getAllList:35` | `fetchAllPages` | list.component.ts:312 | Keep |
| `createAttendance:39` | `this.http.post` | details.component.ts:214 | Keep |
| `updateAttendance:43` | `this.http.put` | details.component.ts:215 | Keep |
| `deleteAttendance:47` | `this.http.delete` | list.component.ts:399 | Keep |

### Attendances/Shift/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `openCreate:159` | `this.openEditor` | template:8 | Keep |
| `bindList:200` | `this.listQueries.pipe(…)` | self:96 | Keep |
| `writeListState:286` | `this.writeRouteState` | self:155 | Simplify |
| `writeRouteState:287` | `writeListRoute` | self:99 | Keep |

### Attendances/Shift/services/shift.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:18` | `this.http.get` | list.component.ts:205 | Keep |
| `getDetails:23` | `this.http.get` | details.component.ts:148 | Keep |
| `getAllList:28` | `fetchAllPages` | list.component.ts:173 | Keep |
| `createShift:31` | `this.http.post` | details.component.ts:120 | Keep |
| `updateShift:34` | `this.http.put` | details.component.ts:120 | Keep |
| `deleteShift:37` | `this.http.delete` | list.component.ts:253 | Keep |

### Attendances/StaffTimesheet/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `decisionCancelled:202` | `defer` | self:153 | Keep |

### Attendances/StaffTimesheet/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `openCreate:372` | `this.openEditor` | template:11 | Keep |
| `bindList:422` | `this.listQueries.pipe(…)` | self:217 | Keep |
| `writeListState:514` | `this.writeRouteState` | self:368 | Simplify |
| `writeRouteState:515` | `writeListRoute` | self:248 | Keep |

### Attendances/StaffTimesheet/services/attendanceTimesheet.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:21` | `this.http.get` | list.component.ts:429 | Keep |
| `getDetails:28` | `this.http.get` | details.component.ts:192 | Keep |
| `getAllList:35` | `fetchAllPages` | list.component.ts:389 | Keep |
| `createTimesheet:39` | `this.http.post` | details.component.ts:174 | Keep |
| `updateTimesheet:43` | `this.http.put` | details.component.ts:174 | Keep |
| `deleteTimesheet:47` | `this.http.delete` | list.component.ts:484 | Keep |

### Deductions/Deduction/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `readContext:301` | `JSON.stringify` | self:86 | Keep |
| `lookupContext:302` | `JSON.stringify` | self:94 | Keep |

### Deductions/Deduction/components/import/import.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `readContext:259` | `JSON.stringify` | self:70 | Keep |

### Deductions/Deduction/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindRequests:459` | `this.requests.pipe(…)` | self:211 | Keep |
| `writeListState:485` | `writeListRoute` | self:159 | Keep |
| `readContext:507` | `JSON.stringify` | self:91 | Keep |
| `readCancellation:511` | `merge` | self:267 | Keep |

### Deductions/Deduction/services/deduction.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:17` | `this.http.get` | list.component.ts:464 | Keep |
| `getAllList:22` | `fetchAllPages` | list.component.ts:408 | Keep |
| `getDetails:25` | `this.http.get` | details.component.ts:177 | Keep |
| `create:29` | `this.http.post` | details.component.ts:286 | Keep |
| `update:33` | `this.http.put` | details.component.ts:286 | Keep |
| `deleteDeduction:37` | `this.http.delete` | list.component.ts:384 | Keep |
| `importRows:41` | `this.http.post` | import.component.ts:212 | Keep |

### Holidays/Holiday/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindDetailReads:76` | `this.detailQueries.pipe(…)` | self:64 | Keep |
| `hydrate:180` | `this.form.patchValue` | self:99 | Keep |

### Holidays/Holiday/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindListQueries:240` | `this.queries.pipe(…)` | self:99 | Keep |

### Holidays/Holiday/services/holiday.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:17` | `this.http.get` | list.component.ts:246 | Keep |
| `getAllList:20` | `fetchAllPages` | list.component.ts:302 | Keep |
| `getDetail:23` | `this.http.get` | details.component.ts:82 | Keep |
| `create:26` | `this.http.post` | details.component.ts:156 | Keep |
| `update:29` | `this.http.put` | details.component.ts:156 | Keep |

### Leaves/Leave/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `canTransact:361` | `this.branch.canTransact` | self:64 | Keep |

### Leaves/Leave/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `canTransact:127` | `this.branch.canTransact` | self:118 | Keep |

### Leaves/Leave/leave-access.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `cancelled$:57` | `merge` | dashboard.component.ts:161 | Keep |
| `localDecisionCancelled$:61` | `merge` | rejection-dialog.component.ts:89 | Keep |

### Leaves/Leave/services/leave.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:22` | `this.http.get` | list.component.ts:172 | Keep |
| `getAllList:26` | `fetchAllPages` | list.component.ts:369 | Keep |
| `detail:30` | `this.http.get` | details.component.ts:171 | Keep |
| `create:34` | `this.http.post` | details.component.ts:263 | Keep |
| `update:38` | `this.http.put` | details.component.ts:264 | Keep |
| `approve:42` | `this.http.post` | details.component.ts:303, list.component.ts:320 | Keep |
| `reject:46` | `this.http.post` | rejection-dialog.component.ts:56 | Keep |
| `remove:50` | `this.http.delete` | list.component.ts:354 | Keep |
| `dashboard:54` | `this.http.get` | dashboard.component.ts:160 | Keep |

### Leaves/LeaveType/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindDetailReads:171` | `this.detailQueries.pipe(…)` | self:135 | Keep |
| `createApprover:335` | `this.fb.group` | self:122 | Keep |
| `invalidApproverSelection:344` | `this.rows.controls.some` | self:247, template:151 | Keep |

### Leaves/LeaveType/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindListQueries:252` | `this.queries.pipe(…)` | self:113 | Keep |

### Leaves/LeaveType/services/leavetype.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:17` | `this.http.get` | list.component.ts:258 | Keep |
| `getAllList:20` | `fetchAllPages` | list.component.ts:314 | Keep |
| `getDetail:23` | `this.http.get` | details.component.ts:177 | Keep |
| `create:26` | `this.http.post` | details.component.ts:255 | Keep |
| `update:29` | `this.http.put` | details.component.ts:255 | Keep |

### Overtimes/Overtime/components/details/details.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindDetailRequests:339` | `this.detailRequests.pipe(…)` | self:172 | Keep |
| `bindStaffRequests:382` | `this.staffRequests.pipe(…)` | self:173 | Keep |

### Overtimes/Overtime/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `bindRequests:313` | `this.requests.pipe(…)` | self:178 | Keep |
| `clearRows:349` | `this.listed.set` | self:148 | Keep |

### Overtimes/Overtime/services/overtime.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:23` | `this.http.get` | list.component.ts:322 | Keep |
| `getDetails:30` | `this.http.get` | details.component.ts:349 | Keep |
| `add:36` | `this.http.post` | details.component.ts:239 | Keep |
| `update:43` | `this.http.put` | details.component.ts:239 | Keep |
| `remove:50` | `this.http.delete` | details.component.ts:443 | Keep |
| `getProcessRuns:57` | `this.http.get` | list.component.ts:323 | Keep |
| `process:63` | `this.http.post` | process.component.ts:208 | Keep |
| `importRows:70` | `this.http.post` | process.component.ts:207 | Keep |
| `getAllDaily:77` | `fetchAllPages` | list.component.ts:270 | Keep |
| `getAllRuns:81` | `fetchAllPages` | list.component.ts:271 | Keep |

### Payroll/FinalSettlementProcess/components/process/final-settlement-process.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `clearStaff:311` | `this.selectStaff` | template:23 | Keep |
| `booleanText:412` | `this.translate.instant` | self:370 | Keep |
| `policyDirty:514` | `Object.keys(this.form.controls).filter(key => …` | self:240 | Keep |
### Payroll/FinalSettlementProcess/services/final-settlement.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `staff:20` | `this.http.get` | final-settlement-process.component.ts:497 | Keep |
| `calculate:23` | `this.http.post` | final-settlement-process.component.ts:450 | Simplify |
| `save:30` | `this.http.post` | final-settlement-process.component.ts:276 | Simplify |
| `getRun:36` | `this.http.get` | final-settlement-process.component.ts:465 | Simplify |
| `revisions:39` | `this.http.get` | final-settlement-process.component.ts:485 | Simplify |
| `revision:42` | `this.http.get` | final-settlement-process.component.ts:329 | Simplify |
| `logs:45` | `this.http.get` | no HRM caller, shared log dialog calls getLogs:93 | Remove |

### Payroll/PayrollProcess/components/disbursement/payroll-disbursement.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `moneyStep:90` | `decimalStep` | template:32 | Keep |
| `moneyDigits:91` | `decimalDigitsInfo` | template:31 | Keep |

### Payroll/PayrollProcess/components/process/payroll-process.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `staffChanged:485` | `this.requestStaffSelection` | template:55 | Keep |
| `bindRevisionReads:679` | `this.revisionsRequest.pipe(…)` | self:201 | Keep |
| `updateRevisionOptions:709` | `this.revisionOptions.set` | self:207 | Keep |

### Payroll/PayrollProcess/services/payroll-disbursement.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getPayments:16` | `this.http.get` | payroll-disbursement.component.ts:139 | Keep |
| `pay:20` | `this.http.post` | payroll-disbursement.component.ts:195 | Keep |
| `voidPayment:27` | `this.http.post` | payroll-disbursement.component.ts:224 | Keep |

### Payroll/PayrollProcess/services/payroll-process.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `calculate:29` | `this.http.post` | payroll-process.component.ts:559 | Keep |
| `save:39` | `this.http.post` | payroll-process.component.ts:329 | Keep |
| `getRun:46` | `this.http.get` | payroll-process.component.ts:593 | Keep |
| `getRevisions:50` | `this.http.get` | payroll-process.component.ts:687 | Keep |
| `getRevision:56` | `this.http.get` | payroll-process.component.ts:514 | Keep |
| `getLogs:62` | `this.http.get` | payroll-run-logs.component.ts:93 | Keep |
| `getLeaveSalaryStaff:66` | `this.http.get` | payroll-process.component.ts:796 | Keep |

### Payroll/Payrolls/components/list/list.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `currentRow:508` | `this.data().find` | self:304 | Keep |
| `bindListQueries:513` | `this.listQuery$.pipe(…)` | self:194 | Keep |
| `writeStateToRoute:608` | `writeListRoute` | self:287 | Keep |

### Payroll/Payrolls/services/payrolls.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getList:23` | `this.http.get` | list.component.ts:522 | Keep |
| `getAllList:30` | `fetchAllPages` | list.component.ts:415 | Keep |
| `getRun:37` | `this.http.get` | list.component.ts:442 | Keep |
| `approve:41` | `this.http.post` | list.component.ts:387 | Keep |

### Payroll/PaySlips/components/list/pay-slips.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `exportExcel:220` | `this.loadAll` | template:15 | Keep |
| `openReport:226` | `this.loadAll` | template:14 | Keep |
| `accessLost$:299` | `merge` | self:233 | Keep |
| `bind:307` | `this.requests.pipe(…)` | self:196 | Keep |
| `typeLabel:328` | `this.translate.instant` | self:137, template:30 | Keep |
| `writeRoute:336` | `writeListRoute` | self:322 | Keep |

### Payroll/PaySlips/services/pay-slips.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `list:14` | `this.http.get` | pay-slips.component.ts:312 | Keep |
| `all:15` | `defer` | pay-slips.component.ts:266 | Keep |
| `detail:42` | `this.http.get` | pay-slips.component.ts:248 | Keep |
| `staff:43` | `this.http.get` | pay-slips.component.ts:278 | Keep |

### Reports/components/driver-time-sheet-report.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `accessLost$:291` | `merge` | self:175 | Keep |

### Reports/components/payrolls-report.component.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `numericOptions:331` | `options.filter(option => Number.isInteger(Numb…` | self:200 | Keep |

### Reports/services/driver-time-sheet-report.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getOptions:15` | `this.http.get` | driver-time-sheet-report.component.ts:174 | Keep |
| `getReport:19` | `this.http.get` | driver-time-sheet-report.component.ts:214 | Keep |

### Reports/services/payrolls-report.service.ts

| Member and source line | Called owner | Caller evidence | Decision |
|---|---|---|---|
| `getReport:13` | `this.http.get` | payrolls-report.component.ts:236 | Keep |
