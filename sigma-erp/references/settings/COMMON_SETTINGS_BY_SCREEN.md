# Common settings by screen

Owner inventory: Speed **Settings > Common** (owner screenshots, 2026-11-21), compared
with Sigma's Common page (`Administration/Settings/components/common`) and its saved
model `SettingsCommonModel` on 2026-11-21. Since the same day every Speed option is on the
page and saved; the work left is each option's reader.
The Common page's sections and groups follow this guide's families
(`common-settings-layout.ts`), and its search finds an option by name. Settings are grouped by the screen that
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
| Missing | Not on Sigma's Common page | 0 |
| Not saved | On the page, but `SettingsCommonModel` has no matching field, so Save drops it | 0 |
| Saved, no reader | Saved; no backend service or frontend screen outside Settings reads it | 288 |
| Read | Saved and read outside Settings (reader files listed; the rule itself still needs review) | 21 |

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
| Auto Fixed Decimal Rounding | `autoFixedDecimalRounding` | Saved, no reader |  |
| Warning On Changing Branch | `warningOnChangingBranch` | Saved, no reader |  |
| Do not Add Dash In Voucher No | `doNotAddDashInVoucherNo` | Saved, no reader |  |
| Enable Cost Center Group 2 | `enableCostCenterGroup2` | Saved, no reader |  |

## Tax

Consumers: Tax preview and posting owners; invoices, bills, JV import.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Tax Percentage | `taxPercentage` | Read | SalesAgreementService.cs, SalesQuotationService.cs, TaxPolicyService.cs … |
| Tax Inclusive | `taxInclusion` | Read | TaxPolicyService.cs |
| Post Tax Inclusive | `postTaxInclusive` | Read | TaxPolicyService.cs |
| Is Tax Optional | `isTaxOptional` | Read | ItemRequisitionService.cs, PurchaseRequestService.cs, RentalInvoiceSourceService.cs … |
| Apply tax on Toll/Fine/Parking surcharge for tax exempted customers | `applyTaxOnTollFineParkingSurchargeForTaxExemptedCustomers` | Saved, no reader |  |
| Tax Calculation On Bill Import | `taxCalculationOnBillImport` | Saved, no reader | |
| Tax Percentage In Bill And Jv Import | `taxPercentageInBillAndJvImport` | Saved, no reader |  |
| Import Voucher Lines With Tax | `importVoucherLinesWithTax` | Saved, no reader |  |

## Rental terms and pricing rules

Consumers: Rental Agreement, Booking, Tariff, invoicing engine.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Weekly/Monthly Rental | `enableWeeklyMonthlyRental` | Saved, no reader |  |
| Enable Hourly Rental | `enableHourlyRental` | Saved, no reader |  |
| Rental Grace Period for Individual (minutes) | `rentalGracePeriodIndividualMinutes` | Saved, no reader |  |
| Rental grace period in minutes for company | `rentalGracePeriodCompanyMinutes` | Saved, no reader |  |
| Individual Grace Period (hours) | `individualGracePeriodHours` | Saved, no reader | |
| Company Grace Period (hours) | `companyGracePeriodHours` | Saved, no reader | |
| Use daily rate if days From | `dailyRateFromDays` | Saved, no reader |  |
| Use daily rate if days To | `dailyRateToDays` | Saved, no reader |  |
| Use weekly rate if days From | `weeklyRateFromDays` | Saved, no reader |  |
| Use weekly rate if days To | `weeklyRateToDays` | Saved, no reader |  |
| Young driver: If Experience Less Than Years | `youngDriverExperienceYears` | Saved, no reader |  |
| Young driver: If Age Less Than Years | `ageLessThanYears` | Saved, no reader |  |
| Half Day Slab1 From | `halfDaySlab1Fom` | Saved, no reader |  |
| Half Day Slab1 To | `halfDaySlab1To` | Saved, no reader |  |
| Half Day Slab2 From | `halfDaySlab2Fom` | Saved, no reader |  |
| Half Day Slab2 To | `halfDaySlab2To` | Saved, no reader |  |
| WeekEnd Day1 | `weekEndDay1` | Saved, no reader |  |
| WeekEnd Day2 | `weekEndDay2` | Saved, no reader |  |
| Mix Weekend With Normal Rental | `mixWeekEnds` | Saved, no reader |  |
| Weekend KMs Limit | `weekEndKMsLimit` | Saved, no reader |  |
| Automatically Split Following Charges For Broker | `autoSplitChargesForBroker` | Saved, no reader |  |
| Reflect All Charge Types from Settings in Rental Tariff | `reflectAllChargeTypesFromSettingsInRentalTariff` | Saved, no reader | |

## Rental agreement: open, extend, close

