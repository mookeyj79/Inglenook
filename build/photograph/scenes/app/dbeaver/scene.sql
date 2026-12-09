-- Books for a long winter by the fire
SELECT b.title, b.author, b.year,
       CAST(b.pages / 30 AS INTEGER) AS evenings,
       round(b.rating, 1) AS rating,
       b.note
FROM books AS b
WHERE b.finished = TRUE
   OR b.title LIKE '%Creek%'
ORDER BY b.year DESC
LIMIT 10;
