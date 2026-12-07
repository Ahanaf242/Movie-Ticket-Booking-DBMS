USE movie_ticket_lab;

-- Q1. Find drama films
SELECT title FROM movie WHERE genre = 'Drama' ORDER BY title;

-- Q2. List the programme
SELECT s.show_id, m.title, s.starts_at, s.price
FROM screening s INNER JOIN movie m ON m.movie_id = s.movie_id
ORDER BY s.starts_at;

-- Q3. See occupied seats for show 2
SELECT seat_no FROM ticket WHERE show_id = 2 ORDER BY seat_no;

-- Q4. Count tickets for every show
SELECT s.show_id, COUNT(t.ticket_id) AS sold
FROM screening s LEFT JOIN ticket t ON s.show_id = t.show_id
GROUP BY s.show_id ORDER BY s.show_id;

-- Q5. Find films with no show
SELECT m.title FROM screening s RIGHT JOIN movie m ON m.movie_id = s.movie_id
WHERE s.show_id IS NULL;

-- Q6. Find customers with two or more tickets
SELECT customer_id, COUNT(*) AS tickets FROM ticket
GROUP BY customer_id HAVING COUNT(*) >= 2 ORDER BY customer_id;

-- Q7. Find shows priced above average
SELECT show_id, price FROM screening
WHERE price > (SELECT AVG(price) FROM screening) ORDER BY show_id;

-- Q8. Find shows with no sales
SELECT show_id, seats_left FROM show_sales WHERE sold = 0;

-- Q9. Read a customer ticket
SELECT c.full_name, m.title, s.starts_at, t.seat_no
FROM ticket t JOIN customer c ON t.customer_id = c.customer_id
JOIN screening s ON t.show_id = s.show_id JOIN movie m ON s.movie_id = m.movie_id
WHERE t.ticket_id = 1;

-- Q10. Compare two showtimes
SELECT HOUR(starts_at) AS show_hour, COUNT(*) AS shows, SUM(sold) AS tickets,
       ROUND(AVG(sold), 2) AS avg_sold FROM show_sales
GROUP BY HOUR(starts_at) ORDER BY show_hour;

-- Q11. Check total ticket sales
SELECT SUM(sold) AS tickets, SUM(sales_bdt) AS sales_bdt FROM show_sales;

-- Q12. Check room before a group booking
SELECT show_id, seats_left FROM show_sales
WHERE seats_left >= 9 ORDER BY show_id;

-- An optional sale is reversed here so the demonstration is repeatable.
START TRANSACTION;
DELETE FROM ticket WHERE ticket_id = 1;
SELECT COUNT(*) AS during_cancellation FROM ticket WHERE ticket_id = 1;
ROLLBACK;
SELECT COUNT(*) AS after_rollback FROM ticket WHERE ticket_id = 1;

-- Optional manual procedure test: choose a show later than NOW().
-- START TRANSACTION;
-- CALL book_seat(20, 1, 10);
-- SELECT * FROM ticket WHERE show_id = 20 AND seat_no = 10;
-- ROLLBACK;
