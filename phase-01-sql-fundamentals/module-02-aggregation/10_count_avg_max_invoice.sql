select
	i.customer_id ,
	count(*) as invoice_count,
	SUM(i.total) as total_revenue,
	AVG(i.total) as avg_invoice_amount,
	MAX(i.total) as max_invoice_amount
from
	invoice i
group by
	customer_id
order by
	total_revenue desc
;