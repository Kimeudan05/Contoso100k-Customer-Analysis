WITH customer_data AS (
    SELECT
        MIN(s.orderdate) AS first_purchase_date,
        s.customerkey,
        MAX(CONCAT(TRIM(c.givenname), ' ', TRIM(c.surname))) AS customer_name,
        MAX(s.orderdate) AS last_purchase_date
    FROM
        sales s
    INNER JOIN customer c ON
        c.customerkey = s.customerkey
    GROUP BY
        s.customerkey
),
classified_customers AS (
    SELECT
        customerkey,
        CASE
            WHEN last_purchase_date >= (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Active'
            ELSE 'Churned'
        END AS current_status
    FROM
        customer_data
    WHERE
        first_purchase_date < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months'
)
-- ✅ Final aggregation step
SELECT
    current_status,
    COUNT(*) AS customer_count
FROM
    classified_customers
GROUP BY
    current_status
ORDER BY
    current_status;
