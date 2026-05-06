CREATE TABLE Rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT
);

INSERT INTO Rooms (room_name) VALUES
('Standard'),
('Deluxe'),
('Suite'),
('Single'),
('Family');

INSERT INTO Bookings (room_id) VALUES
(1),
(2),
(2),
(3),
(NULL);

SELECT r.id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.id = b.room_id
WHERE b.room_id IS NULL;