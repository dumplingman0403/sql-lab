select
	i.invoice_id ,
	i.customer_id ,
	i.invoice_date ,
	i.total
from
	invoice i
where
	i.total > 10
order by
	i.total desc ;