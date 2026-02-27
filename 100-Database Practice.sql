--1. List all customers.
select * from customer
-- 2. Show all film titles
select * from film
select title from film
-- 3. Display the first and last names of all staff members
select * from staff
select first_name, last_name  from staff
-- concate
select first_name ||' '||last_name as full_name from staff

-- 4.Find all films with a rental rate greater than $2.00.
select title,rental_rate from film where rental_rate>2.00

-- 5. Show all customers from the city 'Chicago [joins]
select * from address
select * from customer
select district from address where district='California'

select customer.first_name, address.district 
from customer 
inner join address 
on customer.address_id = address.address_id 
where district='California'

select c.first_name, a.district 
from customer as c
inner join address as a
on c.address_id = a.address_id 
where district='Chiba'

-- 6. List all films released in 2006.
select title , release_year from film where release_year=2006

-- 7. Display the names of customers with active rentals. [join]
select * from rental
select * from customer

select first_name,activebool from customer where activebool=false 

select distinct
c.first_name,
c.last_name,
r.return_date 
from customer  c
inner join rental r
on c.customer_id = r.customer_id
where r.return_date IS NULL


-- 8. Sort all customers by their last name.
select last_name from customer order by last_name 
-- 9. Find the top 5 most expensive films.
select title, rental_rate from film order by rental_rate desc limit 10

-- 10. Show the email addresses of customers with first name 'Mary'.
select * from customer
select first_name, email from customer where first_name='Mary'

-- 11. Count how many films are available
select count(*) from film

-- 12. List all distinct ratings of films.
select distinct rating from film

-- 13. Show the title and rental duration of each film
select title,rental_duration from film order by rental_duration

-- 14. Find the customer who rented the most films (just ID).

SELECT
  c.customer_id,
  c.first_name,
  c.last_name,
  COUNT(*) AS total_rentals
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_rentals DESC
LIMIT 1;

-- 15. Display all payment amounts greater than $5.
select amount from payment where amount >5 order by amount

-- 16. Find all films that are longer than 120 minutes. 
select title, length from film where length<120

-- 17. List all stores in the database.
select store_id from store

SELECT s.store_id, a.address
FROM store s
JOIN address a ON s.address_id = a.address_id;

-- 18. Show the full name of all customers in uppercase.
SELECT UPPER(first_name || ' ' || last_name) AS full_name_uppercase
FROM customer;

-- 19. Show the 10 most recent rental dates.
SELECT rental_date
FROM rental
ORDER BY rental_date DESC
LIMIT 10;

-- 20. Find customers who haven’t rented anything yet.

SELECT customer_id, first_name, last_name
FROM customer
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM rental
);


SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;



-- 21. List each customer and the number of rentals they made.

select * from customer
select * from rental

select customer_id, count(*) from rental group by customer_id order by count(*)

select c.customer_id, c.first_name, count(r.rental_id) as rental_count from customer c
inner join rental r on c.customer_id = r.customer_id 
group by c.customer_id
order by rental_count


-- 22. Show each film and how many times it was rented.
select * from film
select * from rental
select * from inventory
select i.film_id, f.title, count(i.film_id) as total_rented from inventory i
join film f  on i.film_id= f.film_id
join rental r on i.inventory_id=r.inventory_id
group by i.film_id,f.title
order by total_rented DESC

-- 23. Show the total revenue generated per customer.
select * from customer
select customer_id, sum(amount) as total_revenue from payment group by customer_id order by total_revenue desc

select p.customer_id, c.first_name ||' '||c.last_name as full_name, sum(p.amount) as total_revenue from payment p 
join customer c  on p.customer_id=c.customer_id 
group by p.customer_id, full_name
order by total_revenue desc
-- 24. Find the average payment amount per customer.
select * from payment

select customer_id, avg(amount) as avg_amount
from payment 
group by customer_id
order by avg_amount
-- 25. Show the number of customers in each city. 
select * from customers

