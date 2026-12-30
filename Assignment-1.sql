USE sakila;
-- Q.1
SELECT customer_id, first_name, last_name, email, active
FROM customer
WHERE first_name LIKE 'J%'
  AND active = 1;

-- Q.2
SELECT film_id, title, description
FROM film
WHERE title LIKE '%ACTION%'
   OR description LIKE '%WAR%';

-- Q.3
SELECT customer_id, first_name, last_name
FROM customer
WHERE last_name <> 'SMITH'
  AND first_name LIKE '%a';

-- Q.4
SELECT film_id, title, rental_rate, replacement_cost
FROM film
WHERE rental_rate > 3.0
  AND replacement_cost IS NOT NULL;

-- Q.5
SELECT store_id, COUNT(*) AS active_customers
FROM customer
WHERE active = 1
GROUP BY store_id;

-- Q.6
SELECT DISTINCT rating
FROM film;

-- Q.7
SELECT rental_duration,
       COUNT(*) AS film_count,
       ROUND(AVG(length), 2) AS avg_length
FROM film
GROUP BY rental_duration
HAVING AVG(length) > 100
ORDER BY rental_duration;

-- Q.8
SELECT DATE(payment_date) AS pay_date,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100
ORDER BY pay_date;

-- Q.9
SELECT customer_id, first_name, last_name, email
FROM customer
WHERE email IS NULL
   OR email LIKE '%.org';

-- Q.10
SELECT film_id, title, rating, rental_rate
FROM film
WHERE rating IN ('PG', 'G')
ORDER BY rental_rate DESC;

-- Q.11
SELECT length, COUNT(*) AS film_count
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;

-- Q.12
SELECT a.actor_id, a.first_name, a.last_name,
       COUNT(*) AS film_count
FROM actor a
JOIN film_actor fa ON fa.actor_id = a.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) > 10
ORDER BY film_count DESC;

-- Q.13
SELECT film_id, title, rental_rate, length
FROM film
ORDER BY rental_rate DESC, length DESC, title
LIMIT 5;

-- Q.14
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(r.rental_id) AS total_rentals
FROM customer c
LEFT JOIN rental r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;

-- Q.15
SELECT f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
    JOIN rental r ON r.inventory_id = i.inventory_id
    WHERE i.film_id = f.film_id
)
ORDER BY f.title;