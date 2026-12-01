select
	i.invoice_id ,
	i.invoice_date,
	c.first_name || ' ' || c.last_name as customer_name,
	c.country ,
	i.total
from
	invoice i
join customer c 
on
	i.customer_id = c.customer_id ;