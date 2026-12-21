# سجل تقارير المرحلة السادسة

| Status | Owner verification pending |
| --- | --- |
| Draft | yes |

تاريخ القياس 21 ديسمبر 2026. استضافة الديمو على Chrome 159. تعني الأرقام عدد صفوف ملف Excel بما فيها العناوين ثم صفحات PDF التي أنشأها المتصفح أثناء وضع الطباعة. لا تعني مصادقة القيم أو الطباعة الفعلية. القراءة وحدها لا تثبت وجود بيانات. يضم [السجل التقني](browser.json) زمن الفتح والبحث وطلبات الشبكة وفحص اتجاه الصفحة والتمرير والمخرجات. الفحوص على النسخة المستضافة تسبق إصلاحات المصدر المحلية.

## مداخل الخطة

| المدخل | المسار | الإعدادات المرتبطة في سجل الشاشات | كمبيوتر إنجليزي 1366 | موبايل عربي 390 | إعادة بفلتر مختلف أو بعد انتظار التحميل |
| --- | --- | --- | --- | --- | --- |
| K024 | /CashFlowStatement | FinancialReportSettings, LinkAccounts, costCenters | معطل | HTTP 400 | wide HTTP 400 · widear 87 / 4 · extra 87 / 4 · selecteden 28 / 1 · selectedar 28 / 1 · lasten 29 / 1 · lastar 29 / 1 |
| K025 | /BalanceSheet | AccountSetting, FinancialReportSettings, LinkAccounts, costCenters | HTTP 400 | 13 / 1 | wide 13 / 1 · lasten 13 / 1 · lastar 13 / 1 |
| K026 | /BalanceSheetMonthWise | LinkAccounts, costCenters | 14 / 1 | 14 / 1 | — |
| K027 | /IncomeStatement | FinancialReportSettings, LinkAccounts, costCenters | 13 / 1 | 13 / 1 | lasten 13 / 1 · lastar 13 / 1 |
| K029 | /IncomeComparison | LinkAccounts, costCenters | 16 / 1 | 16 / 1 | — |
| K030 | /IncomeStatement2 | LinkAccounts, costCenters | 19 / 1 | 19 / 1 | — |
| K031 | /IncomeStatementYtd | LinkAccounts, costCenters | 16 / 1 | 16 / 1 | — |
| K032 | /IncomeStatementYtd2 | LinkAccounts, costCenters | 19 / 1 | 19 / 1 | — |
| K033 | /IncomeStatementFy | LinkAccounts, costCenters | 16 / 1 | 16 / 1 | — |
| K034 | /IncomeStatementFy2 | LinkAccounts, costCenters | 16 / 1 | 16 / 1 | — |
| — | /Ledger | AccountSetting, LinkAccounts, costCenters | 43 / 3 | 43 / 3 | — |
| K039 | /BudgetVariance | LinkAccounts, costCenters | قراءة | قراءة | — |
| K080 | /LimousineTariffReport | limousineSettings | 15 / 1 | 15 / 1 | — |
| K081 | /LimousineUtilizationReport | limousineSettings | 746 / 18 | 746 / 18 | — |
| K082 | /ChauffeurForcedAllocationsReport | limousineSettings | قراءة | قراءة | wide قراءة |
| K105 | /followUpReport | common, fields | 2 / 1 | 2 / 1 | — |
| K109 | /HRM/Reports | HrmSetting | HTTP 400 | HTTP 400 | — |
| K132 | /PurchaseOrdersDetailReport | common | قراءة | قراءة | wide 32 / 2 · widear 32 / 2 |
| K133 | /GrnPendingReport | common | قراءة | قراءة | wide 11 / 1 · widear 11 / 1 |
| K134 | /ItemsReturnReport | common | 6 / 1 | 6 / 1 | — |
| K135 | /DetailedStockReport | common | 35 / 2 | 35 / 2 | — |
| — | /StockSummary | common | 35 / 2 | 35 / 2 | — |
| K136 | /PartsMovingReport | common | 34 / 2 | 34 / 2 | — |
| K137 | /ItemIssueReport | common | 7 / 1 | 7 / 1 | — |
| K138 | /PurchaseDetailsReport | common | قراءة | قراءة | wide 7 / 1 · widear 7 / 1 |
| K149 | /LabourActivitiesReport | workshopSetting | قراءة | قراءة | wide مراجعة · repeaten مراجعة · repeatar مراجعة · periodEn 12 / 1 · periodAr 12 / 1 · phoneAr 12 / 1 |
| — | /reconciliationReport | LinkAccounts, approvalLevel | قراءة | قراءة | wide قراءة |
| K193 | /LoanEMI | Common · financing candidate | 4 / 1 | 4 / 1 | — |
| K194 | /Loans | Common · financing candidate | قراءة | قراءة | wide 4 / 1 · widear 4 / 1 |
| K195 | /LoanDetails | Common · financing candidate | قراءة | قراءة | wide 4 / 1 · widear 4 / 1 |
| K198 | /depreciationReportFy | common, LinkAccounts | 3 / 1 | 3 / 1 | — |
| — | /Reports | common, FinancialReportSettings | مجموعة | مجموعة | wide مجموعة |

