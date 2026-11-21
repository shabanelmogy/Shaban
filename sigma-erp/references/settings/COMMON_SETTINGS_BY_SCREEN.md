# Common settings by screen

Owner inventory: Speed **Settings > Common** (owner screenshots, 2026-11-21), compared
with Sigma's Common page (`Administration/Settings/components/common`) and its saved
model `SettingsCommonModel` on 2026-11-21. Settings are grouped by the screen that
consumes them, so a screen review starts from its own section. The full review and
the completion plan are in `reviews/COMMON_SETTINGS_FEATURE_REVIEW.md`.

**When reviewing a screen**, open its section below and record each row in the screen
contract: the rule it controls, its default when absent, and the owner that enforces
it (server for validation, calculation, numbering and posting; client only for
presentation). A Missing or Not saved row is completed in that screen's task: add
or fix the field on the Common page and its model, then implement the consumer.
A label states intent only; trace the actual reader before relying on it
(`README.md` steps 2 to 5).

| Status | Meaning | Count |
|---|---|---|
| Missing | Not on Sigma's Common page | 78 |
| Not saved | On the page, but `SettingsCommonModel` has no matching field, so Save drops it | 147 |
| Saved, no reader | Saved; no backend service or frontend screen outside Settings reads it | 64 |
| Read | Saved and read outside Settings (reader files listed; the rule itself still needs review) | 20 |

Sigma control names are the form controls of the Common page. "Readers" lists files
outside the Settings module that reference the saved property (automatic search;
confirm the path in the screen review).

## Sections