Consumers: Rental Agreement editor and check-in/check-out.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Manual Agreement No Field | `enableManualAgreementNoField` | Saved, no reader |  |
| Sales Person Is Mandatory In Customer While Opening Rental Agreement | `salesPersonMandatoryInCustomerWhileOpeningRentalAgreement` | Saved, no reader |  |
| SalesPerson Selection Instead of Searching | `salesPersonSelectionInsteadOfSearching` | Saved, no reader |  |
| Enable Pick And Drop Location In Agreement | `enablePickAndDropLocationInAgreement` | Saved, no reader |  |
| Take Signature on Agreement Opening in Mobile App | `takeSignatureOnAgreementOpeningInMobileApp` | Saved, no reader |  |
| Take Signature On Agreement Opened Web Created | `takeSignatureOnAgreementOpenedWebCreated` | Saved, no reader |  |
| Enable Future Agreement CheckOuts | `enableFutureAgreementCheckOut` | Saved, no reader |  |
| Enable additional notes field | `enableAdditionalNotesField` | Saved, no reader |  |
| Do Not Rent Multiple Vehicles On Same Driver Check | `doNotRentMultipleVehiclesOnSameDriverCheck` | Saved, no reader |  |
| Weekly Agreement Charged Minimum One Week | `weeklyAgreementChargedMinimumOneWeek` | Saved, no reader |  |
| Do not allow agreement creation / extension if Documents are Expired | `doNotAllowAgreementCreationIfDocumentsAreExpired` | Saved, no reader |  |
| Do not Allow Rental Agreement Creation If No Documents Attached | `doNotAllowRentalAgreementCreationIfNoDocumentsAttached` | Saved, no reader |  |
| Calculate And Show Agreement Charges Till Now | `calculateAndShowAgreementChargesTillNow` | Saved, no reader |  |
| Enable Terms & Conditions on Agreement Check-out | `enableTermsAndConditionsOnAgreementCheckOut` | Saved, no reader |  |
| KMs confirmation popup on check-in | `kmsConfirmationPopupOnCheckIn` | Saved, no reader |  |
| Don't Allow Check-In with 0 KMs | `dontAllowCheckInWithZeroKms` | Saved, no reader |  |
| Don't Allow Agreement Extension If Vehicle is on Another Booking | `dontAllowAgreementExtensionIfVehicleOnAnotherBooking` | Saved, no reader | |
| Disable KM In/Out And Drivers In Agreement | `disableKmInOutAndDriversInAgreement` | Saved, no reader |  |
| Include company drivers and staff in additional driver search | `includeCompanyDriversAndStaffInAdditionalDriverSearch` | Saved, no reader | |
| UpGrade/ DownGrade Agreements | `upgradeDowngradeAgreements` | Saved, no reader | |
| Do Not Carry Forward Signature on Agreement Upgrade/Downgrade (Agreement & Movement Log) | `doNotCarryForwardSignatureOnAgreementUpgradeDowngrade` | Saved, no reader | |
| Agreement Auto End Date | `agreementAutoEndDate` | Saved, no reader |  |
| Quotation Is Mandatory For All Individual Customers For Weekly And Monthly | `quotationIsMandatoryForAllIndividualCustomersForWeeklyAndMonthly` | Saved, no reader |  |
| Allow Complimentary Agreement | `allowComplimentaryAgreement` | Saved, no reader |  |
| Show Black Listed Customer In Agreement | `showBlackListedCustomerInAgreement` | Saved, no reader |  |
| Agreement and Customer Balance in Rental Agreement | `agreementAndCustomerBalanceInRentalAgreement` | Saved, no reader |  |
| Carry forward KMs on RA Extension | `carryForwardKmsOnRentalAgreementExtension` | Saved, no reader | |
| Extend Limit 30 Days | `extendLimit30Days` | Saved, no reader | |
| Document Must Be Required On Agreement Close | `documentRequiredOnAgreementClose` | Saved, no reader | |
| Auto Set Vehicle Status Not Ready On Rental Agreement Closing | `autoSetVehicleStatusNotReadyOnRentalAgreementClosing` | Saved, no reader | |
| Restrict Vehicle Selection in Agreements by Fleet Type | `restrictVehicleSelectionInAgreementsByFleetType` | Saved, no reader | |
| Show Vehicle Replacement Fuel Charges In Agreement | `showVehicleReplacementFuelChargesInAgreement` | Saved, no reader | |
| Consider Extra Fuel In While Fuel Charges Calculation | `considerExtraFuelInWhileFuelChargesCalculation` | Saved, no reader |  |
| Show Fuel Percentage Instead of Fraction | `showFuelPercentageInsteadOfFraction` | Saved, no reader |  |
| Is Left Hand Driving | `isLeftHandDriving` | Saved, no reader |  |
| Show Damages Pictures On CheckCard | `showDamagesPicturesOnCheckCard` | Saved, no reader |  |
| Do Not Include Replacement Vehicles | `doNotIncludeReplacementVehicles` | Saved, no reader |  |
| Display Extended Agreement Details in Log and Export (Rental/Lease) | `displayExtendedAgreementDetailsInLogAndExportRentalLease` | Saved, no reader |  |
| Show Limited Fields For Agreement View In Agreement Dashboard | `showLimitedFieldsForAgreementViewInAgreementDashboard` | Saved, no reader |  |

