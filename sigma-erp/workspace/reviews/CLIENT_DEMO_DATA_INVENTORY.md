# Client demo data inventory

| Item | Value |
| --- | --- |
| Status | Closed |
| Owner verification pending | yes |
| Captured | 2026-12-01 |
| Target | SQL5106, db_a82a9c_sigmaoperations1, ERP subscription 1007 |
| Related decision and handoff | [Client demo data reconciliation](CLIENT_DEMO_DATA_FINAL_RECONCILIATION.md) |

The catalog exposes 468 physical tables. The first table gives exact scoped counts for the 446 tables carrying an integer `SubscriptionId`. The last column is the scoped non-deleted count before the repair. Physical rows across child tables may represent the same business record. Zero rows in a workflow or audit table are an inventory finding and do not by themselves establish a defect. Platform subscriptions and plans use the identity/onboarding relationships for ERP linkage rather than the integer scope count shown for their storage. The remaining 22 tables are shown below.

## Tables with a direct subscription column

| Table | Physical rows, all subscriptions | Subscription 1007 rows | 1007 non-deleted after | 1007 non-deleted before |
| --- | ---: | ---: | ---: | ---: |
| dbo.Accident | 0 | 0 | 0 | 0 |
| dbo.AccidentDamageCharge | 0 | 0 | 0 | 0 |
| dbo.AccidentImage | 0 | 0 | 0 | 0 |
| dbo.Account | 216 | 216 | 204 | 204 |
| dbo.AccountBudget | 5 | 5 | 5 | 5 |
| dbo.AccountGroupDefinition | 5 | 5 | 5 | 5 |
| dbo.AccountSettings | 3 | 3 | 3 | 3 |
| dbo.AccountSubGroupDefinition | 14 | 14 | 14 | 14 |
| dbo.AccountTypeDefinition | 27 | 27 | 27 | 27 |
| dbo.AccrualApprovalLog | 0 | 0 | 0 | 0 |
| dbo.AccrualRun | 0 | 0 | 0 | 0 |
| dbo.AccrualRunLine | 0 | 0 | 0 | 0 |
| dbo.AddOn | 0 | 0 | 0 | 0 |
| dbo.AddressInfo | 10 | 10 | 10 | 10 |
| dbo.Agreement | 58 | 54 | 40 | 40 |
| dbo.AgreementDocument | 8 | 4 | 3 | 3 |
| dbo.AgreementSettings | 1 | 1 | 1 | 1 |
| dbo.AmortizationApprovalLog | 0 | 0 | 0 | 0 |
| dbo.AmortizationRun | 0 | 0 | 0 | 0 |
| dbo.AmortizationRunLine | 0 | 0 | 0 | 0 |
| dbo.AmortizationSchedule | 0 | 0 | 0 | 0 |
| dbo.ApiKeySetting | 1 | 1 | 1 | 1 |
| dbo.ApplicationUser | 0 | 0 | 0 | 0 |
| dbo.ApprovalLevel | 24 | 24 | 4 | 4 |
| dbo.ApprovalLevelAssignment | 6 | 6 | 3 | 3 |
| dbo.Asset | 6 | 6 | 0 | 0 |
| dbo.AssetType | 1 | 1 | 1 | 1 |
| dbo.AttachedDocument | 0 | 0 | 0 | 0 |
| dbo.Attendance | 14 | 14 | 12 | 12 |
| dbo.AuditTrailEntry | 1404 | 1248 | 1248 | 1248 |
| dbo.Bank | 21 | 21 | 21 | 21 |
| dbo.BankReconciliation | 0 | 0 | 0 | 0 |
| dbo.BankReconciliationLine | 0 | 0 | 0 | 0 |
| dbo.Bill | 6 | 6 | 6 | 6 |
| dbo.BillApprovalLog | 4 | 4 | 4 | 4 |
| dbo.BillDetail | 6 | 6 | 6 | 6 |
| dbo.BillingInvoice | 1 | 1 | 1 | 1 |
| dbo.BillInstallmentPayment | 2 | 2 | 2 | 2 |
| dbo.BillLoanDownPayment | 0 | 0 | 0 | 0 |
| dbo.BillSettings | 1 | 1 | 1 | 1 |
| dbo.BlackList | 15 | 15 | 15 | 15 |
| dbo.Booking | 7 | 7 | 6 | 6 |
| dbo.BookingCharge | 3085 | 3085 | 1836 | 1836 |
| dbo.BookingHistory | 6 | 6 | 6 | 6 |
| dbo.BookingNotificationFlags | 0 | 0 | 0 | 0 |
| dbo.Branch | 51 | 45 | 17 | 17 |
| dbo.BrokerSetting | 3 | 3 | 1 | 1 |
| dbo.CardTransactionBankTransfer | 6 | 6 | 6 | 6 |
| dbo.CardTransactionBankTransferDetail | 0 | 0 | 0 | 0 |
| dbo.CarMake | 8 | 8 | 8 | 8 |
| dbo.CarModel | 65 | 65 | 65 | 65 |
| dbo.CarType | 16 | 16 | 16 | 16 |
| dbo.CashDeposit | 11 | 11 | 2 | 2 |
| dbo.CashDepositDetail | 4 | 4 | 2 | 2 |
| dbo.CashFlowReportCashAccount | 0 | 0 | 0 | 0 |
| dbo.CashFlowReportRow | 13 | 13 | 13 | 13 |
| dbo.CashFlowReportRowAccount | 0 | 0 | 0 | 0 |
| dbo.CashFlowReportRowType | 30 | 30 | 30 | 30 |
| dbo.CashFlowReportSetting | 1 | 1 | 1 | 1 |
| dbo.ChangeDescriptionModel | 0 | 0 | 0 | 0 |
| dbo.ChangeRequestModel | 0 | 0 | 0 | 0 |
| dbo.ChargeSettings | 5 | 5 | 2 | 2 |
| dbo.ChartOfAccountsSettings | 0 | 0 | 0 | 0 |
| dbo.CheckCardSettings | 1 | 1 | 1 | 1 |
| dbo.ChecklistItem | 4 | 4 | 4 | 4 |
| dbo.Clause | 48 | 46 | 18 | 18 |
| dbo.ClauseType | 4 | 4 | 4 | 4 |
| dbo.CollectionMovement | 8 | 8 | 7 | 7 |
| dbo.CompanyContactPerson | 3 | 3 | 3 | 3 |
| dbo.CompanyCustomerSettings | 1 | 1 | 1 | 1 |
| dbo.ContactGroup | 7 | 7 | 7 | 7 |
| dbo.ContactInfo | 9 | 9 | 9 | 9 |
| dbo.ContactPaymentFollowup | 0 | 0 | 0 | 0 |
| dbo.CostCenter | 15 | 15 | 13 | 13 |
| dbo.CostCenterGroup | 5 | 5 | 5 | 5 |
| dbo.CostCenterSettings | 1 | 1 | 1 | 1 |
| dbo.Country | 16 | 16 | 15 | 3 |
| dbo.Coupon | 0 | 0 | 0 | 0 |
| dbo.CreditCardInfo | 79 | 79 | 60 | 60 |
| dbo.CreditNote | 12 | 12 | 10 | 10 |
| dbo.CreditNoteAccountDetail | 3 | 3 | 3 | 3 |
| dbo.CreditNoteAllocationDetail | 11 | 11 | 11 | 11 |
| dbo.CreditNoteDetail | 0 | 0 | 0 | 0 |
| dbo.CreditNoteSettings | 1 | 1 | 1 | 1 |
| dbo.Currency | 11 | 11 | 10 | 10 |
| dbo.CurrencyRate | 74 | 74 | 72 | 72 |
| dbo.CurrencyRateUsage | 25 | 25 | 25 | 25 |
| dbo.CurrencyRevaluation | 0 | 0 | 0 | 0 |
| dbo.CurrencyRevaluationLine | 0 | 0 | 0 | 0 |
| dbo.CustodyMovement | 11 | 11 | 8 | 8 |
| dbo.CustomerDeposit | 0 | 0 | 0 | 0 |
| dbo.CustomerDepositRefund | 0 | 0 | 0 | 0 |
| dbo.CustomerDepositUsage | 0 | 0 | 0 | 0 |
| dbo.CustomerDocument | 592 | 592 | 571 | 571 |
| dbo.CustomerProject | 8 | 8 | 7 | 7 |
| dbo.CustomerRequest | 2 | 2 | 2 | 2 |
| dbo.CustomLookup | 3 | 3 | 3 | 3 |
| dbo.DataEntryCorrection | 1 | 1 | 1 | 1 |
| dbo.DataEntryCorrectionModel | 0 | 0 | 0 | 0 |
| dbo.DDA | 0 | 0 | 0 | 0 |
| dbo.DebitNote | 22 | 22 | 22 | 22 |
| dbo.DebitNoteAllocationDetail | 2 | 2 | 2 | 2 |
| dbo.DebitNoteDetail | 14 | 14 | 8 | 8 |
| dbo.Deduction | 3 | 3 | 3 | 3 |
| dbo.DeliveryMovement | 16 | 16 | 15 | 15 |
| dbo.DeliveryNote | 0 | 0 | 0 | 0 |
| dbo.Department | 12 | 12 | 10 | 5 |
| dbo.DepreciationEntry | 0 | 0 | 0 | 0 |
| dbo.DirectDebitAuthorizationSetting | 4 | 4 | 1 | 1 |
| dbo.DocumentApprovalDecision | 3 | 3 | 3 | 3 |
| dbo.DocumentApprovalRun | 3 | 3 | 3 | 3 |
| dbo.DocumentApprovalStep | 3 | 3 | 3 | 3 |
| dbo.DocumentApprovalStepAssignment | 9 | 9 | 9 | 9 |
| dbo.DocumentNumberCounter | 12 | 12 | 12 | 12 |
| dbo.DocumentRequirement | 9 | 9 | 8 | 8 |
| dbo.DriverTimeSheet | 14 | 14 | 5 | 5 |
| dbo.EDarbSettings | 11 | 11 | 4 | 4 |
| dbo.Eligibility | 6 | 6 | 5 | 5 |
| dbo.EmailSMTPSettings | 0 | 0 | 0 | 0 |
| dbo.EmailTemplate | 2 | 2 | 2 | 2 |
| dbo.EnterpriseDashboardSettings | 0 | 0 | 0 | 0 |
| dbo.EntityCodeSettings | 0 | 0 | 0 | 0 |
| dbo.Equipment | 15 | 15 | 13 | 13 |
| dbo.EquipmentAgreementFinancialLog | 0 | 0 | 0 | 0 |
| dbo.EquipmentAgreementRate | 4 | 4 | 0 | 0 |
| dbo.EquipmentInvoiceTimeSheetSnapshot | 0 | 0 | 0 | 0 |
| dbo.EquipmentMasterAgreement | 2 | 2 | 0 | 0 |
| dbo.EquipmentRentalOrderActionLog | 0 | 0 | 0 | 0 |
| dbo.EquipmentSalePreparation | 0 | 0 | 0 | 0 |
| dbo.EquipmentSettings | 1 | 1 | 1 | 1 |
| dbo.ErrorLogEntry | 90 | 88 | 88 | 88 |
| dbo.ESalikSettings | 8 | 8 | 4 | 4 |
| dbo.ExpenseType | 8 | 8 | 8 | 0 |
| dbo.FieldRequirement | 9 | 9 | 7 | 7 |
| dbo.FinancialStatementRow | 0 | 0 | 0 | 0 |
| dbo.FinancialStatementRowGroup | 0 | 0 | 0 | 0 |
| dbo.FinancialStatementRowSubGroup | 0 | 0 | 0 | 0 |
| dbo.FinancialStatementRowType | 0 | 0 | 0 | 0 |
| dbo.FineDownloadCredentials | 0 | 0 | 0 | 0 |
| dbo.FineDownloadSettings | 2 | 2 | 2 | 2 |
| dbo.FineDownloadUsers | 4 | 4 | 1 | 1 |
| dbo.FineSearchRequest | 0 | 0 | 0 | 0 |
| dbo.FineSearchResult | 0 | 0 | 0 | 0 |
| dbo.FineSettings | 1 | 1 | 1 | 1 |
| dbo.FinesUserMapping | 0 | 0 | 0 | 0 |
| dbo.FiscalYear | 4 | 4 | 4 | 4 |
| dbo.FollowUps | 15 | 15 | 15 | 15 |
| dbo.FormConfiguration | 6 | 6 | 6 | 6 |
| dbo.FormField | 0 | 0 | 0 | 0 |
| dbo.FuelCharge | 1 | 1 | 1 | 1 |
| dbo.GoodsReceivedNote | 3 | 3 | 3 | 3 |
| dbo.GoodsReceivedNoteApprovalLog | 0 | 0 | 0 | 0 |
| dbo.GoodsReceivedNoteDetail | 3 | 3 | 3 | 3 |
| dbo.HrmSetting | 1 | 1 | 1 | 1 |
| dbo.IndividualCustomerSettings | 1 | 1 | 1 | 1 |
| dbo.Industry | 10 | 10 | 9 | 4 |
| dbo.InvoiceBase | 79 | 79 | 22 | 22 |
| dbo.InvoiceGenerationRequest | 0 | 0 | 0 | 0 |
| dbo.InvoiceGenerationResult | 0 | 0 | 0 | 0 |
| dbo.InvoiceLine | 0 | 0 | 0 | 0 |
| dbo.InvoiceSettings | 1 | 1 | 1 | 1 |
| dbo.Item | 58 | 57 | 29 | 21 |
| dbo.ItemIssue | 10 | 10 | 9 | 9 |
| dbo.ItemIssueApprovalLog | 0 | 0 | 0 | 0 |
| dbo.ItemIssueItem | 16 | 16 | 15 | 15 |
| dbo.ItemPriceSetting | 0 | 0 | 0 | 0 |
| dbo.ItemRequisition | 5 | 5 | 5 | 5 |
| dbo.ItemRequisitionItem | 6 | 6 | 6 | 6 |
| dbo.ItemReturn | 4 | 4 | 3 | 3 |
| dbo.ItemReturnApprovalLog | 0 | 0 | 0 | 0 |
| dbo.ItemReturnItem | 11 | 11 | 5 | 5 |
| dbo.ItemReturnSettings | 1 | 1 | 1 | 1 |
| dbo.ItemSettings | 1 | 1 | 1 | 1 |
| dbo.ItemType | 2 | 2 | 2 | 2 |
| dbo.Job | 19 | 19 | 18 | 18 |
| dbo.JobCategory | 18 | 18 | 17 | 14 |
| dbo.JobDetail | 12 | 12 | 12 | 12 |
| dbo.JobEstimation | 7 | 7 | 7 | 7 |
| dbo.JobEstimationItem | 7 | 7 | 7 | 7 |
| dbo.JobEstimationJob | 7 | 7 | 7 | 7 |
| dbo.JobEstimationLabour | 6 | 6 | 6 | 6 |
| dbo.JobEstimationLog | 9 | 9 | 9 | 9 |
| dbo.JobEstimationLogAttachment | 0 | 0 | 0 | 0 |
| dbo.JobEstimationMisc | 6 | 6 | 6 | 6 |
| dbo.JobExternalWork | 9 | 9 | 9 | 9 |
| dbo.JobItem | 12 | 12 | 12 | 12 |
| dbo.JobLabour | 11 | 11 | 11 | 11 |
| dbo.JobLabourTimeLog | 3 | 3 | 3 | 3 |
| dbo.JobLog | 2 | 2 | 2 | 2 |
| dbo.JobLogAttachment | 0 | 0 | 0 | 0 |
| dbo.JobMisc | 11 | 11 | 11 | 11 |
| dbo.JobSettings | 1 | 1 | 1 | 1 |
| dbo.JournalVoucher | 58 | 58 | 55 | 55 |
| dbo.JournalVoucherAllocation | 14 | 14 | 10 | 10 |
| dbo.JournalVoucherApprovalLog | 3 | 3 | 3 | 3 |
| dbo.JournalVoucherDetail | 175 | 175 | 156 | 156 |
| dbo.JVSettings | 1 | 1 | 1 | 1 |
| dbo.LabourActivities | 13 | 13 | 9 | 9 |
| dbo.LabourRate | 18 | 18 | 5 | 5 |
| dbo.Language | 8 | 8 | 7 | 7 |
| dbo.LanguageSettings | 0 | 0 | 0 | 0 |
| dbo.LanguageTextOverride | 5 | 5 | 4 | 4 |
| dbo.LeaseAgreementAdditionalCharge | 0 | 0 | 0 | 0 |
| dbo.LeaseAgreementDiscount | 2 | 2 | 2 | 2 |
| dbo.LeaseAgreementDocument | 1 | 1 | 1 | 1 |
| dbo.LeaseAgreementDriverReplacement | 1 | 1 | 1 | 1 |
| dbo.LeaseAgreementLog | 2 | 2 | 2 | 2 |
| dbo.LeaseAgreementPaymentInstruction | 1 | 1 | 1 | 1 |
| dbo.LeaseAgreementPaymentInstructionCheque | 1 | 1 | 1 | 1 |
| dbo.LeaseAgreementVehicleReplacement | 0 | 0 | 0 | 0 |
| dbo.LeaseCostParameter | 19 | 19 | 17 | 17 |
| dbo.LeaseCostSetting | 10 | 10 | 6 | 6 |
| dbo.LeaseCostSettingItem | 39 | 39 | 8 | 8 |
| dbo.LeaseInquiry | 10 | 10 | 5 | 5 |
| dbo.LeaseInquiryItem | 32 | 32 | 10 | 10 |
| dbo.LeaseInquirySettings | 1 | 1 | 1 | 1 |
| dbo.LeaseInquiryStageHistory | 3 | 3 | 1 | 1 |
| dbo.LeaseInvoiceItem | 0 | 0 | 0 | 0 |
| dbo.LeaseMasterAgreement | 9 | 9 | 9 | 9 |
| dbo.LeaseQuotation | 12 | 12 | 6 | 6 |
| dbo.LeaseQuotationItem | 19 | 19 | 8 | 8 |
| dbo.LeaseTariff | 3 | 3 | 3 | 3 |
| dbo.LeaseTariffExtraCharge | 1 | 1 | 1 | 1 |
| dbo.LeaseTariffMileage | 2 | 2 | 2 | 2 |
| dbo.LeaseTariffProtection | 2 | 2 | 2 | 2 |
| dbo.LeaseTariffRentalRate | 1 | 1 | 1 | 1 |
| dbo.Leave | 10 | 10 | 7 | 7 |
| dbo.LeaveOpeningBalance | 1 | 1 | 1 | 1 |
| dbo.LeaveType | 3 | 3 | 2 | 2 |
| dbo.LeaveTypeApprover | 1 | 1 | 0 | 0 |
| dbo.LetterHeadSettings | 0 | 0 | 0 | 0 |
| dbo.LimoQuotation | 9 | 9 | 8 | 8 |
| dbo.LimoQuotationSettings | 1 | 1 | 1 | 1 |
| dbo.LimousineInvoiceTrip | 0 | 0 | 0 | 0 |
| dbo.LimousineSettings | 8 | 8 | 8 | 8 |
| dbo.LimousineTariff | 73 | 73 | 65 | 65 |
| dbo.LinkAccounts | 263 | 263 | 209 | 209 |
| dbo.LoanEMI | 108 | 108 | 108 | 108 |
| dbo.LoanPaymentPlan | 3 | 3 | 3 | 3 |
| dbo.LoanScheduleRevision | 0 | 0 | 0 | 0 |
| dbo.Location | 39 | 39 | 36 | 33 |
| dbo.LubricationJob | 4 | 4 | 3 | 3 |
| dbo.LubricationJobItem | 4 | 4 | 4 | 4 |
| dbo.MasterDarbSettings | 1 | 1 | 1 | 1 |
| dbo.MasterSalikSettings | 1 | 1 | 1 | 1 |
| dbo.MessageLog | 1 | 1 | 1 | 1 |
| dbo.MiscInvoiceItem | 15 | 15 | 15 | 15 |
| dbo.MonthClose | 48 | 48 | 48 | 48 |
| dbo.NationalIdFormatSettingModel | 12 | 12 | 1 | 1 |
| dbo.NationIDFormat | 7 | 7 | 7 | 7 |
| dbo.NonRentalMovement | 0 | 0 | 0 | 0 |
| dbo.NotificationRecipients | 0 | 0 | 0 | 0 |
| dbo.NotificationSettings | 0 | 0 | 0 | 0 |
| dbo.NRM | 20 | 20 | 16 | 16 |
| dbo.OpeningBalanceAccount | 1 | 1 | 1 | 1 |
| dbo.OpeningBalanceBatch | 1 | 1 | 1 | 1 |
| dbo.OpeningBalanceCostCenter | 0 | 0 | 0 | 0 |
| dbo.OpeningBalanceCustomer | 0 | 0 | 0 | 0 |
| dbo.OpeningBalanceDeposit | 0 | 0 | 0 | 0 |
| dbo.OpeningBalancePrepaid | 0 | 0 | 0 | 0 |
| dbo.OpeningBalanceStaff | 1 | 0 | 0 | 0 |
| dbo.OpeningBalanceStock | 0 | 0 | 0 | 0 |
| dbo.OpeningBalanceSupplier | 0 | 0 | 0 | 0 |
| dbo.Overtime | 16 | 16 | 15 | 15 |
| dbo.OvertimeProcessRun | 0 | 0 | 0 | 0 |
| dbo.Partner | 408 | 408 | 296 | 290 |
| dbo.PartnerAddress | 368 | 368 | 353 | 347 |
| dbo.PartnerBillingInfo | 126 | 126 | 117 | 117 |
| dbo.Payment | 16 | 16 | 12 | 12 |
| dbo.PaymentApprovalLog | 0 | 0 | 0 | 0 |
| dbo.PaymentDetail | 2 | 2 | 2 | 2 |
| dbo.PaymentGateway | 1 | 1 | 1 | 1 |
| dbo.PaymentMethod | 16 | 16 | 10 | 10 |
| dbo.PaymentSettings | 1 | 1 | 1 | 1 |
| dbo.PaymentTransaction | 0 | 0 | 0 | 0 |
| dbo.PayrollLine | 13 | 13 | 13 | 13 |
| dbo.PayrollPayment | 0 | 0 | 0 | 0 |
| dbo.PayrollPaymentVoid | 0 | 0 | 0 | 0 |
| dbo.PayrollRun | 2 | 2 | 2 | 2 |
| dbo.PayrollRunLog | 3 | 3 | 3 | 3 |
| dbo.PayrollRunRevision | 2 | 2 | 2 | 2 |
| dbo.PDCPayable | 15 | 15 | 3 | 3 |
| dbo.PDCReceivable | 24 | 24 | 4 | 4 |
| dbo.Permission | 12 | 2 | 2 | 2 |
| dbo.PlanFeature | 3 | 0 | 0 | 0 |
| dbo.POSettings | 0 | 0 | 0 | 0 |
| dbo.PreTerminationRule | 53 | 53 | 13 | 13 |
| dbo.Product | 1 | 0 | 0 | 0 |
| dbo.ProductEdition | 1 | 0 | 0 | 0 |
| dbo.ProductFeature | 1 | 0 | 0 | 0 |
| dbo.ProductModule | 1 | 0 | 0 | 0 |
| dbo.Project | 1 | 1 | 1 | 1 |
| dbo.Provision | 0 | 0 | 0 | 0 |
| dbo.ProvisionDetail | 0 | 0 | 0 | 0 |
| dbo.ProvisionOccurrence | 0 | 0 | 0 | 0 |
| dbo.PurchaseOrder | 24 | 24 | 22 | 22 |
| dbo.PurchaseOrderApprovalLog | 10 | 10 | 10 | 10 |
| dbo.PurchaseOrderDetail | 28 | 28 | 28 | 28 |
| dbo.PurchaseRequest | 9 | 9 | 8 | 8 |
| dbo.PurchaseRequestApprovalLog | 5 | 5 | 5 | 5 |
| dbo.PurchaseRequestDetail | 10 | 10 | 9 | 9 |
| dbo.PurchaseRequestSettings | 1 | 1 | 1 | 1 |
| dbo.PurchaseReturn | 5 | 5 | 3 | 3 |
| dbo.PurchaseReturnApprovalLog | 0 | 0 | 0 | 0 |
| dbo.PurchaseReturnDetail | 7 | 7 | 4 | 4 |
| dbo.PurchaseReturnGoodsLine | 0 | 0 | 0 | 0 |
| dbo.QrLabel | 0 | 0 | 0 | 0 |
| dbo.Quotation | 5 | 5 | 4 | 4 |
| dbo.QuotationDetail | 7 | 7 | 5 | 5 |
| dbo.QuoteRequest | 0 | 0 | 0 | 0 |
| dbo.QuoteRequestModule | 0 | 0 | 0 | 0 |
| dbo.Receipt | 8 | 8 | 8 | 8 |
| dbo.ReceiptAllocationDetail | 1 | 1 | 1 | 1 |
| dbo.ReceiptApprovalLog | 0 | 0 | 0 | 0 |
| dbo.Refund | 0 | 0 | 0 | 0 |
| dbo.RegistrationSettings | 1 | 1 | 1 | 1 |
| dbo.RentalAgreementDocument | 1 | 0 | 0 | 0 |
| dbo.RentalAgreementLog | 9 | 9 | 9 | 9 |
| dbo.RentalAgreementPricingSnapshot | 0 | 0 | 0 | 0 |
| dbo.RentalBillingCharge | 0 | 0 | 0 | 0 |
| dbo.RentalBookingNotification | 9 | 9 | 9 | 9 |
| dbo.RentalInvoiceEmail | 0 | 0 | 0 | 0 |
| dbo.RentalInvoiceItem | 3 | 3 | 3 | 3 |
| dbo.RentalMasterAgreement | 4 | 4 | 4 | 4 |
| dbo.RentalNotificationEvents | 0 | 0 | 0 | 0 |
| dbo.RentalQuotation | 15 | 15 | 6 | 6 |
| dbo.RentalQuotationItem | 37 | 37 | 10 | 10 |
| dbo.RentalQuotationSettings | 1 | 1 | 1 | 1 |
| dbo.RentalSettlementCase | 0 | 0 | 0 | 0 |
| dbo.ReplacementReason | 9 | 9 | 6 | 6 |
| dbo.Role | 12 | 3 | 3 | 3 |
| dbo.RolePermission | 9 | 2 | 2 | 2 |
| dbo.SalaryPackage | 193 | 193 | 181 | 181 |
| dbo.SalaryVoucher | 3 | 3 | 3 | 3 |
| dbo.SaleOrder | 1 | 1 | 1 | 1 |
| dbo.SaleOrderItem | 1 | 1 | 1 | 1 |
| dbo.SaleOrigin | 14 | 14 | 5 | 5 |
| dbo.SalesAgreement | 7 | 7 | 5 | 5 |
| dbo.SalesAgreementInvoice | 1 | 1 | 1 | 1 |
| dbo.SalesAgreementInvoiceAllocation | 0 | 0 | 0 | 0 |
| dbo.SalesAgreementInvoiceItem | 0 | 0 | 0 | 0 |
| dbo.SalesAgreementItem | 9 | 9 | 6 | 6 |
| dbo.SalesAgreementPayment | 7 | 7 | 5 | 5 |
| dbo.SalesDeliveryNote | 0 | 0 | 0 | 0 |
| dbo.SalesQuotation | 7 | 7 | 5 | 5 |
| dbo.SalesQuotationItem | 9 | 9 | 8 | 8 |
| dbo.SandboxMonthlyRenewal | 0 | 0 | 0 | 0 |
| dbo.ServiceChecklistItem | 67 | 67 | 62 | 62 |
| dbo.ServiceItem | 16 | 16 | 13 | 13 |
| dbo.ServicePart | 5 | 5 | 2 | 2 |
| dbo.ServiceProfile | 4 | 4 | 2 | 2 |
| dbo.SettingsApprovalModel | 1 | 1 | 1 | 1 |
| dbo.SettingsCommonModel | 1 | 1 | 1 | 1 |
| dbo.SettingsCostCentersModel | 8 | 8 | 8 | 8 |
| dbo.SettingsDocumentNumberInvoiceTypes | 682 | 682 | 38 | 75 |
| dbo.SettingsDocumentNumberModel | 2 | 2 | 1 | 1 |
| dbo.SettingsEmailSmtpModel | 2 | 2 | 2 | 2 |
| dbo.SettingsFinesModel | 0 | 0 | 0 | 0 |
| dbo.SettingsFormsAndFieldsModel | 3 | 3 | 3 | 3 |
| dbo.SettingsHolidayModel | 15 | 15 | 7 | 7 |
| dbo.SettingsNotificationModel | 0 | 0 | 0 | 0 |
| dbo.SettingsProfileModel | 1 | 1 | 1 | 1 |
| dbo.SettingsSmtpModel | 1 | 1 | 1 | 1 |
| dbo.SettingsTrafficFile | 1 | 1 | 1 | 1 |
| dbo.Shift | 9 | 9 | 8 | 8 |
| dbo.SourceCode | 4 | 4 | 2 | 2 |
| dbo.SponserShip | 3 | 3 | 3 | 3 |
| dbo.StaffBankAccount | 1 | 1 | 1 | 1 |
| dbo.StaffDesignation | 10 | 10 | 3 | 3 |
| dbo.StaffProfile | 3 | 3 | 3 | 3 |
| dbo.StaffRole | 3 | 3 | 3 | 3 |
| dbo.StaffSettings | 1 | 1 | 1 | 1 |
| dbo.StaffTimesheet | 2 | 2 | 1 | 1 |
| dbo.StockTransfer | 2 | 2 | 1 | 1 |
| dbo.StockTransferApprovalLog | 0 | 0 | 0 | 0 |
| dbo.StockTransferItem | 2 | 2 | 1 | 1 |
| dbo.Subscription | 3 | 0 | 0 | 0 |
| dbo.SubscriptionAuditLog | 1 | 0 | 0 | 0 |
| dbo.SubscriptionHistory | 3 | 0 | 0 | 0 |
| dbo.SubscriptionInvoice | 0 | 0 | 0 | 0 |
| dbo.SubscriptionPayment | 0 | 0 | 0 | 0 |
| dbo.SubscriptionPlan | 3 | 0 | 0 | 0 |
| dbo.SupplierSettings | 1 | 1 | 1 | 1 |
| dbo.SupportRequest | 1 | 1 | 1 | 1 |
| dbo.SupportRequestModel | 0 | 0 | 0 | 0 |
| dbo.SupportSlaAgreement | 1 | 1 | 1 | 1 |
| dbo.Tariff | 10 | 10 | 4 | 4 |
| dbo.TariffCard | 21 | 21 | 8 | 8 |
| dbo.TariffExtraCharge | 0 | 0 | 0 | 0 |
| dbo.TariffGroup | 6 | 6 | 6 | 6 |
| dbo.TariffMileage | 0 | 0 | 0 | 0 |
| dbo.TariffProtection | 2 | 2 | 2 | 2 |
| dbo.TariffRentalRate | 1 | 1 | 1 | 1 |
| dbo.TariffSetting | 84 | 84 | 3 | 3 |
| dbo.Tenant | 3 | 0 | 0 | 0 |
| dbo.TenantDomain | 0 | 0 | 0 | 0 |
| dbo.TenantOnboarding | 3 | 0 | 0 | 0 |
| dbo.TenantProvisioningStep | 14 | 0 | 0 | 0 |
| dbo.TenantUsage | 0 | 0 | 0 | 0 |
| dbo.TimeSheet | 0 | 0 | 0 | 0 |
| dbo.TimeSheetApprovalLog | 0 | 0 | 0 | 0 |
| dbo.TollAccount | 0 | 0 | 0 | 0 |
| dbo.TrafficFile | 1 | 1 | 1 | 1 |
| dbo.TrafficFiles_v2 | 1 | 1 | 1 | 1 |
| dbo.TrafficFine | 6 | 6 | 6 | 6 |
| dbo.Transaction | 0 | 0 | 0 | 0 |
| dbo.TransactionItem | 0 | 0 | 0 | 0 |
| dbo.TransportationAgreement | 15 | 15 | 11 | 11 |
| dbo.TransportationAgreementItem | 12 | 12 | 9 | 9 |
| dbo.TripBooking | 36 | 36 | 31 | 31 |
| dbo.TripBookingHistory | 5 | 5 | 5 | 5 |
| dbo.TripGridCustomization | 0 | 0 | 0 | 0 |
| dbo.TripType | 19 | 19 | 16 | 16 |
| dbo.UnitsOfMeasures | 12 | 12 | 11 | 4 |
| dbo.UsageLimitViolation | 0 | 0 | 0 | 0 |
| dbo.UsageSnapshot | 0 | 0 | 0 | 0 |
| dbo.User | 14 | 8 | 8 | 8 |
| dbo.UserAccessRevision | 10 | 7 | 7 | 7 |
| dbo.UserBranchAccess | 10 | 7 | 7 | 7 |
| dbo.UserBranchPreferences | 3 | 2 | 2 | 2 |
| dbo.UserPermissionGrant | 19 | 0 | 0 | 0 |
| dbo.UserRoleAssignment | 12 | 2 | 2 | 2 |
| dbo.Vehicle | 311 | 307 | 76 | 76 |
| dbo.VehicleCategory | 23 | 23 | 23 | 23 |
| dbo.VehicleExpense | 3 | 3 | 3 | 3 |
| dbo.VehicleExpenseSettings | 1 | 1 | 1 | 1 |
| dbo.VehicleNotReadyReason | 25 | 25 | 15 | 15 |
| dbo.VehicleQRLabel | 4 | 4 | 4 | 4 |
| dbo.VehicleService | 8 | 8 | 6 | 6 |
| dbo.VehicleServiceBooking | 1 | 1 | 1 | 1 |
| dbo.VehicleServiceBookingHistory | 2 | 2 | 2 | 2 |
| dbo.VehicleServiceBookingItem | 3 | 3 | 3 | 3 |
| dbo.VehicleServicePlan | 4 | 4 | 4 | 4 |
| dbo.VehicleSettings | 1 | 1 | 1 | 1 |
| dbo.VehicleStatuses | 30 | 30 | 30 | 30 |
| dbo.VehicleType | 24 | 24 | 23 | 23 |
| dbo.VoucherReason | 3 | 3 | 2 | 2 |
| dbo.VoucherType | 1 | 1 | 1 | 1 |
| dbo.Warranty | 45 | 45 | 24 | 24 |
| dbo.WhatsAppSettings | 1 | 1 | 1 | 1 |
| dbo.WorkOrder | 25 | 25 | 20 | 20 |
| dbo.WorkOrderItem | 22 | 22 | 20 | 20 |
| dbo.Workshop | 3 | 3 | 3 | 3 |
| dbo.WorkshopActivity | 1 | 1 | 1 | 1 |
| dbo.WorkshopMovement | 18 | 18 | 18 | 18 |
| dbo.WorkshopSetting | 5 | 5 | 1 | 1 |
| **Total scoped physical rows** | — | **10920** | **7755** | **7729** |

