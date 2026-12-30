USE sakila;
-- Q.1
SELECT first_name, last_name, email, COUNT(*) AS occurrences
FROM customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;
-- Q.2
SELECT film_id, title,
       CHAR_LENGTH(description)
         - CHAR_LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count
FROM film;
SELECT SUM(CHAR_LENGTH(description)
         - CHAR_LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_a_count
FROM film;
-- Q.3
SELECT film_id, title,
       CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count,
       CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'e', '')) AS e_count,
       CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'i', '')) AS i_count,
       CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'o', '')) AS o_count,
       CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'u', '')) AS u_count
FROM film;
SELECT SUM(CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_a,
       SUM(CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'e', ''))) AS total_e,
       SUM(CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'i', ''))) AS total_i,
       SUM(CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'o', ''))) AS total_o,
       SUM(CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'u', ''))) AS total_u
FROM film;

-- Q.4
SELECT c.customer_id, c.first_name, c.last_name,
       DATE_FORMAT(p.payment_date, '%Y-%m') AS pay_month,
       COUNT(*) AS payment_count,
       SUM(p.amount) AS total_amount
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, pay_month
ORDER BY c.customer_id, pay_month;
SELECT c.customer_id, c.first_name, c.last_name,
       YEAR(p.payment_date) AS pay_year,
       COUNT(*) AS payment_count,
       SUM(p.amount) AS total_amount
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, pay_year
ORDER BY c.customer_id, pay_year;
SELECT c.customer_id, c.first_name, c.last_name,
       YEARWEEK(p.payment_date, 3) AS pay_week,
       COUNT(*) AS payment_count,
       SUM(p.amount) AS total_amount
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, pay_week
ORDER BY c.customer_id, pay_week;

-- Q.5
SELECT YEAR('2024-01-01') AS given_year,
       IF((YEAR('2024-01-01') % 4 = 0 AND YEAR('2024-01-01') % 100 <> 0)
          OR YEAR('2024-01-01') % 400 = 0,
          'Leap year', 'Not a leap year') AS result;

-- Q.6
SELECT CURDATE() AS today,
       DATEDIFF(CONCAT(YEAR(CURDATE()), '-12-31'), CURDATE()) AS days_remaining;

-- Q.7
SELECT payment_id, payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment;