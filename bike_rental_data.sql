-- Insert Sample Customers
INSERT INTO Customers (first_name, last_name, phone, email, registered_date) VALUES
('John', 'Doe', '9876543210', 'john@example.com', '2025-01-05'),
('Jane', 'Smith', '9876543211', 'jane@example.com', '2025-02-12'),
('Mike', 'Brown', '9876543212', 'mike@example.com', '2025-03-15');

-- Insert Sample Bikes
INSERT INTO Bikes (model, category, hourly_rate, status) VALUES
('Yamaha MT-15', 'Sports', 150.00, 'Available'),
('Honda Activa', 'Scooter', 80.00, 'Available'),
('Royal Enfield Classic', 'Cruiser', 200.00, 'Available');

-- Insert Sample Rentals
INSERT INTO Rentals (customer_id, bike_id, rental_start, rental_end, total_amount) VALUES
(1, 1, '2025-07-01 10:00:00', '2025-07-01 14:00:00', 600.00),
(2, 2, '2025-07-02 09:00:00', '2025-07-02 11:00:00', 160.00);

-- Insert Sample Payments
INSERT INTO Payments (rental_id, payment_date, amount, payment_method) VALUES
(1, '2025-07-01', 600.00, 'UPI'),
(2, '2025-07-02', 160.00, 'Credit Card');
