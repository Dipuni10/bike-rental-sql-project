-- 1. List all customers
SELECT * FROM Customers;

-- 2. Show all available bikes
SELECT * FROM Bikes WHERE status = 'Available';

-- 3. Find total revenue
SELECT SUM(amount) AS total_revenue FROM Payments;

-- 4. Get rental history for a customer
SELECT r.rental_id, b.model, r.rental_start, r.rental_end, r.total_amount
FROM Rentals r
JOIN Bikes b ON r.bike_id = b.bike_id
WHERE r.customer_id = 1;

-- 5. Count rentals per bike
SELECT b.model, COUNT(r.rental_id) AS total_rentals
FROM Rentals r
JOIN Bikes b ON r.bike_id = b.bike_id
GROUP BY b.model;
