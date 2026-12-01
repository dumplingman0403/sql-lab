
WITH classified_invoices AS (
    SELECT
        CASE
            WHEN i.total < 5 THEN 'Small'
            WHEN i.total > 10 THEN 'Large'
            ELSE 'Medium'
        END AS invoice_class,
        i.total
    FROM invoice i
)

select
	invoice_class,
	COUNT(*) as invoice_count,
	SUM(total) as revenue
from
	classified_invoices
group by
	invoice_class;
