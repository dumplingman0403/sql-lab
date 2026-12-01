SELECT
    ar.name AS artist_name,
    SUM(il.quantity) AS units_sold,
    SUM(il.quantity * il.unit_price) AS revenue
FROM artist AS ar
JOIN album AS al
    ON ar.artist_id = al.artist_id
JOIN track AS t
    ON al.album_id = t.album_id
JOIN invoice_line AS il
    ON t.track_id = il.track_id
GROUP BY ar.artist_id, ar.name
ORDER BY revenue DESC;