select  c.city_id, c.city, count(cus.customer_id) as no_customer from customer cus 
join address a on cus.address_id = a.address_id 
join city c on c.city_id=a.city_id
group by c.city_id, c.city
order by no_customer 

-- 26. Display the top 10 films by revenue.
select f.film_id,f.title, sum(p.amount) as revenue from film f
join inventory i on f.film_id=i.film_id
join rental r on  i.inventory_id =r.inventory_id 
join payment p on r.rental_id = p.rental_id
group by f.film_id,f.title
order by revenue desc limit 10

-- 27. List all customers and the titles they’ve rented.

select c.customer_id,c.first_name, f.title from customer c
join rental r on  c.customer_id =r.customer_id
join inventory i on r.inventory_id=i.inventory_id
join film f on f.film_id=i.film_id

-- 28. Show the rental count by film category.

SELECT 
    c.name AS category,
    COUNT(r.rental_id) AS rental_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON f.film_id = fc.film_id
JOIN inventory i ON i.film_id = f.film_id
JOIN rental r ON r.inventory_id = i.inventory_id
GROUP BY c.name
ORDER BY rental_count DESC;


-- 29. Display each category and the average film length.
select c.name, avg(f.length) as length from category c
join film_category fc on c.category_id = fc.category_id
join film f on f.film_id=fc.film_id
group by c.name 
order by length desc
-- 30. Find customers who rented more than 20 times.
select c.customer_id, c.first_name, count(r.rental_id) as total_rental_per_user from
customer c join rental r on c.customer_id=r.customer_id
group by c.customer_id, c.first_name
having count(r.rental_id)>20
order by total_rental_per_user desc 
-- 31. Show the staff member who processed the most rentals.
select s.staff_id,s.first_name, count(r.rental_id) as most_rentals from staff s
join rental r on s.staff_id =r.staff_id
group by s.staff_id,s.first_name
order by most_rentals desc limit 1
-- 32. List customers who rented films from more than 3 different categories.
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    COUNT(DISTINCT fc.category_id) AS categories_rented
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT fc.category_id) > 3
ORDER BY categories_rented DESC;


-- 33. Find the film that was rented the most.
select f.film_id, f.title, count(r. rental_id) as total_rented from film f join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id=r.inventory_id
group by  f.film_id, f.title
order by total_rented desc limit 1
-- 34. List customers who rented the same film more than once.
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    f.film_id,
    f.title,
    COUNT(*) AS times_rented
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY c.customer_id, f.film_id, c.first_name, c.last_name, f.title
HAVING COUNT(*) > 1
ORDER BY c.customer_id, times_rented DESC;

-- 35. Show the total payments received by each staff member.
SELECT 
    s.staff_id,
    s.first_name || ' ' || s.last_name AS staff_name,
    SUM(p.amount) AS total_payments
FROM staff s
JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY total_payments DESC;

-- 36. Count how many rentals each month.
SELECT 
    TO_CHAR(rental_date, 'YYYY-MM') AS rental_month,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY rental_month
ORDER BY rental_month;

-- 37. List films that have never been rented.
SELECT 
    f.film_id,
    f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;

-- 38. Show customers who rented a film on their birthday (use fake birthday logic).
-- Assumptions:
-- Let's say the customer's birthday is stored as the day and month of their create_date (just for fake logic).

-- We want to compare the rental_date with this fake birthday (same day and month, any year).
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    r.rental_date
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE 
    EXTRACT(DAY FROM c.create_date) = EXTRACT(DAY FROM r.rental_date)
    AND EXTRACT(MONTH FROM c.create_date) = EXTRACT(MONTH FROM r.rental_date)
ORDER BY c.customer_id, r.rental_date;

-- 39. Find films that are both in 'Comedy' and 'Action' categories.
SELECT 
    f.film_id,
    f.title
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name IN ('Comedy', 'Action')
GROUP BY f.film_id, f.title
HAVING COUNT(DISTINCT c.name) = 2;

-- 40. List top 5 customers who paid the most overall.
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    SUM(p.amount) AS total_paid
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_paid DESC
LIMIT 5;






