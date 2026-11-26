use  music_database;

show tables ;

-- To calculate number of tables in our database

SELECT 
    COUNT(*) AS Total_tables
FROM
    information_schema.tables
WHERE
    table_schema = 'music_database';
    
-- Que 1: Who is the senior most employee based on job title ?

SELECT 
    *
FROM
    employee
ORDER BY levels DESC
LIMIT 1;

-- Q2 : Which Countries have the most invoice ?

SELECT 
    COUNT(*) AS most_invoice_country, billing_country
FROM
    invoice
GROUP BY billing_country
ORDER BY most_invoice_country DESC;

-- Q3 : What are top 3 values of total invoice ?

select * from invoice
order by total desc
limit 3 ;

-- using windows function 
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY total DESC) AS Top_Totals
    FROM invoice
) AS t
WHERE Top_Totals <= 3;

-- Q4 : Which city has best customers ? we would like to throw a promtional music festival in city we made the most money.alter
--    write a query that return one city that has the highest sum of invoice total return both city names & sum of all invoice total ?

SELECT 
    ROUND(SUM(total), 0) AS invoice_total, billing_city
FROM
    invoice
GROUP BY billing_city
ORDER BY invoice_total DESC;

-- Q5 : Who is best customer ? The customer has spend most of money will be declear as best customer.write a query to find cust
-- who spend most of money ?

-- here we use join on two table

SELECT c.customer_id,
       c.first_name,
       SUM(i.total) AS total
FROM customer AS c
JOIN invoice AS i
  ON c.customer_id = i.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY total DESC
LIMIT 1;

-- Set 2 :
--  Write query to return the email, first name, last name, & Genre of all Rock Music 
-- listeners. Return your list ordered alphabetically by email starting with A 

SELECT DISTINCT
    first_name, last_name, email
FROM
    customer
        JOIN
    invoice ON customer.customer_id = invoice.customer_id
        JOIN
    invoice_line ON invoice.invoice_id = invoice_line.invoice_id
WHERE
    track_id IN (SELECT 
            track_id
        FROM
            track
                JOIN
            genre ON track.genre_id = genre.genre_id
        WHERE
            genre.name LIKE 'Rock')
ORDER BY email;

-- Let's invite the artists who have written the most rock music in our dataset. Write a 
-- query that returns the Artist name and total track count of the top 10 rock bands

SELECT artist.artist_id,
       artist.name,
       COUNT(track.track_id) AS Number_of_songs
FROM artist
JOIN album ON artist.artist_id = album.artist_id
JOIN track ON album.album_id = track.album_id
JOIN genre ON genre.genre_id = track.genre_id
WHERE genre.name = 'Rock'
GROUP BY artist.artist_id, artist.name
ORDER BY Number_of_songs DESC
LIMIT 10;

-- Q:3 Return all the track names that have a song length longer than the average song length. 
-- Return the Name and Milliseconds for each track. Order by the song length with the 
-- longest songs listed first 


SELECT 
    name, milliseconds
FROM
    track
WHERE
    milliseconds > (SELECT 
            AVG(milliseconds) AS avg_track_length
        FROM
            track)
ORDER BY milliseconds DESC;
 
        
        
-- Question Set 3 – Advance 
-- 1. Find how much amount spent by each customer on artists? Write a query to return 
-- customer name, artist name and total spentWITH best_selling_artist AS (

WITH best_selling_artist AS (
    SELECT artist.artist_id AS artist_id,
           artist.name AS artist_name,
           SUM(invoice_line.unit_price * invoice_line.quantity) AS total_sales
    FROM invoice_line
    JOIN track  ON track.track_id = invoice_line.track_id
    JOIN album  ON album.album_id = track.album_id
    JOIN artist ON artist.artist_id = album.artist_id
    GROUP BY 1, 2
    ORDER BY 3 DESC
    LIMIT 1
)
SELECT c.customer_id, c.first_name, c.last_name, bsa.artist_name,
       SUM(il.unit_price * il.quantity) AS amount_spent
FROM invoice i
JOIN customer c ON c.customer_id = i.customer_id
JOIN invoice_line il ON il.invoice_id = i.invoice_id
JOIN track t ON t.track_id = il.track_id
JOIN album alb ON alb.album_id = t.album_id
JOIN best_selling_artist bsa ON bsa.artist_id = alb.artist_id
GROUP BY 1, 2, 3, 4
ORDER BY 5 DESC;

-- 2. We want to find out the most popular music Genre for each country. We determine the 
-- most popular genre as the genre with the highest amount of purchases. Write a query 
-- that returns each country along with the top Genre. For countries where the maximum 
-- number of purchases is shared return all Genres

/* Steps to Solve:  There are two parts in question- first most popular music genre and second need data at country level. */

/* Method 1: Using CTE */

WITH popular_genre AS 
(
    SELECT COUNT(invoice_line.quantity) AS purchases, customer.country, genre.name, genre.genre_id, 
	ROW_NUMBER() OVER(PARTITION BY customer.country ORDER BY COUNT(invoice_line.quantity) DESC) AS RowNo 
    FROM invoice_line 
	JOIN invoice ON invoice.invoice_id = invoice_line.invoice_id
	JOIN customer ON customer.customer_id = invoice.customer_id
	JOIN track ON track.track_id = invoice_line.track_id
	JOIN genre ON genre.genre_id = track.genre_id
	GROUP BY 2,3,4
	ORDER BY 2 ASC, 1 DESC
)
SELECT * FROM popular_genre WHERE RowNo <= 1

