# Spreadsheet Answers

## Cleaning Steps
* Standardized Merchant Names using `=TRIM(PROPER())` to remove extra spaces and fix capitalization. 
* Standardized Status and Gateway Region columns using `=TRIM(UPPER())` to ensure uniformity.
* Cleaned Risk Scores by stripping text strings using `=IFERROR(VALUE(REGEXEXTRACT(TO_TEXT(G2), "[0-9]+")), "")` to extract purely numeric values.

## Standardization Rules
* All Merchant Names set to Proper Case.
* All Statuses and Gateway Regions set to UPPERCASE.
* Risk scores converted to strict integers.
* Empty cells handled gracefully via IFERROR to prevent broken formulas.

## Lookup and Enrichment Logic
* Used `SUMIFS` to match exactly the transaction Date and Currency to the Exchange Rates table to calculate `Amount_USD`.
* Used `VLOOKUP` to match the cleaned Merchant Name to `merchant_master.csv` (Column B) to pull the Merchant Category and fill in missing default regions.
* Used `INDEX/MATCH` to look to the left of the Merchant Name in the master file to pull the Merchant ID.

## Final Answers
* Total raw rows: 30
* Total cleaned rows: 30
* Invalid or missing rows handled: 10
* Top region by GMV: APAC
* Number of high value transactions: 21
* Number of high risk transactions: 10
* Top merchant by captured GMV: Alpha Mart ($39,059)

## Formula Samples
* High Value Flag: `=IF(OR(AND(M2="APAC", P2>5000), AND(M2="EU", P2>6000), AND(M2="US", P2>7000)), 1, 0)`
* High Risk Flag: `=IF(OR(N2>=70, ISNUMBER(SEARCH("CHARGEBACK", L2))), 1, 0)`