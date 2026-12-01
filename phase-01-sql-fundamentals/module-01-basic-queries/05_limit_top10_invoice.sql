select
	i.invoice_id ,
	i.customer_id ,
	i.invoice_date ,
	i.total
from
	invoice i
order by
	i.total desc
limit 10;