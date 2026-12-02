/*
how much revenue did the store make each month?
*/
select
	date_format(invoice_date,'%Y-%m') as Sales_month,
    sum(revenue) as Revenue
from clean_retail
group by
	date_format(invoice_date,'%Y-%m')
order by 
		date_format(invoice_date,'%Y-%m')