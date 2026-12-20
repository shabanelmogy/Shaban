# Currency — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Trial verification | Selected postings passed on site 74. Financial and external acceptance open. |
| Owner verification pending | yes |
| Latest implementation recorded | 2026-12-19, [hosted EUR bank disposal and reconciliation](SystemAudit/PHASE_THREE_SEVEN_CURRENCY.md#bank-disposal-hosted) |
| Full review | [Currency full-stack review](CURRENCY_FULL_STACK_REVIEW.md), sections 13 and 14 |

## Current scope

The [pair settlement contract](CURRENCY_PAIR_SETTLEMENT_CONTRACT_FREEZE.md) and [phase 3.7 execution record](SystemAudit/PHASE_THREE_SEVEN_CURRENCY.md) extend the November baseline. The hosted trial covers selected foreign invoice, bill, receipt and payment sources, same-currency matches, guarded reversals and cash and bank revaluation. [Database evidence](SystemAudit/DATA_CORRECTION_REGISTER.md#fx-storage) and [current statement totals](SystemAudit/PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md#bank-review) are recorded separately. General foreign posting, split tenders across invoices, cross-currency matching, internal bank transfers and fees are outside this evidence. Verify permissions, load, devices, print, downloads and period close before extending acceptance.

## Historical scope on 5 November 2026

The [ledger contract](CURRENCY_LEDGER_SETTLEMENT_CONTRACT_FREEZE.md) then kept foreign posting closed. The [ledger reconciliation](CURRENCY_LEDGER_SETTLEMENT_FINAL_RECONCILIATION.md) covered stored original amounts. The [persistence contract](CURRENCY_REVALUATION_PERSISTENCE_CONTRACT_FREEZE.md) and [source review](CURRENCY_REVALUATION_FINAL_RECONCILIATION.md) covered dated rates, contributions, combined journals and guarded void. Verification of AddCurrencyRevaluationSessionsAndContributions, concurrency and [manual acceptance](CURRENCY_MANUAL_ACCEPTANCE_SCENARIO_AR.md) was pending at that date. See also the [dated-rate record](CURRENCY_DATED_RATES_FINAL_RECONCILIATION.md).

## Experimental currency data refresh — 2026-11-27

The owner authorized replacing synthetic names and values in the hosted ERP experimental database. The verified target was `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, subscription `1007`. The scope was the currency catalog, its dated rates and three synthetic same-currency snapshots. Codes, names and minor-unit precision came from [SIX ISO 4217 List One](https://www.six-group.com/dam/download/financial-information/data-center/iso-currrency/lists/list-one.xml). AED-per-unit rates came from [Central Bank of the UAE publications](https://centralbank.ae/en/forex-eibor/exchange-rates/) dated November 12, 16, 19, 23, 24, 25, 26 and 27.

The transaction used the existing `CurrencyWriteLock` resource and checked the expected fixture before writing. It retained IDs 1, 2, 3, 4, 6 and 7 as AED, SAR, QAR, EUR, USD and EGP respectively. It added GBP, INR, JPY and KWD, soft-deleted two unused synthetic rates, and added 72 official dated rates. For the three base-to-base snapshots, only the two synthetic currency code strings were corrected to AED. IDs, dates, precision, rate of 1 and document links were retained. The catalog's legacy rate field holds the most recent imported value and 1 for AED.

A transaction rollback run passed before the committed update. Independent post-commit SQL verified 10 active currencies, the original AED base ID, all 72 active rate rows, the three corrected snapshots, 71 invoice references and 14 journal references to that base ID. Applying the same latest-on-or-before selection as the quote service returned a published November 24 rate for each foreign currency. Releases and in-app acceptance were outside this data run.
