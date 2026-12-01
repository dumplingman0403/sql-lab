select
	case
		when i.total < 5 then 'Small'
		when i.total >= 5
		and i.total <= 10 then 'Medium'
		when i.total > 10 then 'Large'
	end as invoice_clasee, 
	count(*) as invoice_count,
	sum(i.total) as revenue
from
	invoice i 
group by
	case
		when i.total < 5 then 'Small'
		when i.total >= 5
		and i.total <= 10 then 'Medium'
		when i.total > 10 then 'Large'
	end
order by revenue desc;