## روابط مجموعة التقارير

| المسار | كمبيوتر إنجليزي 1366 | موبايل عربي 390 | إعادة |
| --- | --- | --- | --- |
| /Reports/AgreementOutstandingInvoices | 3 / 1 | 3 / 1 |  |
| /Reports/AgreementsReport | Excel 5 | Excel 5 | fixen Excel 5 |
| /Reports/AmortizationFy | مراجعة | مراجعة | fixen مراجعة · selecteden قراءة · selectedar قراءة |
| /Reports/AmortizationReport | قراءة | قراءة |  |
| /Reports/CIDReport | Excel 12 | Excel 12 | fixen Excel 12 |
| /Reports/Collection | 18 / 2 | 18 / 2 |  |
| /Reports/CollectionAndRefunds | 11 / 3 | 11 / 3 |  |
| /Reports/CollectionAndRefunds2 | 20 / 3 | 20 / 3 |  |
| /Reports/CustomerWiseCollection | مراجعة | 7 / 1 | fixen 7 / 1 |
| /Reports/DailyBusiness | قراءة | قراءة |  |
| /Reports/DailyReport | مراجعة | 23 / 4 | fixen 23 / 4 |
| /Reports/DailyRevenueReport | تعذر التفاعل | 3 / 1 | fixen 3 / 1 |
| /Reports/DebitorReconciliation | تعذر التفاعل | 11+2 / 1 | fixen 11+2 / 1 |
| /Reports/DetailedVehicleUtilizationReport | تعذر التفاعل | 93 / 5 | fixen 93 / 3 |
| /Reports/DueForSaleVehicleReport | تعذر التفاعل | 4 / 1 | fixen 4 / 1 |
| /Reports/ExpenseReportByAccount | تعذر التفاعل | 3 / 1 | fixen 3 / 1 |
| /Reports/HigherCategoryVehicleReplacementHistoryReport | مراجعة | قراءة | fixen قراءة |
| /Reports/IdleVehicleReport | تعذر التفاعل | Excel 5+28 | fixen Excel 5+28 |
| /Reports/IncrementalSales | قراءة | قراءة |  |
| /Reports/LimoDailyRevenueReport | مراجعة | Excel 6+5 | fixen Excel 6+5 |
| /Reports/MileageExceptionReport | تعذر التفاعل | 3 / 1 | fixen 3 / 1 |
| /Reports/MonthEndLeaseAgreementOutstanding | قراءة | قراءة |  |
| /Reports/MonthlyInvoicingReport | مراجعة | 12+2 / 2 | fixen 12+2 / 2 |
| /Reports/NonRevenueKmsReport | قراءة | قراءة |  |
| /Reports/OutstandingAgreements | تعذر التفاعل | 34 / 2 | fixen 34 / 1 |
| /Reports/OutstandingsClearedInNextFy | مراجعة | مراجعة | fixen مراجعة · selecteden رفض وظيفي لعدم وجود سنة تالية · selectedar رفض وظيفي لعدم وجود سنة تالية · repeaten قراءة · repeatar قراءة |
| /Reports/OverdueAgreementsReport | قراءة | قراءة |  |
| /Reports/PermanentVehiclesReadyToGoReport | مراجعة | قراءة | fixen قراءة |
| /Reports/PointInTimeSalesPerformance | تعذر التفاعل | 3+2 / 1 | fixen 3+2 / 1 |
| /Reports/ProfitAndLoss | مراجعة | 20 / 1 | fixen 20 / 1 |
| /Reports/RentalServiceReplacementReport | قراءة | قراءة | fixen قراءة |
| /Reports/RevenueAnalysis | قراءة | قراءة |  |
| /Reports/RevenueByBranch | قراءة | قراءة |  |
| /Reports/RevenueByTariffCard | قراءة | قراءة |  |
| /Reports/RevenueByVehicleType | قراءة | قراءة |  |
| /Reports/Sale | مراجعة | قراءة | fixen قراءة |
| /Reports/SaleReportBaseOnInvoice | مراجعة | قراءة | fixen قراءة |
| /Reports/SalesPerformance | مراجعة | 4+2 / 2 | fixen 4+2 / 2 |
| /Reports/SalespersonDiscount | تعذر التفاعل | Excel 5 | fixen Excel 5 |
| /Reports/SalesPersonInvoices | مراجعة | قراءة | fixen قراءة |
| /Reports/StaffPerformanceReport | تعذر التفاعل | Excel 8 | fixen Excel 8 |
| /Reports/TaxCollection | مراجعة | معطل | fixen Excel 7 · selecteden Excel 7 · selectedar معطل · lasten Excel 7 · lastar Excel 7 |
| /Reports/TaxReturn | تعذر التفاعل | 22 / 1 | fixen 22 / 1 |
| /Reports/TrialBalance | تعذر التفاعل | 211 / 12 | fixen 211 / 12 · lasten 211 / 12 · lastar 211 / 12 |
| /Reports/TripsWithOvertimeReport | قراءة | قراءة |  |
| /Reports/VehicleAgeingReport | تعذر التفاعل | Excel 38 | fixen Excel 38 |
| /Reports/VehicleChargedVsDriven | قراءة | قراءة |  |
| /Reports/VehicleExpense | تعذر التفاعل | 5 / 1 | fixen 5 / 1 |
| /Reports/VehicleExpenseType | قراءة | قراءة | fixen قراءة |
| /Reports/VehiclePriceBasedOnTariffGroup | تعذر التفاعل | 79 / 3 | fixen 79 / 3 |
| /Reports/VehicleProfitAndLoss | تعذر التفاعل | 76 / 3 | fixen 76 / 3 |
| /Reports/VehicleProfitAndLossByChasisNo | مراجعة | مراجعة | fixen مراجعة · selecteden Excel 7 · selectedar Excel 7 |
| /Reports/VehicleRentalDetails | مراجعة | 89 / 24 | fixen 89 / 21 |
| /Reports/VehiclesPurchase | مراجعة | قراءة | fixen قراءة |
| /Reports/VehiclesRevenue | مراجعة | مراجعة | fixen مراجعة · selecteden قراءة · selectedar قراءة |
| /Reports/VehicleStatusReport | تعذر التفاعل | 72 / 3 | fixen 72 / 3 |
| /Reports/VehicleStatusReport2 | تعذر التفاعل | 31 / 1 | fixen 31 / 1 |
| /Reports/VehicleUtilizationReport | تعذر التفاعل | 11 / 1 | fixen 11 / 1 |
| /Reports/VehicleUtilizationRevenue | تعذر التفاعل | 80 / 3 | fixen 80 / 3 |