## Inherited tables with scope on the parent

| Table | Tenant root | All physical rows | Subscription 1007 rows | 1007 non-deleted |
| --- | --- | ---: | ---: | ---: |
| dbo.Company | dbo.Partner | 71 | 71 | 61 |
| dbo.Contact | dbo.Partner | 65 | 65 | 55 |
| dbo.Customer | dbo.Partner | 9 | 9 | 8 |
| dbo.Driver | dbo.Partner | 70 | 70 | 52 |
| dbo.EquipmentRentalInvoice | dbo.InvoiceBase | 0 | 0 | 0 |
| dbo.IndividualPartner | dbo.Partner | 117 | 117 | 54 |
| dbo.Invoice | dbo.InvoiceBase | 60 | 60 | 7 |
| dbo.LeaseAgreement | dbo.Agreement | 30 | 30 | 29 |
| dbo.LimousineInvoice | dbo.InvoiceBase | 9 | 9 | 5 |
| dbo.MemberPartner | dbo.Partner | 220 | 220 | 137 |
| dbo.MiscellaneousInvoice | dbo.InvoiceBase | 7 | 7 | 7 |
| dbo.PersonBase | dbo.Partner | 9 | 9 | 8 |
| dbo.RentalAgreement | dbo.Agreement | 26 | 22 | 9 |
| dbo.Staff | dbo.Partner | 32 | 32 | 30 |
| dbo.Supplier | dbo.Partner | 43 | 43 | 35 |
| dbo.TaxAdvanceInvoice | dbo.InvoiceBase | 3 | 3 | 3 |
| dbo.TransportationInvoice | dbo.InvoiceBase | 0 | 0 | 0 |

