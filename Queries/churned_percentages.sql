WITH churned_customers AS(
	WITH last_customer_purchase AS(
	SELECT
		ca.customerkey ,
		ca.orderdate,
		ROW_NUMBER() OVER(PARTITION BY ca.customerkey ORDER BY ca.orderdate DESC) AS row_num,
		ca.fullname,
		ca.first_purchase_date,
		cohort_year
	FROM
		cleaned_cohort_analysis ca
	)
	SELECT
		cohort_year,
		customerkey ,
		fullname,
		orderdate AS last_purchase_date,
		CASE
			WHEN orderdate < (SELECT MAX(orderdate) FROM sales)::DATE - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status
	FROM
		last_customer_purchase
	WHERE
		row_num = 1
		AND first_purchase_date < (SELECT MAX(orderdate) FROM sales)::DATE - INTERVAL '6 months'
)
--end of churned_customers cte
	SELECT
		cohort_year,
		customer_status,
		count(customerkey) AS number_of_customers,
		SUM(count(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
		ROUND((count(customerkey) / SUM(count(customerkey)) OVER(PARTITION BY cohort_year) ), 2)AS status_percentage
	FROM
		churned_customers
	GROUP BY
		cohort_year,
		customer_status
	
	-- HERE WE ARE USING PARTITIONS TO GET the percenatges by the cohort year and the status( the percenatge for each ohort year should total to 100%)