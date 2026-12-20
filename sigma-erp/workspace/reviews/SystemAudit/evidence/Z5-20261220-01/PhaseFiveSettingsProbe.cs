using AutoMapper;
using SiGma.Business.MapperConfig.HRM.Settings;
using SiGma.Business.Services.HRM.Settings;
using SiGma.Business.Services.Shared.Infrastructure;
using SiGma.Helpers.Models.Settings;
using SiGma.ViewModels.ViewModels.HrmSetting;
using SiGma.Business.Resolver.Shared.Finance;
using SiGma.Business.Services.HRM.Payroll;
using SiGma.Business.Services.HRM.Reports;
using System.Security.Claims;
using System.Text.Json;
using Microsoft.AspNetCore.Http;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging.Abstractions;
using SiGma.DataAccess;
using SiGma.DataAccess.Authorization;
using SiGma.Helpers.Authorization;
using SiGma.Helpers.Models;
using SiGma.Helpers.Models.Staffs;
using SiGma.Helpers.Models.Vouchers;
using SiGma.Helpers.Results;
using SiGma.Helpers.Enum;
using SiGma.Helpers.Security;
using SiGma.Repos.UnitOfWork;
using SiGma.ViewModels.ViewModels.PayrollRun;
using Xunit;

namespace SiGma.BranchAccess.Tests;

public sealed class PhaseFiveSettingsProbe
{
    private const int TenantId = 1007;
    private const int RunId = 501;

    [Theory]
    [InlineData(true,false)]
    [InlineData(false,true)]
    [InlineData(true,true)]
    [InlineData(false,false)]
    public async Task CheckSettings(bool units, bool commission)
    {
        var http = CreateHttpContext();
        await using var services = CreateServices(http);
        var branches = new BranchAccessContext(http);
        branches.SetSnapshot(BranchAccessSnapshot.ForUser(TenantId,24,true,
            [new() { BranchId = 10, CanTransact = true }]));
        var database = Guid.NewGuid().ToString("N");
        await using var context = CreateContext(services,database,branches);
        await using (var seed = CreateSeedContext(services,database,context))
        {
            seed.Set<Branch>().Add(new Branch { Id = 10, SubscriptionId = TenantId, Name = "Main", CreatedBy = "fixture" });
            seed.Set<HrmSetting>().Add(new HrmSetting {
                Id = 90, SubscriptionId = TenantId, CreatedBy = "fixture", PayrollCutoffDay = 25,
                IsBusinessUnitsWisePayrollProcess = units, IsPreviousMonthSalesCommissionForPayrollProcess = commission,
                EnableAttendanceDeductions = true, MonthDaysCalculationRule = HrmMonthDaysCalculationRule.CalendarDays,
                GratuityDaysFirstFiveYears = 21, SalaryItemsForLeaveSalaryCalculation = [HrmSalaryItemType.Basic] });
            await seed.SaveChangesAsync();
        }
        var unit = CreateUnit(context,http,services);
        var mapper = new MapperConfiguration(cfg => cfg.AddProfile<HrmSettingProfiler>()).CreateMapper();
        var local = new TestLocalizer();
        var settings = new HrmSettingService(unit,mapper,local,new ServiceHelper(unit,mapper,local));
        var before = (await settings.GetMineAsync()).Entity!;
        Assert.Equal(25,before.PayrollCutoffDay);
        if (units || commission)
        {
            var payroll = new PayrollRunService(unit,new FinancialNumberPolicyResolver(unit),local,http,settings,branches);
            var preview = await payroll.CalculateAsync(new() {Period = "2026-11"});
            var save = await payroll.SaveAsync(new() {Period = "2026-11", ExpectedVersion = new string('A',64)});
            foreach(var result in new[]{ preview,save }) {
                Assert.False(result.IsSuccess);
                Assert.Equal("PayrollSettingsUnsupported",result.Message);
                Assert.Null(result.Entity);
            }
            Assert.Equal(0,unit.SaveRequests);
            Assert.Empty(context.ChangeTracker.Entries<PayrollRun>());
            Assert.Empty(context.ChangeTracker.Entries<PayrollRunRevision>());
            Assert.Empty(context.ChangeTracker.Entries<PayrollLine>());
            return;
        }
        const string payload = """{"isPreviousMonthOvertimeForPayrollProcess":true,"isPreviousMonthSalesCommissionForPayrollProcess":false,"isBusinessUnitsWisePayrollProcess":false}""";
        var body = JsonSerializer.Deserialize<HrmSettingAddVM>(payload,JsonSerializerOptions.Web)!;
        var saved = await settings.SaveMineAsync(body,CancellationToken.None);
        Assert.True(saved.IsSuccess,saved.Message);
        await context.SaveChangesAsync();
        context.ChangeTracker.Clear();
        var after = (await settings.GetMineAsync()).Entity!;
        Assert.True(after.IsPreviousMonthOvertimeForPayrollProcess);
        static string Snapshot(HrmSettingDetailVM vm) => JsonSerializer.Serialize(new {
            vm.PayrollCutoffDay, vm.EnableAttendanceDeductions, vm.MonthDaysCalculationRule,
            vm.GratuityDaysFirstFiveYears, LeaveItems = vm.SalaryItemsForLeaveSalaryCalculation.Count,
            PayStructure = vm.PayStructure.Count });
        Assert.True(Snapshot(before)==Snapshot(after),Snapshot(before)+" -> "+Snapshot(after));
    }
    private static HttpContextAccessor CreateHttpContext() => new()
    {
        HttpContext = new DefaultHttpContext
        {
            User = new ClaimsPrincipal(new ClaimsIdentity(
                [new Claim(ClaimTypes.NameIdentifier, TenantId.ToString())], "fixture"))
        }
    };

