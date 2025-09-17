SELECT 
ca.cohort_year ,
COUNT(DISTINCT ca.customerkey ) AS total_customers, --BTW not must to write AS here
SUM(ca.net_revenue ) AS total_revenue,
SUM(ca.net_revenue )/ COUNT(DISTINCT ca.customerkey ) AS customer_revenue
FROM cohort_analysis ca 
WHERE ca.orderdate  = ca.first_order_date 
GROUP BY ca.cohort_year
ORDER BY ca.cohort_year ASC

--here we now the total revenue by checking only amount spent from the first day of pusrchase
--in thepicture in 97b we noticed a customer spends more in the first order
--so its good to base our insigts based on first order date 
--by using WHERE ca.orderdate  = ca.first_order_date