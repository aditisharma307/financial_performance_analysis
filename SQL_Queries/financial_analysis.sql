USE financial_analysis;

-- 1. Total Revenue
SELECT SUM(Amount) AS Total_Revenue FROM transactions WHERE Type = 'Revenue';

-- 2. Total Expenses
SELECT SUM(Amount) AS Total_Expenses FROM transactions WHERE Type = 'Expense';

-- 3. Net Profit
SELECT
    SUM(CASE WHEN Type = 'Revenue' THEN Amount ELSE 0 END)
    - SUM(CASE WHEN Type = 'Expense' THEN Amount ELSE 0 END) AS Net_Profit
FROM transactions;

-- 4. Department-wise Performance
SELECT
    Department,
    SUM(CASE WHEN Type = 'Revenue' THEN Amount ELSE 0 END) AS Revenue,
    SUM(CASE WHEN Type = 'Expense' THEN Amount ELSE 0 END) AS Expense
FROM transactions
GROUP BY Department;

-- 5. Monthly Revenue
SELECT
    DATE_FORMAT(Date, '%Y-%m') AS Month_Year,
    SUM(Amount) AS Revenue
FROM transactions
WHERE Type = 'Revenue'
GROUP BY DATE_FORMAT(Date, '%Y-%m')
ORDER BY Month_Year;

-- 6. Highest Expense Categories
SELECT
    Category,
    SUM(Amount) AS Total_Expense
FROM transactions
WHERE Type = 'Expense'
GROUP BY Category
ORDER BY Total_Expense DESC;
