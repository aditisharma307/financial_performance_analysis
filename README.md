# Financial Performance Analysis

End-to-end financial performance analysis using a 300-row transaction dataset (2026) across Google Sheets, MySQL, and Tableau Public.

## KPIs
- Total Revenue: 10,946,041.11
- Total Expenses: 7,543,458.97
- Net Profit: 3,402,582.14
- Profit Margin: 31.09%
- Total Transactions: 300

## Business Insights
- Overall Health: Net Profit of 3,402,582.14 (company is in profit).
- Department Revenue & Expenses: Verified via MySQL queries on `transactions` (exact top department/month/category values updated from SQL output).

## DeFi Integration Status
- Current dataset (`Dataset/financial_data.csv`) covers corporate transactions (`Transaction_ID`, `Date`, `Department`, `Category`, `Type`, `Description`, `Amount`) without on-chain DeFi fields (protocol, chain, TVL, gas fee, APY).
- Planned next iteration: add `Dataset/defi_transactions.csv` and DeFi metrics once protocol-level inputs are attached.

## Repository Structure
- Dataset/financial_data.csv
- Google_Sheets/analysis.xlsx
- SQL_Queries/transactions_analysis.sql
- Dashboard/dashboard_screenshot.png
- README.md
