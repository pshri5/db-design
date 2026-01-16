-- Sample data for Theatre
INSERT INTO Theatre (Theatre_Name, Location, Address, Contact_Number)
VALUES 
('PVR Cinemas', 'Koramangala', '80 Feet Road, Koramangala, Bangalore', '+918023456789'),
('INOX', 'Whitefield', 'Phoenix Mall, Whitefield, Bangalore', '+918034567890'),
('Cinepolis', 'Electronic City', 'Forum Mall, EC Phase 1, Bangalore', '+918045678901');

-- Sample data for Movie
INSERT INTO Movie (Movie_Name, Duration_Minutes, Genre, Language, Release_Date)
VALUES 
('Avengers: Endgame', 181, 'Action/Sci-Fi', 'English', '2019-04-26'),
('Bahubali 2', 168, 'Action/Drama', 'Telugu', '2017-04-28'),
('Oppenheimer', 180, 'Biography/Drama', 'English', '2023-07-21'),
('3 Idiots', 170, 'Comedy/Drama', 'Hindi', '2009-12-25');

-- Sample data for Screen
INSERT INTO Screen (Theatre_ID, Screen_Name, Capacity, Screen_Type)
VALUES 
(1, 'Screen 1', 120, 'IMAX'),
(1, 'Screen 2', 100, 'Regular'),
(2, 'Screen 1', 150, 'IMAX'),
(2, 'Screen 2', 120, 'Regular'),
(3, 'Screen 1', 130, 'Regular');

-- Sample data for Show
INSERT INTO `Show` (Screen_ID, Movie_ID, Show_Date, Show_Time, Available_Seats)
VALUES 
(1, 1, '2023-11-20', '10:00:00', 120),
(1, 1, '2023-11-20', '14:00:00', 115),
(1, 1, '2023-11-20', '18:00:00', 120),
(1, 1, '2023-11-21', '10:00:00', 120),
(2, 2, '2023-11-20', '11:00:00', 100),
(2, 2, '2023-11-20', '15:00:00', 95),
(2, 3, '2023-11-20', '19:00:00', 98),
(3, 4, '2023-11-20', '10:30:00', 150),
(3, 4, '2023-11-20', '14:30:00', 140);

-- Sample data for User
INSERT INTO User (User_Name, Email, Phone_Number, Password)
VALUES 
('Rahul Sharma', 'rahul@example.com', '+919876543210', 'hashed_password_1'),
('Priya Singh', 'priya@example.com', '+919876543211', 'hashed_password_2'),
('Amit Kumar', 'amit@example.com', '+919876543212', 'hashed_password_3');

-- Sample data for Booking
INSERT INTO Booking (Show_ID, User_ID, Booking_Date, Seat_Count, Total_Amount)
VALUES 
(1, 1, '2023-11-19 15:30:00', 2, 500.00),
(2, 2, '2023-11-19 16:45:00', 3, 750.00),
(5, 3, '2023-11-19 09:15:00', 4, 1000.00);