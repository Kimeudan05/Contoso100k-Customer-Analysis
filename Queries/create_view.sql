CREATE OR REPLACE VIEW cleaned_cohort_analysis AS
	WITH customer_first_purchase AS (
		SELECT
			s.customerkey,
			MIN(s.orderdate) AS first_purchase_date
		FROM
			sales s
		GROUP BY
			s.customerkey
	)
	SELECT
		s.customerkey,
		s.orderdate,
		SUM(s.quantity * s.netprice * s.exchangerate) AS net_revenue,
		c.gender,
		CONCAT(TRIM(c.givenname),' ', TRIM(c.surname)) AS fullname,
		c.countryfull,
		cfp.first_purchase_date,
		EXTRACT(YEAR FROM cfp.first_purchase_date) AS cohort_year
	FROM
		sales s
	JOIN customer_first_purchase cfp
		ON s.customerkey = cfp.customerkey
	LEFT JOIN customer c
		ON s.customerkey = c.customerkey
	GROUP BY
		s.customerkey,
		s.orderdate,
		c.gender,
		c.givenname,
		c.surname,
		c.countryfull,
		cfp.first_purchase_date