## Booking and rental quotation

Consumers: Booking, Rental Quotation, Tariff Card.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Rental Quotations Validity Days | `rentalQuotationsValidityDays` | Saved, no reader |  |
| Vehicle Type Optional In Booking | `vehicleTypeOptionalInBooking` | Saved, no reader |  |
| Set Vehicle Optional in Booking Confirmation | `setVehicleOptionalInBookingConfirmation` | Saved, no reader |  |
| Allow Deposit In Booking Without Receiving Amount | `allowDepositInBookingWithoutReceivingAmount` | Saved, no reader |  |
| Enable Manual Booking No Field | `enableManualBookingNoField` | Saved, no reader |  |
| Show flight and customer contact details in booking view | `showFlightAndCustomerContactDetailsInBookingView` | Saved, no reader | |
| Manually Confirm Booking | `manuallyConfirmBooking` | Saved, no reader |  |
| Create new Booking always as Confirmed | `createNewBookingAlwaysAsConfirmed` | Read | BookingService.cs |
| On Booking Confirmation Vehicle Substatus To Be Changed To Pending Customer Delivery | `onBookingConfirmationVehicleSubstatusToBeChangedToPendingCustomerDelivery` | Saved, no reader |  |
| Allow tariff rate editing on booking creation (if permitted) | `allowTariffRateEditingOnBookingCreation` | Saved, no reader | |
| Allow Agreement Creation from Booking When Vehicle Is in Another Branch | `allowAgreementCreationFromBookingWhenVehicleInAnotherBranch` | Saved, no reader | |
| Tariff card explicit selection in booking/agreement | `tariffCardExplicitSelectionInBookingAgreement` | Saved, no reader |  |
| Make Tariff Card Mandatory In Agreement And Booking | `makeTariffCardMandatoryInAgreementAndBooking` | Saved, no reader | |

## Lease agreement and lease invoicing

Consumers: Lease Agreement, lease invoicing.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Create Lease Agreement By Wizard | `createLeaseAgreementByWizard` | Saved, no reader |  |
| Do not change auto Lease Agreement end date while changing month | `doNotChangeAutoLeaseAgreementEndDateWhileChangingMonth` | Saved, no reader | |
| Lease Invoicing: Individual Customers Invoicing Rule | `leaseInvoicesIndividualsRule` | Saved, no reader |  |
| Lease Invoicing: Individual Customers Type | `leaseInvoicesIndividualsType` | Saved, no reader |  |
| Lease Invoicing: Corporate Customers Invoicing Rule | `leaseInvoicesCompaniesRule` | Saved, no reader |  |
| Lease Invoicing: Corporate Customers Type | `leaseInvoicesCompaniesType` | Saved, no reader |  |
| Lease Invoicing: Excess KMs Invoicing Rule | `leaseExcessKmsInvoicingRule` | Saved, no reader | |

## Rental invoicing engine

Consumers: Invoice generation, merging, credit/debit notes.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Generate Daily Invoice For Daily Agreement | `generateDailyInvoiceForDailyAgreement` | Saved, no reader |  |
| Allow invoice merging on To Date without considering From Date | `allowInvoiceMergingOnToDate` | Saved, no reader |  |
| Allow invoice merging without considering To Date (early case) | `allowInvoiceMergingWithoutToDate` | Saved, no reader | |
| Allow Invoice Merging On Same Month | `allowInvoiceMergingOnSameMonth` | Saved, no reader | |
| Monthly Invoicing: Individual Customers Invoicing Rule | `monthlyInvoicesIndividualsRule` | Saved, no reader |  |
| Monthly Invoicing: Individual Customers Type | `monthlyInvoicesIndividualsType` | Saved, no reader |  |
| Monthly Invoicing: Corporate Customers Invoicing Rule | `monthlyInvoicesCompaniesRule` | Saved, no reader |  |
| Monthly Invoicing: Corporate Customers Type | `monthlyInvoicesCompaniesType` | Saved, no reader |  |
| Monthly Invoicing: Excess KMs Invoicing Rule | `monthlyExcessKmsInvoicingRule` | Saved, no reader | |
| Generate Weekly Invoices For Weekly Agreements (For Individuals) | `generateWeeklyInvoicesForWeeklyAgreementsIndividuals` | Saved, no reader |  |
| Generate Weekly Invoices For Weekly Agreements (For Companies) | `generateWeeklyInvoicesForWeeklyAgreementsCompanies` | Saved, no reader |  |
| Use Rental invoicing rule for weekly invoices instead of default (For Individuals) | `useRentalInvoicingRuleForWeeklyInvoicesIndividuals` | Saved, no reader |  |
| Use Rental invoicing rule for weekly invoices instead of default (For Companies) | `useRentalInvoicingRuleForWeeklyInvoicesCompanies` | Saved, no reader |  |
| Default Invoicing Rule for Weekly Invoices (For Individuals) | `defaultInvoicingRuleForWeeklyInvoicesIndividuals` | Saved, no reader |  |
| Default Invoicing Rule for Weekly Invoices (For Companies) | `defaultInvoicingRuleForWeeklyInvoicesCompanies` | Saved, no reader |  |
| Enable customer wise setting for monthly invoicing | `enableCustomerWiseSettingForMonthlyInvoicing` | Saved, no reader |  |
| Invoicing Cut-off Date (Start invoicing from this date) | `invoicingCutoffDate` | Saved, no reader |  |
| Do not Generate Invoice On Agreement Closing | `doNotGenerateInvoiceOnAgreementClosing` | Saved, no reader |  |
| Add Row In Merge Invoices | `addRowInMergeInvoices` | Saved, no reader | |
| Generate Daily Invoice For Any Period | `generateDailyInvoiceForAnyPeriod` | Saved, no reader |  |
| Merge Invoices For All Branches | `mergeInvoicesForAllBranches` | Saved, no reader | |
| Enable Future Invoicing | `enableFutureInvoicing` | Saved, no reader |  |
| Branch Wise Invoicing | `branchWiseInvoicing` | Saved, no reader |  |
| Invoice Fuel Charges on Replacement | `invoiceFuelChargesOnReplacement` | Saved, no reader |  |
| Show PO No in Invoicing Engine | `showPoNoInInvoicingEngine` | Saved, no reader | |
| Show Agreement Notes In Invoice Description | `showAgreementNotesInInvoiceDescription` | Saved, no reader | |
| Invoice Date As Generation Date | `invoiceDateAsGenerationDate` | Saved, no reader |  |
| Invoice Date As Generation Date For All Invoices | `invoiceDateAsGenerationDateForAllInvoices` | Saved, no reader |  |
| Create Credit Notes For Rental Only | `createCreditNotesForRentalOnly` | Saved, no reader | |
| Agreement No In Credit And Debit Note | `agreementNoInCreditAndDebitNote` | Saved, no reader | |

