-- WHAT ARE THE MOST VALUABLE CUSTOMERS
WITH customer_ltv AS(	
SELECT
		customerkey,
		fullname,
		ROUND(SUM(net_revenue)::NUMERIC, 2) AS total_ltv
	FROM
		cleaned_cohort_analysis
	GROUP BY customerkey, fullname 
),
percentiles AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_25th,
		PERCENTILE_CONT(0.75) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_75th
	FROM
		customer_ltv
),
segment_values AS(
SELECT
	cl.*,
	CASE
		WHEN cl.total_ltv <= ltv_25th THEN '3 - LOW_VALUE'
		WHEN cl.total_ltv >= ltv_75th THEN '1 - HIGH_VALUE'
		ELSE '2 - MEDIUM_VALUE'
	END AS customer_tier
FROM
		customer_ltv cl,
		percentiles p
)
SELECT
	customer_tier ,
	SUM(total_ltv) AS tier_revenue,
	COUNT(customerkey) AS customer_count,
	ROUND(SUM(total_ltv) / COUNT(customerkey)::NUMERIC ,2) AS avg_ltv
FROM
	segment_values
GROUP BY
	customer_tier
ORDER BY
	customer_tier