-- 01 Total customers
SELECT COUNT(*) AS customers FROM customers;
-- 02 Retained customers
SELECT COUNT(*) AS retained FROM customer_churn WHERE Exited = 0;
-- 03 Churned customers
SELECT COUNT(*) AS churned FROM customer_churn WHERE Exited = 1;
-- 04 Overall churn %
SELECT ROUND(100.0*AVG(Exited),2) AS churn_pct FROM customer_churn;
-- 05 Average age
SELECT ROUND(AVG(Age),1) AS avg_age FROM customers;
-- 06 Churn by geography
SELECT c.Geography, COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM customers c JOIN customer_churn x USING(CustomerId) GROUP BY c.Geography;
-- 07 Churn by gender
SELECT c.Gender, COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM customers c JOIN customer_churn x USING(CustomerId) GROUP BY c.Gender;
-- 08 Churn by age group
SELECT CASE WHEN c.Age<30 THEN '18-29' WHEN c.Age<40 THEN '30-39' WHEN c.Age<50 THEN '40-49' WHEN c.Age<60 THEN '50-59' ELSE '60+' END age_group,
 COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM customers c JOIN customer_churn x USING(CustomerId) GROUP BY age_group ORDER BY age_group;
-- 09 Churn by balance category
SELECT CASE WHEN a.Balance=0 THEN 'Zero' WHEN a.Balance<100000 THEN 'Under 100k' WHEN a.Balance<150000 THEN '100k-150k' ELSE '150k+' END balance_category,
 COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM account_details a JOIN customer_churn x USING(CustomerId) GROUP BY balance_category;
-- 10 Churn by activity
SELECT a.IsActiveMember, COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM account_details a JOIN customer_churn x USING(CustomerId) GROUP BY a.IsActiveMember;
-- 11 High-balance churned customers (balance above the average; top 20)
SELECT a.CustomerId, a.Balance FROM account_details a JOIN customer_churn x USING(CustomerId)
 WHERE x.Exited=1 AND a.Balance>(SELECT AVG(Balance) FROM account_details) ORDER BY a.Balance DESC LIMIT 20;
-- 12 Regions ranked by churn
SELECT Geography, churn_pct, RANK() OVER (ORDER BY churn_pct DESC) AS churn_rank FROM
 (SELECT c.Geography, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM customers c JOIN customer_churn x USING(CustomerId) GROUP BY c.Geography);
-- 13 Product count and churn
SELECT a.NumOfProducts, COUNT(*) n, SUM(x.Exited) churned, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM account_details a JOIN customer_churn x USING(CustomerId) GROUP BY a.NumOfProducts;
-- 14 Churn by credit score category
SELECT CASE WHEN c.CreditScore<580 THEN 'Poor' WHEN c.CreditScore<670 THEN 'Fair' WHEN c.CreditScore<740 THEN 'Good' ELSE 'Very good+' END score_category,
 COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct FROM customers c JOIN customer_churn x USING(CustomerId) GROUP BY score_category ORDER BY churn_pct DESC;
-- 15 Highest-churn segments (CTE + window function)
WITH seg AS (
 SELECT c.Geography, CASE WHEN c.Age<40 THEN 'Under 40' WHEN c.Age<60 THEN '40-59' ELSE '60+' END age_band, a.IsActiveMember,
        COUNT(*) n, ROUND(100.0*AVG(x.Exited),2) churn_pct
 FROM customers c JOIN account_details a USING(CustomerId) JOIN customer_churn x USING(CustomerId)
 GROUP BY 1,2,3 HAVING COUNT(*)>=100)
SELECT *, ROW_NUMBER() OVER (ORDER BY churn_pct DESC) AS position FROM seg ORDER BY position LIMIT 5;
-- 16 Retention priority: top 3 churned balances in each region
WITH r AS (SELECT c.Geography, a.CustomerId, a.Balance, ROW_NUMBER() OVER (PARTITION BY c.Geography ORDER BY a.Balance DESC) rn
 FROM customers c JOIN account_details a USING(CustomerId) JOIN customer_churn x USING(CustomerId) WHERE x.Exited=1)
SELECT * FROM r WHERE rn<=3;