## Advance tax receipts and invoices

Consumers: Advance Tax Receipt/Invoice, Booking/Agreement advances.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Make Receipt/Deposit Optional In Advance Tax Invoice | `makeReceiptDepositOptionalInAdvanceTaxInvoice` | Saved, no reader |  |
| Auto Calculate Tax in Advance Tax Invoice | `autoCalculateTaxInAdvanceTaxInvoice` | Saved, no reader | |
| Show description for ATI allocation in Invoice | `showDescriptionForAtiAllocationInInvoice` | Saved, no reader |  |
| Delete ATI Reversal | `deleteAtiReversal` | Saved, no reader | |
| Generate Advance Tax Invoice From Advance Tax Receipt | `generateAdvanceTaxInvoiceFromAdvanceTaxReceipt` | Saved, no reader |  |
| Add Advance as ATR and Generate ATI (Booking/Agreement) | `generateAdvanceAsAtrAndGenerateAtiBookingAgreement` | Saved, no reader |  |
| Agreement Start Date As Advance Receipt And Deposit Date | `agreementStartDateAsAdvanceReceiptAndDepositDate` | Saved, no reader |  |

## Miscellaneous invoice

Consumers: Misc Invoice.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Select Charges Type In Misc Invoice | `selectChargesTypeInMiscInvoice` | Saved, no reader |  |
| Allow Zero Charges In Misc | `allowZeroChargesInMisc` | Saved, no reader |  |
| Allow Quantity And Rate Column In Misc Invoice | `allowQuantityAndRateColumnInMiscInvoice` | Saved, no reader |  |

## Receipts, allocation and card payments

Consumers: Receipt, Refund, Credit Note allocation.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Receipt On-Screen Allocation with Receivables | `receiptOnScreenAllocationWithReceivables` | Saved, no reader |  |
| Receipt On-Screen Allocation with Types of Charges | `receiptOnScreenAllocationWithTypesOfCharges` | Saved, no reader |  |
| Agreement Receipt Allocate Only With Agreement Invoices | `agreementReceiptAllocateOnlyWithAgreementInvoices` | Saved, no reader |  |
| Do Not Allow Receipt Creation Without Agreement | `doNotAllowReceiptCreationWithoutAgreement` | Saved, no reader |  |
| Charges Type Wise Allocation Based On Due Amounts | `chargesTypeWiseAllocationBasedOnDueAmounts` | Saved, no reader | |
| Allow Receipt On Screen Allocation Partially | `allowReceiptOnScreenAllocationPartially` | Saved, no reader |  |
| Allow Auto Allocation On Receipts | `allowAutoAllocationOnReceipts` | Saved, no reader | |
| Allow Over Allocation for Credit Notes/Receipts | `allowOverAllocationForCreditNotesReceipts` | Saved, no reader |  |
| Auto Adjust Rounding Differences in Receipts | `autoAdjustRoundingDifferencesInReceipts` | Saved, no reader | |
| Show Agreement In Receipt | `showAgreementInReceipt` | Saved, no reader |  |
| Show Bank Detail For Debit Card In Receipt | `showBankDetailForDebitCardInReceipt` | Saved, no reader | |
| Allow Gate Pass Print Without Receipt | `allowGatePassPrintWithoutReceipt` | Saved, no reader |  |
| Allow Payments Below 1 | `allowPaymentsBelowOne` | Saved, no reader | |
| Allow Partial Refund | `allowPartialRefund` | Saved, no reader |  |
| Use Customer Branch For Vouchers | `useCustomerBranchForVouchers` | Saved, no reader |  |
| Fixed Credit Card Commission In Receipt | `fixedCreditCardCommissionInReceipt` | Saved, no reader | |
| Make Credit Card Info Required In Receipt | `makeCreditCardInfoRequiredInReceipt` | Saved, no reader |  |
| Add VAT amount for Credit Card Commission in Receipt | `addVatAmountForCreditCardCommissionInReceipt` | Saved, no reader | |
| Credit Card Last 4 Digits | `creditCardLast4Digits` | Saved, no reader |  |
| Auto Credit Card Commission | `autoCreditCardCommission` | Saved, no reader | |
| Staff Fine Receipt | `staffFineReceipt` | Saved, no reader | |
| DDA Receipts Payment Methods | `ddaReceiptsPaymentMethods` | Saved, no reader |  |

