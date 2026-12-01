select
	c.customer_id,
	c.first_name || ' ' || c.last_name as customer_name, 
	c.country, 
	count(i.invoice_id) as invoice_count,
	sum(i.total) as total_spent
from
	customer c
join invoice i 
on
	c.customer_id = i.customer_id
group by
	c.customer_id,
	c.country,
	c.first_name, 
	c.last_name 
order by total_spent desc
limit 10;

