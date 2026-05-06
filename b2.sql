	CREATE TABLE Rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard', 500000),
(1, 'Deluxe', 800000),
(1, 'Suite', 1200000),
(2, 'Standard', 400000),
(2, 'Deluxe', 700000),
(3, 'Single', 300000),
(3, 'Double', 450000);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;