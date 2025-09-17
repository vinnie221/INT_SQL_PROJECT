--THIS IS THE SQL QUERY ON cohort_analysis view, NOTE THE TIME TAKEN
--HERE WE WILL ADD AGGREGATION FUNCTIONS TO THINGS THAT WILL NOT CHANGE EVEN WHEN ITS DONE THEN REMOVE THEM IN THE GROUP BY
--EXPLAIN ANALYZE
DROP VIEW cohort_analysis;
--we drop the view first, we could alter but it could complicate things. 
--so its easier to copy the source code edit it, then drop and create the view (use alt x to run all commands in DBeaver)

CREATE OR REPLACE
VIEW public.cohort_analysis 
AS WITH customer_revenue AS (
	SELECT
		s.customerkey,
		--NOTE THE TIME REDUCED A LITTLE BIT
		s.orderdate,
		sum(s.quantity::double PRECISION * s.netprice * s.exchangerate) AS net_revenue,
		count(s.orderkey) AS num_orders,
		MAX(c.countryfull) AS countryfull,
		c.age,
		MIN(c.givenname) AS givenname,
		MAX(c.surname) AS surname
		--NB you can perform any aggregation, this is just to help us remove them from group by
	FROM
		sales s
	LEFT JOIN customer c ON
		s.customerkey = c.customerkey
	GROUP BY
		s.customerkey,
		s.orderdate,
		c.age
)
 SELECT
	customerkey,
	orderdate,
	net_revenue,
	num_orders,
	countryfull,
	age,
	CONCAT(TRIM(givenname), ' ', TRIM(surname)) AS cleaned_name,
	--here we use TRIM then CONCAT to combine names in different columns
	min(orderdate) OVER (
		PARTITION BY customerkey
	) AS first_order_date,
	EXTRACT(YEAR FROM min(orderdate) OVER (PARTITION BY customerkey)) AS cohort_year
FROM
	customer_revenue cr;