    private static ServiceProvider CreateServices(IHttpContextAccessor http) => new ServiceCollection()
        .AddEntityFrameworkInMemoryDatabase().AddSingleton(http).BuildServiceProvider();

    private static SiGmaDbContext CreateContext(ServiceProvider services, string database, BranchAccessContext branches) => new(
        new DbContextOptionsBuilder<SiGmaDbContext>().UseInternalServiceProvider(services)
            .UseInMemoryDatabase(database)
            .ConfigureWarnings(w => w.Ignore(InMemoryEventId.TransactionIgnoredWarning)).Options,
        new ServiceTenantContext { SubscriptionId = TenantId }, branches);

    private static DbContext CreateSeedContext(ServiceProvider services, string database, SiGmaDbContext context) => new(
        new DbContextOptionsBuilder<DbContext>().UseInternalServiceProvider(services).UseInMemoryDatabase(database)
            .UseModel(context.Model).ConfigureWarnings(w => w.Ignore(InMemoryEventId.TransactionIgnoredWarning)).Options);

    private static PreparationUnitOfWork CreateUnit(SiGmaDbContext context, IHttpContextAccessor http,
        ServiceProvider services) => new(new UnitOfWork<SiGmaDbContext>(context, http, new TestNumbering(),
        services.GetRequiredService<IServiceScopeFactory>()));

    private static PayrollRunService CreatePayroll(PreparationUnitOfWork unit, IHttpContextAccessor http,
        BranchAccessContext branches) => new(unit, new FinancialNumberPolicyResolver(unit), new TestLocalizer(),
        http, null!, branches);

    private static PayrollRunRevision Revision(int id, int number, string source) => new()
    {
        Id = id, PayrollRunId = RunId, SubscriptionId = TenantId, RevisionNumber = number,
        RequestVersion = $"request-{number}", SourceVersion = source, TotalNet = 100m,
        OvertimePeriod = new(2026, 11, 1), CreatedBy = "fixture"
    };
}
