WITH sales_data AS (
	SELECT 
		customerkey ,
		SUM(quantity * netprice * exchangerate ) AS net_revenue
	FROM sales
	GROUP BY customerkey 
)

SELECT 
	--below we do an AVG to see the difference when we have the 0s included and when they are not there
	AVG(sd.net_revenue) AS spending_customers_avg_net_revenue,
	AVG(COALESCE (net_revenue, 0)) AS all_customers_avg_net_revenue
FROM customer c
LEFT JOIN sales_data sd ON c.customerkey = sd.customerkey 
--spending_customers_avg_net_revenue we get = 4170.944663852411   = 4170 high value
--all_customers_avg_net_revenue we get	 	  = 1965.9733172689237  = 1965 low value 