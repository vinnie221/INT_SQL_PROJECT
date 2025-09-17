WITH customer_last_purchase AS (
	SELECT 
		customerkey,
		cleaned_name,
		orderdate,
		row_number() OVER (PARTITION BY customerkey ORDER BY orderdate DESC) rn,
		first_order_date,
		cohort_year 
	FROM cohort_analysis
),
churned_customers AS (
	SELECT 
			customerkey,
			cleaned_name,
			orderdate AS last_purchase_date,
			CASE 
				WHEN orderdate < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Churned'
				ELSE 'Active'
			END AS customer_status,
		cohort_year 
			
	FROM
		customer_last_purchase
	WHERE
		rn = 1 AND 
		first_order_date < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months'
)
SELECT 
	customer_status ,
		cohort_year ,
	count(customerkey ),
	SUM(count(customerkey )) OVER (PARTITION BY cohort_year) AS total,
	ROUND(100 * (count(customerkey ))/SUM(count(customerkey )) OVER (PARTITION BY cohort_year),2) AS percentage
FROM churned_customers
GROUP BY cohort_year, customer_status 



	