## Cash deposits and card bank transfers

Consumers: Cash Deposit, Card Transactions Bank Transfer.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show All Type Of Payments In Cash Deposits | `showAllTypeOfPaymentsInCashDeposits` | Saved, no reader |  |
| Allow Auto Allocation On Cash Deposits | `allowAutoAllocationOnCashDeposits` | Saved, no reader | |
| Add Payment In Credit Card Bank Transfer | `addPaymentInCreditCardBankTransfer` | Saved, no reader |  |
| Create Card Transactions Bank Transfer based on Date range | `createCardTransactionsBankTransferByDateRange` | Saved, no reader | |

## Supplier bills and payments

Consumers: Bill, Fine Bill, Payment.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Supplier Payment On Screen Allocation Partially | `allowSupplierPaymentOnScreenAllocationPartially` | Saved, no reader |  |
| Auto Approve All Bills Except Fine Bills | `autoApproveAllBillsExceptFineBills` | Saved, no reader |  |
| Import And Attach PO In Bill | `importAndAttachPoInBill` | Saved, no reader |  |
| General bill Quantity/Price based on PO | `generalBillQuantityPriceBasedOnPo` | Saved, no reader |  |
| Allow General Bill On Customer | `allowGeneralBillOnCustomer` | Saved, no reader |  |

## Purchasing and inventory

Consumers: Purchase Order, GRN, Items, Job Card issue.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Create Multiple Bills On Purchase Order | `createMultipleBillsOnPurchaseOrder` | Saved, no reader |  |
| Auto-fetch Unit Price in PO from Last Supplier Purchase Based on GRN | `autoFetchUnitPriceInPoFromLastSupplierPurchaseBasedOnGrn` | Saved, no reader |  |
| Purchase And Sales History In Purchase Order | `purchaseAndSalesHistoryInPurchaseOrder` | Saved, no reader |  |
| Auto Issue of Items in JC from GRN | `autoIssueOfItemsInJcFromGrn` | Read | [GRN create editor](../../workspace/reviews/SystemAudit/PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-preference) · base-currency stock receipts only. The user can clear this default. Approval still uses the saved document choice. |
| Grn As Financial Voucher | `grnAsFinancialVoucher` | Saved, no reader |  |
| Do Not Allow Discount In PO | `doNotAllowDiscountInPo` | Saved, no reader |  |
| Is po no mandatory for company in | `isPoNoMandatoryForComapnyIn` | Saved, no reader |  |
| Allow Item Details On Barcode | `allowItemDetailsOnBarcode` | Saved, no reader | |

## Vouchers, journals and period closing

Consumers: Voucher numbering/printing, JV import, month close.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Printing Of Voided Vouchers | `allowPrintingOfVoidedVouchers` | Saved, no reader |  |
| Enable Voucher Printing After Approval | `enableVoucherPrintingAfterApproval` | Saved, no reader |  |
| Require Fiscal Year for Financial Entries | `requireFiscalYearForFinancialEntries` | Saved, no reader | |
| Ignore Debit/Credit Equivalence While Closing Month | `ignoreDebitCreditEquivalenceWhileClosingMonth` | Saved, no reader | |
| Dont Check Depreciation And Amortization In Fiscal Month Closing | `dontCheckDepreciationAndAmortizationInFiscalMonthClosing` | Saved, no reader |  |
| Auto-assign Branch from Vehicle in Voucher Lines | `autoAssignBranchFromVehicleInVoucherLines` | Saved, no reader | |
| Attach Asset Branch With Voucherlines | `attachAssetBranchWithVoucherLines` | Saved, no reader | |
| Allow All Contact Groups In JV Import VoucherLines | `allowAllContactGroupsInJvImportVoucherLines` | Saved, no reader | |
| Customize Revenue Linking For Contact Groups | `customizeRevenueLinkingForContactGroups` | Saved, no reader |  |
| Show Logo In App Report Print | `showLogoInAppReportPrint` | Saved, no reader |  |
| Commercial Registration Number In Invoice/Receipt Print | `commercialRegistrationNumberInInvoiceReceiptPrint` | Saved, no reader | |

