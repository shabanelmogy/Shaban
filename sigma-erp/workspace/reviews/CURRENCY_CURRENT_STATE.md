# Currency — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest implementation recorded | 2026-11-05, saved combined revaluation |
| Full review | [Currency full-stack review](CURRENCY_FULL_STACK_REVIEW.md), sections 13 and 14 |

## Governing decisions

- The [ledger and settlement contract](CURRENCY_LEDGER_SETTLEMENT_CONTRACT_FREEZE.md) keeps foreign posting closed. Ledger opening balances and movements use stored original amounts per currency. The [ledger reconciliation](CURRENCY_LEDGER_SETTLEMENT_FINAL_RECONCILIATION.md) records the correction to the earlier foreign-posting round.
- The [revaluation persistence contract](CURRENCY_REVALUATION_PERSISTENCE_CONTRACT_FREEZE.md) governs the valuation date, dated rate, saved contributions, combined journal and guarded void. Realized settlement, two-sided allocation amounts and bank revaluation remain separate work.

## Latest evidence and next check

The [revaluation reconciliation](CURRENCY_REVALUATION_FINAL_RECONCILIATION.md) traced preview, save, detail and void through the service and screen, including source cutoffs, duplicate prevention and allocation guards. This was a source review on 2026-11-05. It recorded the proposed migration `AddCurrencyRevaluationSessionsAndContributions` and left schema application and runtime acceptance pending.

Before accepting this slice, establish the actual migration and schema on the verified experimental database, then exercise duplicate posting, concurrent source changes and guarded void using the [manual acceptance scenarios](CURRENCY_MANUAL_ACCEPTANCE_SCENARIO_AR.md). The [dated-rate record](CURRENCY_DATED_RATES_FINAL_RECONCILIATION.md) covers its own earlier slice.

## Experimental currency data refresh — 2026-11-27

The owner authorized replacing synthetic names and values in the hosted ERP experimental database. The verified target was `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, subscription `1007`. The scope was the currency catalog, its dated rates and three synthetic same-currency snapshots. Codes, names and minor-unit precision came from [SIX ISO 4217 List One](https://www.six-group.com/dam/download/financial-information/data-center/iso-currrency/lists/list-one.xml). AED-per-unit rates came from [Central Bank of the UAE publications](https://centralbank.ae/en/forex-eibor/exchange-rates/) dated November 12, 16, 19, 23, 24, 25, 26 and 27.

The transaction used the existing `CurrencyWriteLock` resource and checked the expected fixture before writing. It retained IDs 1, 2, 3, 4, 6 and 7 as AED, SAR, QAR, EUR, USD and EGP respectively. It added GBP, INR, JPY and KWD, soft-deleted two unused synthetic rates, and added 72 official dated rates. For the three base-to-base snapshots, only the two synthetic currency code strings were corrected to AED. IDs, dates, precision, rate of 1 and document links were retained. The catalog's legacy rate field holds the most recent imported value and 1 for AED.

A transaction rollback run passed before the committed update. Independent post-commit SQL verified 10 active currencies, the original AED base ID, all 72 active rate rows, the three corrected snapshots, 71 invoice references and 14 journal references to that base ID. Applying the same latest-on-or-before selection as the quote service returned a published November 24 rate for each foreign currency. Releases and in-app acceptance were outside this data run.
