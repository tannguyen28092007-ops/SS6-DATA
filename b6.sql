CREATE TABLE Users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

CREATE TABLE Hotels (
    id INT PRIMARY KEY AUTO_INCREMENT,
    star_rating INT
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15,2),
    status VARCHAR(50)
);

INSERT INTO Users (name) VALUES
('An'),
('Binh'),
('Cuong');

INSERT INTO Hotels (star_rating) VALUES
(3),
(4),
(5);

INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
(1, 3, 30000000, 'COMPLETED'),
(1, 3, 25000000, 'COMPLETED'),
(1, 2, 20000000, 'COMPLETED'),
(1, 2, 35000000, 'COMPLETED'),
(2, 3, 60000000, 'COMPLETED'),
(2, 1, 10000000, 'COMPLETED'),
(3, 3, 40000000, 'COMPLETED'),
(3, 3, 15000000, 'COMPLETED'),
(3, 2, -2000000, 'COMPLETED'),
(3, 2, 60000000, 'COMPLETED');

SELECT u.name, h.star_rating, SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b ON u.id = b.user_id
JOIN Hotels h ON b.hotel_id = h.id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.id, u.name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;