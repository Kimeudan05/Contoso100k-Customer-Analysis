WITH last_customer_purchase AS(
SELECT
	ca.customerkey ,
	ca.orderdate,
	ROW_NUMBER() OVER(PARTITION BY ca.customerkey ORDER BY ca.orderdate DESC) AS row_num,
	ca.fullname,
	ca.first_purchase_date
FROM
	cleaned_cohort_analysis ca
	)
SELECT
	customerkey ,
	fullname,
	orderdate AS last_purchase_date,
	CASE
		WHEN orderdate < (SELECT MAX(orderdate) FROM sales)::DATE - INTERVAL '6 months' THEN 'Churned' -- subquery
		ELSE 'Active'
	END AS customer_status
FROM
	last_customer_purchase
WHERE
	row_num = 1
	AND first_purchase_date < (SELECT MAX(orderdate) FROM sales)::DATE - INTERVAL '6 months' --subquery This line ensures you're only considering customers whose first-ever purchase happened more than 6 months ago

--NB here we created a customer status by checking if he has purchased in the last 6 months of the dataset.
--  (SELECT MAX(orderdate) FROM sales) This is a sunquery to calculate the last date automatically
	