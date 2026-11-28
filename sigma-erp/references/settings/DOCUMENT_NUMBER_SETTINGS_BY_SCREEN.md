# Document number settings by consuming screen

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Producer | Administration → Settings → Document Number |
| Evidence | Doc1–Doc7 and scoped Sigma source, 2026-11-21 |

The tenant administrator edits one configuration. Each screen review should
record which options it actually consumes, the real generator, and the
behavior when an option is unset. Field inventory is in
[FIELD_CATALOG.md](FIELD_CATALOG.md). See also the
[Common settings index](COMMON_SETTINGS_BY_SCREEN.md) and
[Profile settings index](PROFILE_SETTINGS_BY_SCREEN.md).

| Consuming screen | Fields or group | Reader evidence and outstanding scope |
|---|---|---|
| Rental agreement | Manual, branch/type/date flags, length and Agreement Type Codes | `CodeCreateService` Agreement reads manual, branch/type/date and width. It uses `SalesAgreementCodePrefix` for the base prefix. Separate rental type codes, sales origin, branch code 2 and lease exclusion have no verified use in this generator. |
| Vehicle sales agreement and quotation | Sales Agreement, Sales Quotation | Generic numbering uses fixed VSA and length four for the sale agreement, and the configured sales quotation prefix and branch flag for the quotation. Year or month currently selects combined yyMM. Both numeric widths are stored. |
| Rental quotation | Branch, prefix, year, month, width | `CodeCreateService` uses prefix and branch and combines year/month. The numeric part is currently fixed to four. |
| Equipment rental quotation | Branch codes, prefix, year/month and width | Generic `Quotation` uses the first branch toggle and width. Its current prefix comes from the stored example. The separately editable prefix and year/month fields are stored. |
| Long-term and limousine quotations and lease inquiry | Quotation and inquiry groups | The settings are stored. Verify the owning screen's generator before attributing the new values to it. |
| Equipment, rental and lease master agreements and delivery | Per-document prefix, width and optional branch/date/master-number parts | Stored configuration. Verify propagation and the reader separately for each of the four groups. |
| Booking | Booking type codes and number format | `CodeCreateService` uses the daily prefix, branch/type/date flags and width four. Weekly/monthly code selection, configurable width and sale origin need a consuming contract. |
| Invoice | Branch/type/date flags, width, and named invoice codes | Generic `Invoice` uses the three flags and width with INV. Its type and branch placeholders do not prove consumption of the code catalog or actual branch. The keyed codes are stored by their stable settings identity. |
| Credit Note and Debit Note | Manual credit switch, prefix, branch/date and width | Stored configuration. Confirm the actual numbering owner for each source and the effect on new notes. |
| Receipt | Manual, prefix, branch, date, width, receipt type/method, subtype codes | Generic `Receipt` uses manual, prefix and branch. It currently uses a fixed width and skips optional date/type/method pieces. |
| Payment | Branch, date, type/method, width and payment subtype codes | Generic `Payment` uses branch and width with PAY. Stored type/method/date and subtype codes require consumer verification. |
| Supplier bill, Purchase Order, Purchase Request and Provision | Independent document groups | Purchase Order reads prefix, branch, date and width in `CodeCreateService`. Bill, Purchase Request and Provision settings need the individual workflow trace. |
| Journal Voucher | Prefix, branch, date and width | `JournalNumberGenerator` reads all four. It uses the selected branch's code and document date with a dedicated counter. |
| Cheque payable/receivable, card transfer, deposits, amortization and depreciation | Distinct prefix, width and optional date/branch formats | Stored configuration. Confirm the reader and the issuance action per screen. |
| Workshop Job, Job Estimation and Vehicle Service Booking | Job and estimate prefix/date/width, service-booking prefix | `JobEstimationService` reads all three estimate fields with its own counter. The Job and service booking options are stored. |
| Individual customer, Company, Supplier and Staff | Manual mode, prefixes, optional customer branch and width | `CodeCreateService` reads manual, the relevant prefix and width. Customer first branch flag is read. Customer branch code 2 needs a reader. |
| Item and chart of accounts | Manual item numbering and subaccount width | Stored settings. The chart editor displays an integer and retains the existing storage representation. Confirm use when reviewing the item and account screens. |

### Newly exposed controls

| Family | Fields |
|---|---|
| Receipt | Include receipt type and receipt method. Codes for Customer, Advance, Staff, Advance Tax, Asset Sale, General, Staff Advance and Staff Loan. |
| Payment | Additional codes for Advance, Stock Purchase, Salary, Staff Advance and Staff Loan. |
| Invoice | New configurable keys for PAI, VMD, Extra 4 Charges and Parking Charges. Existing stored codes resolve by their original numeric keys. |
| Workshop | Vehicle service-booking prefix. |
| Customers | Manual numbering, using the existing saved flag. |

Generic code construction uses placeholder branch/type parts and its existing
date source. A checked setting is evidence of configured intent. Separate
document numbering reviews own any future changes to generated number formats,
counter behavior or access restrictions.
