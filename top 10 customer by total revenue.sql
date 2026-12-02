/*
Query 4, customers: top 10 customers by total revenue, biggest first. 
Leave out rows where customer_id is NULL (hint: IS NOT NULL). Check: the #1 customer should be well over £100K. Post the top 5.
*/
select
	customer_id,
    sum(revenue) as Total_revenue,
    round(sum(revenue)/ (select sum(revenue) from clean_retail
    where customer_id is not null)* 100,1) as Percent_of_total
from clean_retail
where Customer_id is not null
group by
	customer_id
order by Total_revenue desc
limit 10