## Statements of account and receivables

Consumers: Customer/Supplier SOA, Receivable Age Analysis, Credit Note.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show All Due Vouchers Statement Of Accounts | `showAllDueVouchersStatementOfAccounts` | Saved, no reader |  |
| Show Allocations In Statement Of Account | `showAllocationsInStatementOfAccount` | Saved, no reader |  |
| Show Allocations In Credit Note | `showAllocationsInCreditNote` | Saved, no reader |  |
| Get SOA Of Current Branch Customers Only | `getSoaOfCurrentBranchCustomersOnly` | Saved, no reader |  |
| Show Booking Reference No In Statement of Account and Receipt Allocation | `showBookingReferenceNoInStatementOfAccountAndReceiptAllocation` | Saved, no reader |  |
| Show Voucher Detailed Description In SOA | `showVoucherDetailedDescriptionInSoa` | Saved, no reader |  |
| Show Voucher Description In Supplier OutStanding SOA | `showVoucherDescriptionInSupplierOutstandingSoa` | Saved, no reader |  |
| Show Plate No For Workshop Invoice In SOA | `showPlateNoForWorkshopInvoiceInSoa` | Saved, no reader |  |
| Show Description For Limousine Invoice In SOA | `showDescriptionForLimousineInvoiceInSoa` | Saved, no reader |  |
| Show First Vehicle In Bill SOA | `showFirstVehicleInBillSoa` | Saved, no reader |  |
| Show UnAllocated Amount In Receivable Age Analysis | `showUnallocatedAmountInReceivableAgeAnalysis` | Saved, no reader |  |
| Show Fine Invoice Detail In Customer SOA | `showFineInvoiceDetailInCustomerSoa` | Saved, no reader |  |
| Show Agreement No In SOA from Vouchers | `showAgreementNoInSoaFromVouchers` | Saved, no reader | |
| Show Only Due Vouchers based on Credit Period | `showOnlyDueVouchersBasedOnCreditPeriod` | Saved, no reader |  |
| Do Not Show Agreement No In SOA Email | `doNotShowAgreementNoInSOAEmail` | Saved, no reader |  |

## Operational and financial reports

Consumers: Reports module.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Estimated Revenue Reports (Generate based on actual closing charges) | `estimatedRevenueReportsGenerateBasedOnActualClosingCharges` | Saved, no reader |  |
| Include Fuel Charges In Revenue Analysis Report | `includeFuelChargesInRevenueAnalysisReport` | Saved, no reader |  |
| Exclude Asset Disposal From Reports | `excludeAssetDisposalFromReports` | Saved, no reader | |
| Show Branch Column In Tax Return Report | `showBranchColumnInTaxReturnReport` | Saved, no reader | |
| Show Bill No From Payment Voucherline In Tax Return Report | `showBillNoFromPaymentVoucherLineInTaxReturnReport` | Saved, no reader | |
| Show Fine Log Detail In Export To Excel | `showFineLogDetailInExportToExcel` | Saved, no reader | |
| Show Tax Column In Toll Print | `showTaxColumnInTollPrint` | Saved, no reader | |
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
| Show Booked Vehicles In Dashboard | `showBookedVehiclesInDashboard` | Saved, no reader |  |
| Apply Permission On Dashboard Widgets | `applyPermissionOnDashboardWidgets` | Saved, no reader | |
| Show Limo Vehicles In Dashboard | `showLimoVehiclesInDashboard` | Saved, no reader |  |
| Show Replacement Today Vehicles In Dashboard | `showReplacementTodayVehiclesInDashboard` | Saved, no reader |  |

## Customers, contacts, branches and staff

Consumers: Individual/Company Customer, Contacts, Branch, Broker.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Dont Allow To Save Customer With Expiry Doucment | `dontAllowToSaveCustomerWithExpiryDocument` | Saved, no reader |  |
| Allow Only Numeric Number in Mobile Phone on Customer | `allowOnlyNumericNumberInMobilePhoneOnCustomer` | Saved, no reader |  |
| Show Advance Phone Number Input In Contacts | `showAdvancePhoneNumberInputInContacts` | Saved, no reader |  |
| Show Only Staff For User Contact | `showOnlyStaffForUserContact` | Saved, no reader |  |
| Allow Duplicate Customer Name While Creating New Customer | `allowDuplicateCustomerNameWhileCreatingNewCustomer` | Saved, no reader |  |
| State Field Mandatory In Branch | `stateFieldMandatoryInBranch` | Saved, no reader | |
| Select Customer From List | `selectCustomerFromList` | Saved, no reader |  |
| Sales Person Designation | `salesPersonDesignation` | Saved, no reader |  |

## Fleet and vehicle master