- [System, localization and numbering](#system-localization-and-numbering)
- [Tax](#tax)
- [Rental terms and pricing rules](#rental-terms-and-pricing-rules)
- [Rental agreement: open, extend, close](#rental-agreement-open-extend-close)
- [Booking and rental quotation](#booking-and-rental-quotation)
- [Lease agreement and lease invoicing](#lease-agreement-and-lease-invoicing)
- [Rental invoicing engine](#rental-invoicing-engine)
- [Advance tax receipts and invoices](#advance-tax-receipts-and-invoices)
- [Miscellaneous invoice](#miscellaneous-invoice)
- [Receipts, allocation and card payments](#receipts-allocation-and-card-payments)
- [Cash deposits and card bank transfers](#cash-deposits-and-card-bank-transfers)
- [Supplier bills and payments](#supplier-bills-and-payments)
- [Purchasing and inventory](#purchasing-and-inventory)
- [Vouchers, journals and period closing](#vouchers-journals-and-period-closing)
- [Statements of account and receivables](#statements-of-account-and-receivables)
- [Operational and financial reports](#operational-and-financial-reports)
- [Dashboard](#dashboard)
- [Customers, contacts, branches and staff](#customers-contacts-branches-and-staff)
- [Fleet and vehicle master](#fleet-and-vehicle-master)
- [Vehicle movements](#vehicle-movements)
- [Workshop and job card](#workshop-and-job-card)
- [Assets, depreciation, total loss and accidents](#assets-depreciation-total-loss-and-accidents)
- [Amortization](#amortization)
- [Cheques and PDC](#cheques-and-pdc)
- [Loan bills](#loan-bills)
- [Fuel](#fuel)
- [Tolls and fines](#tolls-and-fines)
- [Web booking and API keys](#web-booking-and-api-keys)
- [Limousine](#limousine)

## System, localization and numbering

Consumers: All screens; Settings > General.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Time Zone | `timeZone` | Read | amortization-fy.component.ts, user.model.ts |
| Date Format | `dateFormat` | Read | date-picker.directive.ts |
| Tenant Login Time Out | `tenantLoginTimeout` | Saved, no reader |  |
| Currency Code | `currencyCode` | Read | AccountReportsService.cs, AccrualsService.Lifecycle.cs, AccrualsService.cs … |
| Currency Name | `currencyName` | Read | amount-in-words.ts, deposit.component.ts, details.component.ts … |
| Decimal Currency Name | `decimalCurrencyName` | Read | amount-in-words.ts, deposit.component.ts, details.component.ts … |
| Auto Calculate Amount In Words | `autoCalculateAmountInWords` | Saved, no reader |  |
| Currency Decimals | `currencyDecimals` | Read | amount-in-words.ts, deposit.component.ts, details.component.ts … |
| Auto Fixed Decimal Rounding | `autoFixedDecimalRounding` | Not saved |  |
| Warning On Changing Branch | `warningOnChangingBranch` | Not saved |  |
| Do not Add Dash In Voucher No | `doNotAddDashInVoucherNo` | Not saved |  |
| Enable Cost Center Group 2 | `enableCostCenterGroup2` | Saved, no reader |  |

## Tax

Consumers: Tax preview and posting owners; invoices, bills, JV import.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Tax Percentage | `taxPercentage` | Read | SalesAgreementService.cs, SalesQuotationService.cs, TaxPolicyService.cs … |
| Tax Inclusive | `taxInclusion` | Read | TaxPolicyService.cs |
| Post Tax Inclusive | `taxInclusion` | Read | TaxPolicyService.cs |
| Is Tax Optional | `isTaxOptional` | Read | ItemRequisitionService.cs, PurchaseRequestService.cs, RentalInvoiceSourceService.cs … |
| Apply tax on Toll/Fine/Parking surcharge for tax exempted customers | `applyTaxOnTollFineParkingSurchargeForTaxExemptedCustomers` | Saved, no reader |  |
| Tax Calculation On Bill Import | — | Missing |  |
| Tax Percentage In Bill And Jv Import | `taxPercentageInBillAndJvImport` | Not saved |  |
| Import Voucher Lines With Tax | `importVoucherLinesWithTax` | Not saved |  |

## Rental terms and pricing rules

Consumers: Rental Agreement, Booking, Tariff, invoicing engine.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Weekly/Monthly Rental | `enableWeeklyMonthlyRental` | Saved, no reader |  |
| Enable Hourly Rental | `enableHourlyRental` | Saved, no reader |  |
| Rental Grace Period for Individual (minutes) | `rentalGracePeriodIndividualMinutes` | Saved, no reader |  |
| Rental grace period in minutes for company | `rentalGracePeriodCompanyMinutes` | Saved, no reader |  |
| Individual Grace Period (hours) | — | Missing |  |
| Company Grace Period (hours) | — | Missing |  |
| Use daily rate if days From | `dailyRateFromDays` | Saved, no reader |  |
| Use daily rate if days To | `dailyRateToDays` | Saved, no reader |  |
| Use weekly rate if days From | `weeklyRateFromDays` | Saved, no reader |  |
| Use weekly rate if days To | `weeklyRateToDays` | Saved, no reader |  |
| Young driver: If Experience Less Than Years | `youngDriverExperienceYears` | Saved, no reader |  |
| Young driver: If Age Less Than Years | `ageLessThanYears` | Not saved |  |
| Half Day Slab1 From | `halfDaySlab1Fom` | Not saved |  |
| Half Day Slab1 To | `halfDaySlab1To` | Not saved |  |
| Half Day Slab2 From | `halfDaySlab2Fom` | Not saved |  |
| Half Day Slab2 To | `halfDaySlab2To` | Not saved |  |
| WeekEnd Day1 | `weekEndDay1` | Not saved |  |
| WeekEnd Day2 | `weekEndDay2` | Not saved |  |
| Mix Weekend With Normal Rental | `mixWeekEnds` | Not saved |  |
| Weekend KMs Limit | `weekEndKMsLimit` | Not saved |  |
| Automatically Split Following Charges For Broker | `autoSplitChargesForBroker` | Saved, no reader |  |
| Reflect All Charge Types from Settings in Rental Tariff | — | Missing |  |

## Rental agreement: open, extend, close

Consumers: Rental Agreement editor and check-in/check-out.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Manual Agreement No Field | `enableManualAgreementNoField` | Not saved |  |
| Sales Person Is Mandatory In Customer While Opening Rental Agreement | `salesPersonMandatoryInCustomerWhileOpeningRentalAgreement` | Saved, no reader |  |
| SalesPerson Selection Instead of Searching | `salesPersonSelectionInsteadOfSearching` | Not saved |  |
| Enable Pick And Drop Location In Agreement | `enablePickAndDropLocationInAgreement` | Not saved |  |
| Take Signature on Agreement Opening in Mobile App | `takeSignatureOnAgreementOpeningInMobileApp` | Not saved |  |
| Take Signature On Agreement Opened Web Created | `takeSignatureOnAgreementOpenedWebCreated` | Not saved |  |
| Enable Future Agreement CheckOuts | `enableFutureAgreementCheckOut` | Saved, no reader |  |
| Enable additional notes field | `enableAdditionalNotesField` | Saved, no reader |  |
| Do Not Rent Multiple Vehicles On Same Driver Check | `doNotRentMultipleVehiclesOnSameDriverCheck` | Not saved |  |
| Weekly Agreement Charged Minimum One Week | `weeklyAgreementChargedMinimumOneWeek` | Not saved |  |
| Do not allow agreement creation / extension if Documents are Expired | `doNotAllowAgreementCreationIfDocumentsAreExpired` | Not saved |  |
| Do not Allow Rental Agreement Creation If No Documents Attached | `doNotAllowRentalAgreementCreationIfNoDocumentsAttached` | Not saved |  |
| Calculate And Show Agreement Charges Till Now | `calculateAndShowAgreementChargesTillNow` | Not saved |  |
| Enable Terms & Conditions on Agreement Check-out | `enableTermsAndConditionsOnAgreementCheckOut` | Not saved |  |
| KMs confirmation popup on check-in | `kmsConfirmationPopupOnCheckIn` | Not saved |  |
| Don't Allow Check-In with 0 KMs | `dontAllowCheckInWithZeroKms` | Not saved |  |
| Don't Allow Agreement Extension If Vehicle is on Another Booking | — | Missing |  |
| Disable KM In/Out And Drivers In Agreement | `disableKmInOutAndDriversInAgreement` | Not saved |  |
| Include company drivers and staff in additional driver search | — | Missing |  |
| UpGrade/ DownGrade Agreements | — | Missing |  |
| Do Not Carry Forward Signature on Agreement Upgrade/Downgrade (Agreement & Movement Log) | — | Missing |  |
| Agreement Auto End Date | `agreementAutoEndDate` | Not saved |  |
| Quotation Is Mandatory For All Individual Customers For Weekly And Monthly | `quotationIsMandatoryForAllIndividualCustomersForWeeklyAndMonthly` | Not saved |  |
| Allow Complimentary Agreement | `allowComplimentaryAgreement` | Not saved |  |
| Show Black Listed Customer In Agreement | `showBlackListedCustomerInAgreement` | Saved, no reader |  |
| Agreement and Customer Balance in Rental Agreement | `agreementAndCustomerBalanceInRentalAgreement` | Not saved |  |
| Carry forward KMs on RA Extension | — | Missing |  |
| Extend Limit 30 Days | — | Missing |  |
| Document Must Be Required On Agreement Close | — | Missing |  |
| Auto Set Vehicle Status Not Ready On Rental Agreement Closing | — | Missing |  |
| Restrict Vehicle Selection in Agreements by Fleet Type | — | Missing |  |
| Show Vehicle Replacement Fuel Charges In Agreement | — | Missing |  |
| Consider Extra Fuel In While Fuel Charges Calculation | `considerExtraFuelInWhileFuelChargesCalculation` | Not saved |  |
| Show Fuel Percentage Instead of Fraction | `showFuelPercentageInsteadOfFraction` | Not saved |  |
| Is Left Hand Driving | `isLeftHandDriving` | Saved, no reader |  |
| Show Damages Pictures On CheckCard | `showDamagesPicturesOnCheckCard` | Saved, no reader |  |
| Do Not Include Replacement Vehicles | `doNotIncludeReplacementVehicles` | Not saved |  |
| Display Extended Agreement Details in Log and Export (Rental/Lease) | `displayExtendedAgreementDetailsInLogAndExportRentalLease` | Not saved |  |
| Show Limited Fields For Agreement View In Agreement Dashboard | `showLimitedFieldsForAgreementViewInAgreementDashboard` | Not saved |  |

## Booking and rental quotation

Consumers: Booking, Rental Quotation, Tariff Card.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Rental Quotations Validity Days | `rentalQuotationsValidityDays` | Not saved |  |
| Vehicle Type Optional In Booking | `vehicleTypeOptionalInBooking` | Not saved |  |
| Set Vehicle Optional in Booking Confirmation | `setVehicleOptionalInBookingConfirmation` | Not saved |  |
| Allow Deposit In Booking Without Receiving Amount | `allowDepositInBookingWithoutReceivingAmount` | Not saved |  |
| Enable Manual Booking No Field | `enableManualBookingNoField` | Not saved |  |
| Show flight and customer contact details in booking view | — | Missing |  |
| Manually Confirm Booking | `manuallyConfirmBooking` | Not saved |  |
| Create new Booking always as Confirmed | `createNewBookingAlwaysAsConfirmed` | Read | BookingService.cs |
| On Booking Confirmation Vehicle Substatus To Be Changed To Pending Customer Delivery | `onBookingConfirmationVehicleSubstatusToBeChangedToPendingCustomerDelivery` | Not saved |  |
| Allow tariff rate editing on booking creation (if permitted) | — | Missing |  |
| Allow Agreement Creation from Booking When Vehicle Is in Another Branch | — | Missing |  |
| Tariff card explicit selection in booking/agreement | `tariffCardExplicitSelectionInBookingAgreement` | Saved, no reader |  |
| Make Tariff Card Mandatory In Agreement And Booking | — | Missing |  |

## Lease agreement and lease invoicing

Consumers: Lease Agreement, lease invoicing.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Create Lease Agreement By Wizard | `createLeaseAgreementByWizard` | Not saved |  |
| Do not change auto Lease Agreement end date while changing month | — | Missing |  |
| Lease Invoicing: Individual Customers Invoicing Rule | `leaseInvoicesIndividualsRule` | Not saved |  |
| Lease Invoicing: Individual Customers Type | `leaseInvoicesIndividualsType` | Not saved |  |
| Lease Invoicing: Corporate Customers Invoicing Rule | `leaseInvoicesCompaniesRule` | Not saved |  |
| Lease Invoicing: Corporate Customers Type | `leaseInvoicesCompaniesType` | Not saved |  |
| Lease Invoicing: Excess KMs Invoicing Rule | — | Missing |  |

## Rental invoicing engine

Consumers: Invoice generation, merging, credit/debit notes.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Generate Daily Invoice For Daily Agreement | `generateDailyInvoiceForDailyAgreement` | Saved, no reader |  |
| Allow invoice merging on To Date without considering From Date | `allowInvoiceMergingOnToDate` | Saved, no reader |  |
| Allow invoice merging without considering To Date (early case) | — | Missing |  |
| Allow Invoice Merging On Same Month | — | Missing |  |
| Monthly Invoicing: Individual Customers Invoicing Rule | `monthlyInvoicesIndividualsRule` | Not saved |  |
| Monthly Invoicing: Individual Customers Type | `monthlyInvoicesIndividualsType` | Not saved |  |
| Monthly Invoicing: Corporate Customers Invoicing Rule | `monthlyInvoicesCompaniesRule` | Not saved |  |
| Monthly Invoicing: Corporate Customers Type | `monthlyInvoicesCompaniesType` | Not saved |  |
| Monthly Invoicing: Excess KMs Invoicing Rule | — | Missing |  |
| Generate Weekly Invoices For Weekly Agreements (For Individuals) | `generateWeeklyInvoicesForWeeklyAgreementsIndividuals` | Saved, no reader |  |
| Generate Weekly Invoices For Weekly Agreements (For Companies) | `generateWeeklyInvoicesForWeeklyAgreementsCompanies` | Saved, no reader |  |
| Use Rental invoicing rule for weekly invoices instead of default (For Individuals) | `useRentalInvoicingRuleForWeeklyInvoicesIndividuals` | Not saved |  |
| Use Rental invoicing rule for weekly invoices instead of default (For Companies) | `useRentalInvoicingRuleForWeeklyInvoicesCompanies` | Not saved |  |
| Default Invoicing Rule for Weekly Invoices (For Individuals) | `defaultInvoicingRuleForWeeklyInvoicesIndividuals` | Saved, no reader |  |
| Default Invoicing Rule for Weekly Invoices (For Companies) | `defaultInvoicingRuleForWeeklyInvoicesCompanies` | Saved, no reader |  |
| Enable customer wise setting for monthly invoicing | `enableCustomerWiseSettingForMonthlyInvoicing` | Saved, no reader |  |
| Invoicing Cut-off Date (Start invoicing from this date) | `invoicingCutoffDate` | Saved, no reader |  |
| Do not Generate Invoice On Agreement Closing | `doNotGenerateInvoiceOnAgreementClosing` | Not saved |  |
| Add Row In Merge Invoices | — | Missing |  |
| Generate Daily Invoice For Any Period | `generateDailyInvoiceForAnyPeriod` | Not saved |  |
| Merge Invoices For All Branches | — | Missing |  |
| Enable Future Invoicing | `enableFutureInvoicing` | Not saved |  |
| Branch Wise Invoicing | `branchWiseInvoicing` | Not saved |  |
| Invoice Fuel Charges on Replacement | `invoiceFuelChargesOnReplacement` | Not saved |  |
| Show PO No in Invoicing Engine | — | Missing |  |
| Show Agreement Notes In Invoice Description | — | Missing |  |
| Invoice Date As Generation Date | `invoiceDateAsGenerationDate` | Saved, no reader |  |
| Invoice Date As Generation Date For All Invoices | `invoiceDateAsGenerationDateForAllInvoices` | Saved, no reader |  |
| Create Credit Notes For Rental Only | — | Missing |  |
| Agreement No In Credit And Debit Note | — | Missing |  |

## Advance tax receipts and invoices

Consumers: Advance Tax Receipt/Invoice, Booking/Agreement advances.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Make Receipt/Deposit Optional In Advance Tax Invoice | `makeReceiptDepositOptionalInAdvanceTaxInvoice` | Not saved |  |
| Auto Calculate Tax in Advance Tax Invoice | — | Missing |  |
| Show description for ATI allocation in Invoice | `showDescriptionForAtiAllocationInInvoice` | Not saved |  |
| Delete ATI Reversal | — | Missing |  |
| Generate Advance Tax Invoice From Advance Tax Receipt | `generateAdvanceTaxInvoiceFromAdvanceTaxReceipt` | Not saved |  |
| Add Advance as ATR and Generate ATI (Booking/Agreement) | `generateAdvanceAsAtrAndGenerateAtiBookingAgreement` | Not saved |  |
| Agreement Start Date As Advance Receipt And Deposit Date | `agreementStartDateAsAdvanceReceiptAndDepositDate` | Not saved |  |

## Miscellaneous invoice

Consumers: Misc Invoice.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Select Charges Type In Misc Invoice | `selectChargesTypeInMiscInvoice` | Not saved |  |
| Allow Zero Charges In Misc | `allowZeroChargesInMisc` | Not saved |  |
| Allow Quantity And Rate Column In Misc Invoice | `allowQuantityAndRateColumnInMiscInvoice` | Saved, no reader |  |

## Receipts, allocation and card payments

Consumers: Receipt, Refund, Credit Note allocation.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Receipt On-Screen Allocation with Receivables | `receiptOnScreenAllocationWithReceivables` | Not saved |  |
| Receipt On-Screen Allocation with Types of Charges | `receiptOnScreenAllocationWithTypesOfCharges` | Saved, no reader |  |
| Agreement Receipt Allocate Only With Agreement Invoices | `agreementReceiptAllocateOnlyWithAgreementInvoices` | Not saved |  |
| Do Not Allow Receipt Creation Without Agreement | `doNotAllowReceiptCreationWithoutAgreement` | Saved, no reader |  |
| Charges Type Wise Allocation Based On Due Amounts | — | Missing |  |
| Allow Receipt On Screen Allocation Partially | `allowReceiptOnScreenAllocationPartially` | Saved, no reader |  |
| Allow Auto Allocation On Receipts | — | Missing |  |
| Allow Over Allocation for Credit Notes/Receipts | `allowOverAllocationForCreditNotesReceipts` | Not saved |  |
| Auto Adjust Rounding Differences in Receipts | — | Missing |  |
| Show Agreement In Receipt | `showAgreementInReceipt` | Saved, no reader |  |
| Show Bank Detail For Debit Card In Receipt | — | Missing |  |
| Allow Gate Pass Print Without Receipt | `allowGatePassPrintWithoutReceipt` | Not saved |  |
| Allow Payments Below 1 | — | Missing |  |
| Allow Partial Refund | `allowPartialRefund` | Not saved |  |
| Use Customer Branch For Vouchers | `useCustomerBranchForVouchers` | Saved, no reader |  |
| Fixed Credit Card Commission In Receipt | — | Missing |  |
| Make Credit Card Info Required In Receipt | `makeCreditCardInfoRequiredInReceipt` | Saved, no reader |  |
| Add VAT amount for Credit Card Commission in Receipt | — | Missing |  |
| Credit Card Last 4 Digits | `creditCardLast4Digits` | Not saved |  |
| Auto Credit Card Commission | — | Missing |  |
| Staff Fine Receipt | — | Missing |  |
| DDA Receipts Payment Methods | `ddaReceiptsPaymentMethods` | Saved, no reader |  |

## Cash deposits and card bank transfers

Consumers: Cash Deposit, Card Transactions Bank Transfer.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show All Type Of Payments In Cash Deposits | `showAllTypeOfPaymentsInCashDeposits` | Not saved |  |
| Allow Auto Allocation On Cash Deposits | — | Missing |  |
| Add Payment In Credit Card Bank Transfer | `addPaymentInCreditCardBankTransfer` | Not saved |  |
| Create Card Transactions Bank Transfer based on Date range | — | Missing |  |

## Supplier bills and payments

Consumers: Bill, Fine Bill, Payment.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Supplier Payment On Screen Allocation Partially | `allowSupplierPaymentOnScreenAllocationPartially` | Saved, no reader |  |
| Auto Approve All Bills Except Fine Bills | `autoApproveAllBillsExceptFineBills` | Not saved |  |
| Import And Attach PO In Bill | `importAndAttachPoInBill` | Not saved |  |
| General bill Quantity/Price based on PO | `generalBillQuantityPriceBasedOnPo` | Not saved |  |
| Allow General Bill On Customer | `allowGeneralBillOnCustomer` | Not saved |  |

## Purchasing and inventory

Consumers: Purchase Order, GRN, Items, Job Card issue.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Create Multiple Bills On Purchase Order | `createMultipleBillsOnPurchaseOrder` | Not saved |  |
| Auto-fetch Unit Price in PO from Last Supplier Purchase Based on GRN | `autoFetchUnitPriceInPoFromLastSupplierPurchaseBasedOnGrn` | Not saved |  |
| Purchase And Sales History In Purchase Order | `purchaseAndSalesHistoryInPurchaseOrder` | Not saved |  |
| Auto Issue of Items in JC from GRN | `autoIssueOfItemsInJcFromGrn` | Not saved |  |
| Grn As Financial Voucher | `grnAsFinancialVoucher` | Not saved |  |
| Do Not Allow Discount In PO | `doNotAllowDiscountInPo` | Saved, no reader |  |
| Is po no mandatory for company in | `isPoNoMandatoryForComapnyIn` | Not saved |  |
| Allow Item Details On Barcode | — | Missing |  |

## Vouchers, journals and period closing

Consumers: Voucher numbering/printing, JV import, month close.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Printing Of Voided Vouchers | `allowPrintingOfVoidedVouchers` | Saved, no reader |  |
| Enable Voucher Printing After Approval | `enableVoucherPrintingAfterApproval` | Not saved |  |
| Require Fiscal Year for Financial Entries | — | Missing |  |
| Ignore Debit/Credit Equivalence While Closing Month | — | Missing |  |
| Dont Check Depreciation And Amortization In Fiscal Month Closing | `dontCheckDepreciationAndAmortizationInFiscalMonthClosing` | Saved, no reader |  |
| Auto-assign Branch from Vehicle in Voucher Lines | — | Missing |  |
| Attach Asset Branch With Voucherlines | — | Missing |  |
| Allow All Contact Groups In JV Import VoucherLines | — | Missing |  |
| Customize Revenue Linking For Contact Groups | `customizeRevenueLinkingForContactGroups` | Not saved |  |
| Show Logo In App Report Print | `showLogoInAppReportPrint` | Not saved |  |
| Commercial Registration Number In Invoice/Receipt Print | — | Missing |  |

## Statements of account and receivables

Consumers: Customer/Supplier SOA, Receivable Age Analysis, Credit Note.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show All Due Vouchers Statement Of Accounts | `showAllDueVouchersStatementOfAccounts` | Not saved |  |
| Show Allocations In Statement Of Account | `showAllocationsInStatementOfAccount` | Not saved |  |
| Show Allocations In Credit Note | `showAllocationsInCreditNote` | Not saved |  |
| Get SOA Of Current Branch Customers Only | `getSoaOfCurrentBranchCustomersOnly` | Not saved |  |
| Show Booking Reference No In Statement of Account and Receipt Allocation | `showBookingReferenceNoInStatementOfAccountAndReceiptAllocation` | Not saved |  |
| Show Voucher Detailed Description In SOA | `showVoucherDetailedDescriptionInSoa` | Not saved |  |
| Show Voucher Description In Supplier OutStanding SOA | `showVoucherDescriptionInSupplierOutstandingSoa` | Not saved |  |
| Show Plate No For Workshop Invoice In SOA | `showPlateNoForWorkshopInvoiceInSoa` | Not saved |  |
| Show Description For Limousine Invoice In SOA | `showDescriptionForLimousineInvoiceInSoa` | Not saved |  |
| Show First Vehicle In Bill SOA | `showFirstVehicleInBillSoa` | Not saved |  |
| Show UnAllocated Amount In Receivable Age Analysis | `showUnallocatedAmountInReceivableAgeAnalysis` | Not saved |  |
| Show Fine Invoice Detail In Customer SOA | `showFineInvoiceDetailInCustomerSoa` | Saved, no reader |  |
| Show Agreement No In SOA from Vouchers | — | Missing |  |
| Show Only Due Vouchers based on Credit Period | `showOnlyDueVouchersBasedOnCreditPeriod` | Not saved |  |
| Do Not Show Agreement No In SOA Email | `doNotShowAgreementNoInSOAEmail` | Saved, no reader |  |

## Operational and financial reports

Consumers: Reports module.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Estimated Revenue Reports (Generate based on actual closing charges) | `estimatedRevenueReportsGenerateBasedOnActualClosingCharges` | Not saved |  |
| Include Fuel Charges In Revenue Analysis Report | `includeFuelChargesInRevenueAnalysisReport` | Not saved |  |
| Exclude Asset Disposal From Reports | — | Missing |  |
| Show Branch Column In Tax Return Report | — | Missing |  |
| Show Bill No From Payment Voucherline In Tax Return Report | — | Missing |  |
| Show Fine Log Detail In Export To Excel | — | Missing |  |
| Show Tax Column In Toll Print | — | Missing |  |
| Vehicle Profit/Loss Report Settings: exclude following accounts | `vehicleProfitLossExcludedAccounts` | Read | VehicleReportsService.ProfitLoss.cs |
| Due For Sale/De-fleeting: KMs | `dueForSaleKMsThreshold` | Read | DueForSaleVehicleReportService.cs |
| Due For Sale/De-fleeting: Period (Years) | `dueForSalePeriodYears` | Read | DueForSaleVehicleReportService.cs |
| Due For Sale/De-fleeting: Include Buy Back | `includeBuyBack` | Read | DueForSaleVehicleReportService.cs |
| Time of Day to Generate Detailed Utilization Report | `detailedUtilizationReportTime` | Saved, no reader |  |
| Get Close Agreements For Driver Time Sheet | `getCloseAgreementsForDriverTimeSheet` | Read | DriverTimeSheetService.cs |

## Dashboard

Consumers: Dashboard widgets.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show Booked Vehicles In Dashboard | `showBookedVehiclesInDashboard` | Not saved |  |
| Apply Permission On Dashboard Widgets | — | Missing |  |
| Show Limo Vehicles In Dashboard | `showLimoVehiclesInDashboard` | Not saved |  |
| Show Replacement Today Vehicles In Dashboard | `showReplacementTodayVehiclesInDashboard` | Not saved |  |

## Customers, contacts, branches and staff

Consumers: Individual/Company Customer, Contacts, Branch, Broker.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Dont Allow To Save Customer With Expiry Doucment | `dontAllowToSaveCustomerWithExpiryDocument` | Not saved |  |
| Allow Only Numeric Number in Mobile Phone on Customer | `allowOnlyNumericNumberInMobilePhoneOnCustomer` | Not saved |  |
| Show Advance Phone Number Input In Contacts | `showAdvancePhoneNumberInputInContacts` | Not saved |  |
| Show Only Staff For User Contact | `showOnlyStaffForUserContact` | Not saved |  |
| Allow Duplicate Customer Name While Creating New Customer | `allowDuplicateCustomerNameWhileCreatingNewCustomer` | Saved, no reader |  |
| State Field Mandatory In Branch | — | Missing |  |
| Select Customer From List | `selectCustomerFromList` | Saved, no reader |  |
| Sales Person Designation | `salesPersonDesignation` | Not saved |  |

## Fleet and vehicle master

Consumers: Fleet Vehicle, alerts, Tamm download.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Separate Make And Model In Fleet | `separateMakeAndModelInFleet` | Not saved |  |
| Replacement Of Make And Model In Grid For Vehicles | `replacementOfMakeAndModelInGridForVehicles` | Not saved |  |
| Vehicle Search By Chassis No besides Plate No | `vehicleSearchByChassisNoBesidesPlateNo` | Not saved |  |
| Don't allow Chassis No duplication in vehicle (Active+Defleet) | — | Missing |  |
| Show Expiry Details For Warranty Of Vehicles | `showExpiryDetailsForWarrantyOfVehicles` | Not saved |  |
| Show Mortgage In Vehicle | — | Missing |  |
| Alerts For External Vehicle | `alertsForExternalVehicle` | Not saved |  |
| Alerts For Mortgage Vehicle | `alertsForMortgageVehicle` | Not saved |  |
| Mileage Update Alert After Months | `mileageUpdateAlertAfterMonths` | Read | FleetAlertsService.cs |
| Service Alerts Prior Kms | `serviceAlertsPriorKms` | Read | FleetAlertsService.cs |
| Service Alerts Prior Days | `serviceAlertsPriorDays` | Read | FleetAlertsService.cs |
| Warranty Type | — | Missing |  |
| Link CRS Vehicle With Workshop Vehicle On ChassisNo | `linkCrsVehicleWithWorkshopVehicleOnChassisNo` | Not saved |  |
| Merge English And Arabic Description And Location in Downloading Tamm | `mergeEnglishAndArabicDescriptionAndLocationInDownloadingTamm` | Not saved |  |
| Vehicle Registration Expiry and Service due Popup On Agreement/Movements Saving | `vehicleRegistrationExpiryAndServiceDuePopupOnAgreementMovementsSaving` | Not saved |  |

## Vehicle movements

Consumers: Workshop/NRM/NRT/Custody movements, Service Log.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Location Details In Movements | `enableLocationDetailsInMovements` | Not saved |  |
| PO Mandatory for Workshop Movement | `poMandatoryForWorkshopMovement` | Not saved |  |
| Notes Mandatory for Workshop Movement | `notesMandatoryForWorkshopMovement` | Not saved |  |
| Allow Workshop Movement for External Vehicle In CRS | `allowWorkshopMovementForExternalVehicleInCrs` | Not saved |  |
| Show Driver Minutes In Movements | — | Missing |  |
| Allow Workshop PO | — | Missing |  |
| Don't allow Workshop Movement, when already vehicle status is Workshop | `dontAllowWorkshopMovementWhenAlreadyVehicleStatusIsWorkshop` | Not saved |  |
| Select To Branch In NRT Movement | `selectToBranchInNrtMovement` | Not saved |  |
| Show Custom Field for Check-out and Check-in Movement | `showCustomFieldForCheckOutAndCheckInMovement` | Not saved |  |
| Show Custom Field 3 in Movement | `showCustomField3InMovement` | Not saved |  |
| Show Mileage In/Fuel In Without Vehicle Change | — | Missing |  |
| Allow Moments For Sale Vehicle | `allowMovementsForSaleVehicle` | Saved, no reader |  |
| Do not allow custody movements having due amount greater than | `custodyMovementDueAmountLimit` | Saved, no reader |  |
| Show All Workshop Movements In Service Log | `showAllWorkshopMovementsInServiceLog` | Read | ServiceLogService.cs |

## Workshop and job card

Consumers: Job Card, Job Estimation, Job print.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show Last Job Detail On Job Print | `showLastJobDetailOnJobPrint` | Not saved |  |
| Don't Allow Print For Un-Approved Job Estimation | `dontAllowPrintForUnApprovedJobEstimation` | Not saved |  |
| Do Not Generate Job Closing Invoice For Internal Customer | `doNotGenerateJobClosingInvoiceForInternalCustomer` | Not saved |  |

## Assets, depreciation, total loss and accidents

Consumers: Assets, Asset Disposal, Accidents.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable TotalLoss In Assets | `enableTotalLossInAssets` | Not saved |  |
| Add Damage Charges and invoiceable checkbox on Accident Module | `addDamageChargesAndInvoiceableCheckboxOnAccidentModule` | Not saved |  |
| Claim Charges In TotalLoss | `claimChargesInTotalLoss` | Not saved |  |
| Tax Inclusive Calculation On Asset Disposal | — | Missing |  |
| Pending Depreciation Editable On Asset Disposal | — | Missing |  |
| Allow Asset Sale Invoice Creation Date As Asset Disposal Date | `allowAssetSaleInvoiceCreationDateAsAssetDisposalDate` | Not saved |  |
| Depreciation Till Of Sale Date Instead Of Disposal Date | `depreciationTillOfSaleDateInsteadOfDisposalDate` | Not saved |  |
| Do Not Allow Asset Creation/Disposal If Vehicle Does Not Exist | `doNotAllowAssetCreationIfVehicleDoesNotExist` | Not saved |  |
| Prevent Asset Disposal for Hired Vehicles | — | Missing |  |
| Asset Disposal Expense/Revenue Posting Options | `assetDisposalPostingOption` | Saved, no reader |  |
| Estimate or Set Asset Sale Price | `estimateOrSetAssetSalePrice` | Saved, no reader |  |
| Declining Depr On Asset Life Book Value | `decliningDepreciationOnAssetLifeBookValue` | Saved, no reader |  |
| Profit Margin (%) on Asset Cost Price | `profitMarginPercentageOnAssetCostPrice` | Saved, no reader |  |

## Amortization

Consumers: Custom Amortization Plan/Voucher.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Calculate Amortization For Last Period Instead Of Passing Pending Amount | `calculateAmortizationForLastPeriodInsteadOfPassingPendingAmount` | Not saved |  |
| Do Not Club Previous Months If Already Amortized | — | Missing |  |
| Attach Vehicle with Account to Debit in Custom Amortization Plan | — | Missing |  |
| Attach Vehicle with Account to Credit in Custom Amortization Plan | — | Missing |  |
| Mark Custom Amortization Voucher as Non-Financial | — | Missing |  |
| Post Amortization By Plan Date In Custom Voucher | — | Missing |  |

## Cheques and PDC

Consumers: Cheque receivables/payables, PDC.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Do Not Show Unapproved PDC | `doNotShowUnapprovedPdc` | Not saved |  |
| Allow PDC Printing Before Clearance | `allowPdcPrintingBeforeClearance` | Saved, no reader |  |
| Allow Resubmit On Cheque Receivables | `allowResubmitOnChequeReceivables` | Not saved |  |
| Enable Current/Previous Dated Cheque Directly To Bank | `enableCurrentPreviousDatedChequeDirectlyToBank` | Not saved |  |
| Enable Current/Previous Dated Cheque Payable Directly To Bank | `enableCurrentPreviousDatedChequePayableDirectlyToBank` | Not saved |  |
| Allow to edit RV after cheque mature | — | Missing |  |
| Do Not Allow Duplicate Cheque Number In Receipts And Payments | `doNotAllowDuplicateChequeNumberInReceiptsAndPayments` | Saved, no reader |  |
| Allow Date Selection on PDC to CDC Conversion | — | Missing |  |

## Loan bills

Consumers: Asset Loan Bill, EMI payments.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Non-Bank Financing for Asset Loan Bills | — | Missing |  |
| Multi Select Loan EMI for Payments | — | Missing |  |
| Show Loan For General Bill | — | Missing |  |
| Allow Asset Loan Bill Edit | — | Missing |  |
| Edit EMI Interest | `editEmiInterest` | Not saved |  |
| Enter Interest Amount For Asset Loan Payment Plan | — | Missing |  |

## Fuel

Consumers: Fuel invoices and surcharge.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Fuel Surcharge Invoice Club With Fuel Invoice | `fuelSurchargeInvoiceClubWithFuelInvoice` | Saved, no reader |  |
| Fuel Average Using Petty Cash Payment | `fuelAverageUsingPettyCashPayment` | Saved, no reader |  |
| Percentage Fuel Surcharge Invoice | `percentageFuelSurchargeInvoice` | Saved, no reader |  |
| Current Fuel Price | `currentFuelPrice` | Saved, no reader |  |

## Tolls and fines

Consumers: Salik/Darb/Fines download and fine bills.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Disable Tolls And Fines Downloading | `disableTollsAndFinesDownloading` | Not saved |  |
| Set Fine Bill date as current date | `setBillDateAsCurrentDate` | Not saved |  |
| Manually Date Change In Fine Bill Generation | `manuallyDateChangeInFineBillGeneration` | Not saved |  |
| Delete Fine Bills | `deleteFineBills` | Not saved |  |

## Web booking and API keys

Consumers: Web booking plugin, Google APIs.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Api Key | `webBookingApiKey` | Saved, no reader |  |
| Rate Card For Web Booking Plugin | `rateCardForWebBookingPlugin` | Saved, no reader |  |
| Show Group With Available Vehicle | `showGroupWithAvailableVehicle` | Saved, no reader |  |
| Google Api Key | `googleApiKey` | Saved, no reader |  |

## Limousine

Consumers: Trips, limousine invoices.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Hide Specific Columns In Trip Report (Global Wings) | `hideSpecificColumnsInTripReportGlobalWings` | Not saved |  |

## Sigma-only controls

`allPricesWithoutTax` is Sigma's hint flag under Tax Inclusive (part of the Tax
Inclusive row). `showYearFilterInDateRange` (General) has no Speed counterpart.
