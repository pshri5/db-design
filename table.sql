-- Theatre Table
CREATE TABLE Theatre (
    Theatre_ID INT AUTO_INCREMENT PRIMARY KEY,
    Theatre_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Contact_Number VARCHAR(15)
);

-- Movie Table
CREATE TABLE Movie (
    Movie_ID INT AUTO_INCREMENT PRIMARY KEY,
    Movie_Name VARCHAR(100) NOT NULL,
    Duration_Minutes INT NOT NULL,
    Genre VARCHAR(50) NOT NULL,
    Language VARCHAR(30) NOT NULL,
    Release_Date DATE NOT NULL
);

-- Screen Table
CREATE TABLE Screen (
    Screen_ID INT AUTO_INCREMENT PRIMARY KEY,
    Theatre_ID INT NOT NULL,
    Screen_Name VARCHAR(50) NOT NULL,
    Capacity INT NOT NULL,
    Screen_Type VARCHAR(20) NOT NULL,
    FOREIGN KEY (Theatre_ID) REFERENCES Theatre(Theatre_ID)
);

-- Show Table
CREATE TABLE `Show` (
    Show_ID INT AUTO_INCREMENT PRIMARY KEY,
    Screen_ID INT NOT NULL,
    Movie_ID INT NOT NULL,
    Show_Date DATE NOT NULL,
    Show_Time TIME NOT NULL,
    Available_Seats INT NOT NULL,
    FOREIGN KEY (Screen_ID) REFERENCES Screen(Screen_ID),
    FOREIGN KEY (Movie_ID) REFERENCES Movie(Movie_ID)
);

-- User Table
CREATE TABLE User (
    User_ID INT AUTO_INCREMENT PRIMARY KEY,
    User_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone_Number VARCHAR(15) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
);

-- Booking Table
CREATE TABLE Booking (
    Booking_ID INT AUTO_INCREMENT PRIMARY KEY,
    Show_ID INT NOT NULL,
    User_ID INT NOT NULL,
    Booking_Date DATETIME NOT NULL,
    Seat_Count INT NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Show_ID) REFERENCES `Show`(Show_ID),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID)
);