## Shared database metadata

These counts come from SQL Server's base index partition inventory. They describe storage, without examining contents.

| Table | Physical rows |
| --- | ---: |
| dbo.__EFMigrationsHistory | 67 |
| dbo.__SigmaSubscriptionMigrationsHistory | 2 |
| dbo.LocalizationBaseline | 44978 |
| dbo.LocalizationKey | 20629 |
| dbo.sysdiagrams | 2 |

## Non-deleted child rows referencing a soft-deleted parent

The read checked 8427 non-null relationship instances. It found zero physically missing parents and zero cross-subscription links in the scoped relationships with a tenant-owned parent. All 836 declared foreign keys were trusted and enabled. The database retains 367 relationships to soft-deleted parents. A live child with an archived parent is a review candidate and may be intentionally retained history. Multiple relationships may involve one record.

| Referencing table | Column | Parent table | Remaining rows |
| --- | --- | --- | ---: |
| dbo.CustomerDocument | VehicleId | dbo.Vehicle | 230 |
| dbo.CustomerDocument | PartnerId | dbo.Partner | 64 |
| dbo.Partner | BranchId | dbo.Branch | 11 |
| dbo.CreditCardInfo | PartnerId | dbo.Partner | 8 |
| dbo.CreditNoteAllocationDetail | CreditNoteId | dbo.CreditNote | 4 |
| dbo.Item | StockBranchId | dbo.Branch | 4 |
| dbo.RentalQuotationItem | RentalQuotationId | dbo.RentalQuotation | 4 |
| dbo.CustomerDocument | EquipmentId | dbo.Equipment | 3 |
| dbo.SalesQuotationItem | SalesQuotationId | dbo.SalesQuotation | 3 |
| dbo.TransportationAgreementItem | PickUpLocationId | dbo.Branch | 3 |
| dbo.Warranty | VehicleId | dbo.Vehicle | 3 |
| dbo.WorkOrderItem | WorkOrderId | dbo.WorkOrder | 3 |
| dbo.DeliveryMovement | AgreementId | dbo.Agreement | 2 |
| dbo.LeaseInquiryItem | LeaseInquiryId | dbo.LeaseInquiry | 2 |
| dbo.LeaseQuotationItem | LeaseQuotationId | dbo.LeaseQuotation | 2 |
| dbo.PurchaseOrderDetail | PurchaseOrderId | dbo.PurchaseOrder | 2 |
| dbo.TripBooking | DropOffLocationId | dbo.Location | 2 |
| dbo.VehicleQRLabel | BranchId | dbo.Branch | 2 |
| dbo.Warranty | EquipmentId | dbo.Equipment | 2 |
| dbo.Agreement | BranchId | dbo.Branch | 1 |
| dbo.Booking | PickUpLocationId | dbo.Branch | 1 |
| dbo.Booking | DropOffLocationId | dbo.Branch | 1 |
| dbo.BookingCharge | BookingId | dbo.Booking | 1 |
| dbo.BookingHistory | BookingId | dbo.Booking | 1 |
| dbo.CustomerDocument | BookingId | dbo.Booking | 1 |
| dbo.DeliveryMovement | CustomerId | dbo.Partner | 1 |
| dbo.ItemIssueItem | ItemId | dbo.Item | 1 |
| dbo.LubricationJobItem | LubricationJobId | dbo.LubricationJob | 1 |
| dbo.Receipt | AgreementId | dbo.Agreement | 1 |
| dbo.RentalQuotation | BranchId | dbo.Branch | 1 |
| dbo.Vehicle | BranchId | dbo.Branch | 1 |
| dbo.VehicleServiceBooking | AgreementId | dbo.Agreement | 1 |
