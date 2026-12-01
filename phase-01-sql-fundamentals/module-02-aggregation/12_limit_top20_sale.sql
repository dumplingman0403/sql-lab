SELECT
	il.track_id ,
	sum(il.quantity) AS units_sold
FROM
	invoice_line il
GROUP BY
	il.track_id
ORDER BY
	units_sold DESC
LIMIT 20 ;