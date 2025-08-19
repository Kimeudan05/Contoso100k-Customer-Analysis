--TOTAL REVENUE, customers and the average revenue per customer
EXPLAIN ANALYZE
SELECT
	ca.cohort_year,
	ROUND(SUM(ca.net_revenue)::NUMERIC , 2) AS total_revenue,
	COUNT(DISTINCT ca.customerkey) AS total_customer,
	ROUND((SUM(ca.net_revenue)/ COUNT(DISTINCT ca.customerkey) )::NUMERIC, 2) AS customer_revenue
FROM
	cohort_analysis ca
GROUP BY
	ca.cohort_year
ORDER BY
  ca.cohort_year;