Consumers: Fleet Vehicle, alerts, Tamm download.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Separate Make And Model In Fleet | `separateMakeAndModelInFleet` | Saved, no reader |  |
| Replacement Of Make And Model In Grid For Vehicles | `replacementOfMakeAndModelInGridForVehicles` | Saved, no reader |  |
| Vehicle Search By Chassis No besides Plate No | `vehicleSearchByChassisNoBesidesPlateNo` | Saved, no reader |  |
| Don't allow Chassis No duplication in vehicle (Active+Defleet) | `dontAllowChassisNoDuplicationInVehicle` | Saved, no reader | |
| Show Expiry Details For Warranty Of Vehicles | `showExpiryDetailsForWarrantyOfVehicles` | Saved, no reader |  |
| Show Mortgage In Vehicle | `showMortgageInVehicle` | Saved, no reader | |
| Alerts For External Vehicle | `alertsForExternalVehicle` | Saved, no reader |  |
| Alerts For Mortgage Vehicle | `alertsForMortgageVehicle` | Saved, no reader |  |
| Mileage Update Alert After Months | `mileageUpdateAlertAfterMonths` | Read | FleetAlertsService.cs |
| Service Alerts Prior Kms | `serviceAlertsPriorKms` | Read | FleetAlertsService.cs |
| Service Alerts Prior Days | `serviceAlertsPriorDays` | Read | FleetAlertsService.cs |
| Warranty Type | `warrantyType` | Saved, no reader | |
| Link CRS Vehicle With Workshop Vehicle On ChassisNo | `linkCrsVehicleWithWorkshopVehicleOnChassisNo` | Saved, no reader |  |
| Merge English And Arabic Description And Location in Downloading Tamm | `mergeEnglishAndArabicDescriptionAndLocationInDownloadingTamm` | Saved, no reader |  |
| Vehicle Registration Expiry and Service due Popup On Agreement/Movements Saving | `vehicleRegistrationExpiryAndServiceDuePopupOnAgreementMovementsSaving` | Saved, no reader |  |

## Vehicle movements

Consumers: Workshop/NRM/NRT/Custody movements, Service Log.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable Location Details In Movements | `enableLocationDetailsInMovements` | Saved, no reader |  |
| PO Mandatory for Workshop Movement | `poMandatoryForWorkshopMovement` | Saved, no reader |  |
| Notes Mandatory for Workshop Movement | `notesMandatoryForWorkshopMovement` | Saved, no reader |  |
| Allow Workshop Movement for External Vehicle In CRS | `allowWorkshopMovementForExternalVehicleInCrs` | Saved, no reader |  |
| Show Driver Minutes In Movements | `showDriverMinutesInMovements` | Saved, no reader | |
| Allow Workshop PO | `allowWorkshopPo` | Saved, no reader | |
| Don't allow Workshop Movement, when already vehicle status is Workshop | `dontAllowWorkshopMovementWhenAlreadyVehicleStatusIsWorkshop` | Saved, no reader |  |
| Select To Branch In NRT Movement | `selectToBranchInNrtMovement` | Saved, no reader |  |
| Show Custom Field for Check-out and Check-in Movement | `showCustomFieldForCheckOutAndCheckInMovement` | Saved, no reader |  |
| Show Custom Field 3 in Movement | `showCustomField3InMovement` | Saved, no reader |  |
| Show Mileage In/Fuel In Without Vehicle Change | `showMileageInFuelInWithoutVehicleChange` | Saved, no reader | |
| Allow Moments For Sale Vehicle | `allowMovementsForSaleVehicle` | Saved, no reader |  |
| Do not allow custody movements having due amount greater than | `custodyMovementDueAmountLimit` | Saved, no reader |  |
| Show All Workshop Movements In Service Log | `showAllWorkshopMovementsInServiceLog` | Read | ServiceLogService.cs |

## Workshop and job card

Consumers: Job Card, Job Estimation, Job print.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Show Last Job Detail On Job Print | `showLastJobDetailOnJobPrint` | Saved, no reader |  |
| Don't Allow Print For Un-Approved Job Estimation | `dontAllowPrintForUnApprovedJobEstimation` | Saved, no reader |  |
| Do Not Generate Job Closing Invoice For Internal Customer | `doNotGenerateJobClosingInvoiceForInternalCustomer` | Saved, no reader |  |

## Assets, depreciation, total loss and accidents

