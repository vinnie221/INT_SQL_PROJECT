-- public.cohort_analysis source
DROP VIEW cohort_analysis;--we drop the view first, we could alter but it could complicate things. 
--so its easier to copy the source code edit it, then drop and create the view (use alt x to run all commands in DBeaver)

CREATE OR REPLACE VIEW public.cohort_analysis 
AS WITH customer_revenue AS (
         SELECT s.customerkey,
            s.orderdate,
            sum(s.quantity::double precision * s.netprice * s.exchangerate) AS net_revenue,
            count(s.orderkey) AS num_orders,
            c.countryfull,
            c.age,
            c.givenname,
            c.surname
           FROM sales s
             LEFT JOIN customer c ON s.customerkey = c.customerkey
          GROUP BY s.customerkey, s.orderdate, c.countryfull, c.age, c.givenname, c.surname
        )
 SELECT customerkey,
    orderdate,
    net_revenue,
    num_orders,
    countryfull,
    age,
    CONCAT(TRIM(givenname), ' ', TRIM(surname)) AS cleaned_name,--here we use TRIM then CONCAT to combine names in different columns
    min(orderdate) OVER (PARTITION BY customerkey) AS first_order_date,
    EXTRACT(year FROM min(orderdate) OVER (PARTITION BY customerkey)) AS cohort_year
   FROM customer_revenue cr;