CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100),
    total_price DECIMAL(15,2),
    status VARCHAR(50)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Đà Nẵng', 2000000, 'COMPLETED'),
('Đà Nẵng', 3000000, 'COMPLETED'),
('Nha Trang', 1500000, 'COMPLETED'),
('Nha Trang', 1500000, 'COMPLETED'),
('Hà Nội', 0, 'CANCELLED'),
('Hồ Chí Minh', 5000000, 'COMPLETED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;