Consumers: Assets, Asset Disposal, Accidents.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Enable TotalLoss In Assets | `enableTotalLossInAssets` | Saved, no reader |  |
| Add Damage Charges and invoiceable checkbox on Accident Module | `addDamageChargesAndInvoiceableCheckboxOnAccidentModule` | Saved, no reader |  |
| Claim Charges In TotalLoss | `claimChargesInTotalLoss` | Saved, no reader |  |
| Tax Inclusive Calculation On Asset Disposal | `taxInclusiveCalculationOnAssetDisposal` | Saved, no reader | |
| Pending Depreciation Editable On Asset Disposal | `pendingDepreciationEditableOnAssetDisposal` | Saved, no reader | |
| Allow Asset Sale Invoice Creation Date As Asset Disposal Date | `allowAssetSaleInvoiceCreationDateAsAssetDisposalDate` | Saved, no reader |  |
| Depreciation Till Of Sale Date Instead Of Disposal Date | `depreciationTillOfSaleDateInsteadOfDisposalDate` | Saved, no reader |  |
| Do Not Allow Asset Creation/Disposal If Vehicle Does Not Exist | `doNotAllowAssetCreationIfVehicleDoesNotExist` | Saved, no reader |  |
| Prevent Asset Disposal for Hired Vehicles | `preventAssetDisposalForHiredVehicles` | Saved, no reader | |
| Asset Disposal Expense/Revenue Posting Options | `assetDisposalPostingOption` | Saved, no reader |  |
| Estimate or Set Asset Sale Price | `estimateOrSetAssetSalePrice` | Saved, no reader |  |
| Declining Depr On Asset Life Book Value | `decliningDepreciationOnAssetLifeBookValue` | Saved, no reader |  |
| Profit Margin (%) on Asset Cost Price | `profitMarginPercentageOnAssetCostPrice` | Saved, no reader |  |

## Amortization

Consumers: Custom Amortization Plan/Voucher.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Calculate Amortization For Last Period Instead Of Passing Pending Amount | `calculateAmortizationForLastPeriodInsteadOfPassingPendingAmount` | Saved, no reader |  |
| Do Not Club Previous Months If Already Amortized | `doNotClubPreviousMonthsIfAlreadyAmortized` | Saved, no reader | |
| Attach Vehicle with Account to Debit in Custom Amortization Plan | `attachVehicleWithAccountToDebitInCustomAmortizationPlan` | Saved, no reader | |
| Attach Vehicle with Account to Credit in Custom Amortization Plan | `attachVehicleWithAccountToCreditInCustomAmortizationPlan` | Saved, no reader | |
| Mark Custom Amortization Voucher as Non-Financial | `markCustomAmortizationVoucherAsNonFinancial` | Saved, no reader | |
| Post Amortization By Plan Date In Custom Voucher | `postAmortizationByPlanDateInCustomVoucher` | Saved, no reader | |

## Cheques and PDC

Consumers: Cheque receivables/payables, PDC.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Do Not Show Unapproved PDC | `doNotShowUnapprovedPdc` | Saved, no reader |  |
| Allow PDC Printing Before Clearance | `allowPdcPrintingBeforeClearance` | Saved, no reader |  |
| Allow Resubmit On Cheque Receivables | `allowResubmitOnChequeReceivables` | Saved, no reader |  |
| Enable Current/Previous Dated Cheque Directly To Bank | `enableCurrentPreviousDatedChequeDirectlyToBank` | Saved, no reader |  |
| Enable Current/Previous Dated Cheque Payable Directly To Bank | `enableCurrentPreviousDatedChequePayableDirectlyToBank` | Saved, no reader |  |
| Allow to edit RV after cheque mature | `allowEditRvAfterChequeMature` | Saved, no reader | |
| Do Not Allow Duplicate Cheque Number In Receipts And Payments | `doNotAllowDuplicateChequeNumberInReceiptsAndPayments` | Saved, no reader |  |
| Allow Date Selection on PDC to CDC Conversion | `allowDateSelectionOnPdcToCdcConversion` | Saved, no reader | |

## Loan bills

Consumers: Asset Loan Bill, EMI payments.

| Speed setting | Sigma control | Status | Readers |
|---|---|---|---|
| Allow Non-Bank Financing for Asset Loan Bills | `allowNonBankFinancingForAssetLoanBills` | Saved, no reader | |
| Multi Select Loan EMI for Payments | `multiSelectLoanEmiForPayments` | Saved, no reader | |
| Show Loan For General Bill | `showLoanForGeneralBill` | Saved, no reader | |
| Allow Asset Loan Bill Edit | `allowAssetLoanBillEdit` | Saved, no reader | |
| Edit EMI Interest | `editEmiInterest` | Saved, no reader |  |
| Enter Interest Amount For Asset Loan Payment Plan | `enterInterestAmountForAssetLoanPaymentPlan` | Saved, no reader | |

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
| Disable Tolls And Fines Downloading | `disableTollsAndFinesDownloading` | Saved, no reader |  |
| Set Fine Bill date as current date | `setBillDateAsCurrentDate` | Saved, no reader |  |
| Manually Date Change In Fine Bill Generation | `manuallyDateChangeInFineBillGeneration` | Saved, no reader |  |
| Delete Fine Bills | `deleteFineBills` | Saved, no reader |  |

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
| Hide Specific Columns In Trip Report (Global Wings) | `hideSpecificColumnsInTripReportGlobalWings` | Saved, no reader |  |

## Sigma-only controls

`allPricesWithoutTax` is Sigma's hint flag under Tax Inclusive (part of the Tax
Inclusive row). `showYearFilterInDateRange` (General) has no Speed counterpart.
