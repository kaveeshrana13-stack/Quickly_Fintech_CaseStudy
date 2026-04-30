-- 1. Count transactions by status
SELECT status, COUNT(*) AS count 
FROM cleaned_transactions GROUP BY status;

-- 2. Total captured GMV by merchant
SELECT merchant_name, SUM(transaction_amount) AS captured_gmv 
FROM cleaned_transactions WHERE status = 'CAPTURED' GROUP BY merchant_name;

-- 3. Top 10 merchants by captured GMV
SELECT merchant_name, SUM(transaction_amount) AS total_gmv 
FROM cleaned_transactions WHERE status = 'CAPTURED' 
GROUP BY merchant_name ORDER BY total_gmv DESC LIMIT 10;

-- 4. Daily GMV and success count
SELECT transaction_date, SUM(transaction_amount) AS daily_gmv, COUNT(*) AS success_count 
FROM cleaned_transactions WHERE status = 'CAPTURED' GROUP BY transaction_date;

-- 5. Merchants with chargeback ratio > 1%
-- (Logic: Chargebacks / Total Transactions)
SELECT merchant_name, 
       (COUNT(CASE WHEN status LIKE '%CHARGEBACK%' THEN 1 END) * 100.0 / COUNT(*)) AS cb_ratio
FROM cleaned_transactions GROUP BY merchant_name HAVING cb_ratio > 1;

-- 6. Regions with avg risk > 50 and > 20 transactions
SELECT gateway_region, AVG(risk_score) AS avg_risk, COUNT(*) AS tx_count 
FROM cleaned_transactions GROUP BY gateway_region 
HAVING AVG(risk_score) > 50 AND COUNT(*) > 20;

-- 7. Users with 3+ failed/chargeback transactions on same day
-- (Assuming your column is 'user_id')
SELECT user_id, transaction_date, COUNT(*) AS issues 
FROM cleaned_transactions WHERE status IN ('FAILED', 'CHARGEBACK') 
GROUP BY user_id, transaction_date HAVING issues >= 3;

-- 8. Chargeback breakdown by merchant
SELECT merchant_name, COUNT(*) AS cb_count, COUNT(DISTINCT user_id) AS unique_users, SUM(transaction_amount) AS cb_amount 
FROM cleaned_transactions WHERE status LIKE '%CHARGEBACK%' GROUP BY merchant_name;