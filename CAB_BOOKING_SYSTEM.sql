CREATE DATABASE CAB_BOOKING_SYSTEM;

USE CAB_BOOKING_SYSTEM;

#CREATING THE TABLES
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100),
    SignupDate DATE,
    City VARCHAR(50)
);

CREATE TABLE Drivers (
    DriverID INT PRIMARY KEY,
    Driver_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    LicenseNumber VARCHAR(20),
    JoiningDate DATE,
    City VARCHAR(50)
);

CREATE TABLE Cabs (
    CabID INT PRIMARY KEY,
    DriverID INT,
    CabType VARCHAR(20) CHECK (CabType IN ('Sedan','SUV','Hatchback')),
    RegistrationNumber VARCHAR(20),
    Model VARCHAR(50),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID)
);

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    CustomerID INT,
    DriverID INT,
    CabID INT,
    BookingDate DATE,
    BookingTime TIME,
    PickupLocation VARCHAR(100),
    DropoffLocation VARCHAR(100),
    Booking_Status VARCHAR(20) CHECK (Booking_Status IN ('Completed','Cancelled','Ongoing')),
    Fare DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),
    FOREIGN KEY (CabID) REFERENCES Cabs(CabID)
);

CREATE TABLE TripDetails (
    TripID INT PRIMARY KEY,
    BookingID INT,
    TripStartTime DATETIME,
    TripEndTime DATETIME,
    Distance DECIMAL(6,2),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);

CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    BookingID INT,
    CustomerID INT,
    DriverRating DECIMAL(2,1),
    Comments VARCHAR(255),
    CancellationReason VARCHAR(100),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Customers (12 total)
INSERT INTO Customers (CustomerID, Customer_Name, Phone, Email, SignupDate, City) VALUES
(101, 'Rohan Mehta','9876543210','rohan@mail.com','2024-01-15','Mumbai'),
(102, 'Sneha Iyer','9876543211','sneha@mail.com','2024-02-10','Mumbai'),
(103, 'Arjun Verma','9876543212','arjun@mail.com','2024-01-20','Pune'),
(104, 'Priya Nair','9876543213','priya@mail.com','2024-03-05','Mumbai'),
(105, 'Karan Shah','9876543214','karan@mail.com','2024-02-25','Pune'),
(106, 'Divya Reddy','9876543215','divya@mail.com','2024-04-01','Mumbai'),
(107, 'Aman Gupta','9876543216','aman@mail.com','2024-01-30','Pune'),
(108, 'Neha Joshi','9876543217','neha@mail.com','2024-03-18','Mumbai'),
(109, 'Vivek Kulkarni','9876543218','vivek@mail.com','2024-04-10','Pune'),
(110, 'Pooja Desai','9876543219','pooja@mail.com','2024-04-15','Mumbai'),
(111, 'Rahul Bhatt','9876543220','rahul@mail.com','2024-05-01','Pune'),
(112, 'Ananya Rao','9876543221','ananya@mail.com','2024-05-05','Mumbai');

-- Drivers (8 total, includes a low-rated driver)
INSERT INTO Drivers (DriverID, Driver_Name, Phone, LicenseNumber, JoiningDate, City) VALUES
(1001, 'Suresh Patil','8765432101','MH-LIC-101','2023-06-01','Mumbai'),
(1002, 'Ramesh Yadav','8765432102','MH-LIC-102','2023-07-15','Mumbai'),
(1003, 'Vikas Kumar','8765432103','MH-LIC-103','2023-05-20','Pune'),
(1004, 'Sanjay Singh','8765432104','MH-LIC-104','2023-08-10','Mumbai'),
(1005, 'Manoj Tiwari','8765432105','MH-LIC-105','2023-09-05','Pune'),
(1006, 'Irfan Khan','8765432106','MH-LIC-106','2023-10-01','Mumbai'),
(1007, 'Deepak Rane','8765432107','MH-LIC-107','2023-11-12','Pune'),
(1008, 'Ashok Bhosale','8765432108','MH-LIC-108','2023-12-20','Mumbai');

-- Cabs
INSERT INTO Cabs (CabID, DriverID, CabType, RegistrationNumber, Model) VALUES
(10001, 1001,'Sedan','MH12AB1234','Honda City'),
(10002, 1002,'SUV','MH12AB1235','Hyundai Creta'),
(10003, 1003,'Sedan','MH14AB1236','Maruti Ciaz'),
(10004, 1004,'SUV','MH12AB1237','Toyota Innova'),
(10005, 1005,'Sedan','MH14AB1238','Honda Amaze'),
(10006, 1006,'Sedan','MH12AB1239','Maruti Dzire'),
(10007, 1007,'SUV','MH14AB1240','Mahindra XUV500'),
(10008, 1008,'Sedan','MH12AB1241','Hyundai Verna');

-- Bookings (28 total, spanning May–July 2024)
INSERT INTO Bookings (BookingID, CustomerID, DriverID, CabID, BookingDate, BookingTime, PickupLocation, DropoffLocation, Booking_Status, Fare) VALUES
(1,101,1001,10001,'2024-05-01','08:00:00','Andheri','Bandra','Completed',250.00),
(2,101,1002,10002,'2024-05-03','09:30:00','Andheri','Powai','Completed',300.00),
(3,101,1001,10001,'2024-05-06','18:00:00','Bandra','Andheri','Cancelled',0.00),
(4,102,1003,10003,'2024-05-02','07:45:00','Kothrud','Hinjewadi','Completed',180.00),
(5,102,1003,10003,'2024-05-09','17:20:00','Kothrud','Hinjewadi','Cancelled',0.00),
(6,103,1004,10004,'2024-05-04','10:00:00','Wakad','Shivaji Nagar','Completed',220.00),
(7,103,1002,10002,'2024-05-11','19:00:00','Andheri','Powai','Completed',310.00),
(8,104,1001,10001,'2024-05-05','06:30:00','Bandra','Andheri','Completed',240.00),
(9,104,1001,10001,'2024-05-12','06:45:00','Bandra','Andheri','Cancelled',0.00),
(10,105,1005,10005,'2024-05-07','21:00:00','Kothrud','Hinjewadi','Completed',190.00),
(11,106,1004,10004,'2024-05-08','12:00:00','Wakad','Shivaji Nagar','Completed',230.00),
(12,106,1004,10004,'2024-05-15','12:10:00','Wakad','Shivaji Nagar','Cancelled',0.00),
(13,107,1005,10005,'2024-05-10','14:00:00','Kothrud','Hinjewadi','Completed',200.00),
(14,108,1002,10002,'2024-05-13','16:00:00','Andheri','Powai','Completed',320.00),
(15,101,1006,10006,'2024-06-01','08:15:00','Andheri','Bandra','Completed',260.00),
(16,109,1006,10006,'2024-06-03','09:00:00','Wakad','Hinjewadi','Completed',210.00),
(17,109,1006,10006,'2024-06-10','09:30:00','Wakad','Hinjewadi','Cancelled',0.00),
(18,110,1007,10007,'2024-06-05','11:00:00','Andheri','Powai','Completed',330.00),
(19,110,1007,10007,'2024-06-12','11:30:00','Andheri','Powai','Completed',340.00),
(20,111,1008,10008,'2024-06-07','13:00:00','Bandra','Andheri','Completed',245.00),
(21,111,1006,10006,'2024-06-14','13:30:00','Bandra','Andheri','Cancelled',0.00),
(22,112,1003,10003,'2024-06-09','15:00:00','Kothrud','Hinjewadi','Completed',195.00),
(23,101,1006,10006,'2024-06-20','17:00:00','Andheri','Bandra','Cancelled',0.00),
(24,102,1008,10008,'2024-07-01','08:30:00','Andheri','Powai','Completed',300.00),
(25,105,1005,10005,'2024-07-03','10:15:00','Kothrud','Hinjewadi','Completed',205.00),
(26,107,1007,10007,'2024-07-08','12:45:00','Andheri','Powai','Completed',335.00),
(27,109,1006,10006,'2024-07-12','14:20:00','Wakad','Hinjewadi','Completed',215.00),
(28,104,1001,10001,'2024-07-20','16:00:00','Bandra','Andheri','Completed',250.00);

-- TripDetails (for all completed bookings)
INSERT INTO TripDetails (TripID, BookingID, TripStartTime, TripEndTime, Distance) VALUES
(1,1,'2024-05-01 08:05:00','2024-05-01 08:35:00',12.5),
(2,2,'2024-05-03 09:40:00','2024-05-03 10:20:00',18.0),
(4,4,'2024-05-02 07:50:00','2024-05-02 08:40:00',25.0),
(6,6,'2024-05-04 10:10:00','2024-05-04 10:45:00',15.0),
(7,7,'2024-05-11 19:10:00','2024-05-11 19:50:00',19.0),
(8,8,'2024-05-05 06:35:00','2024-05-05 07:00:00',11.0),
(10,10,'2024-05-07 21:05:00','2024-05-07 21:40:00',14.0),
(11,11,'2024-05-08 12:05:00','2024-05-08 12:35:00',13.5),
(13,13,'2024-05-10 14:05:00','2024-05-10 14:50:00',22.0),
(14,14,'2024-05-13 16:05:00','2024-05-13 16:45:00',20.0),
(15,15,'2024-06-01 08:20:00','2024-06-01 08:50:00',13.0),
(16,16,'2024-06-03 09:05:00','2024-06-03 09:40:00',16.5),
(18,18,'2024-06-05 11:05:00','2024-06-05 11:55:00',24.0),
(19,19,'2024-06-12 11:35:00','2024-06-12 12:25:00',26.0),
(20,20,'2024-06-07 13:05:00','2024-06-07 13:30:00',12.0),
(22,22,'2024-06-09 15:10:00','2024-06-09 15:55:00',17.0),
(24,24,'2024-07-01 08:35:00','2024-07-01 09:20:00',19.5),
(25,25,'2024-07-03 10:20:00','2024-07-03 10:55:00',15.5),
(26,26,'2024-07-08 12:50:00','2024-07-08 13:40:00',23.0),
(27,27,'2024-07-12 14:25:00','2024-07-12 15:00:00',16.0),
(28,28,'2024-07-20 16:05:00','2024-07-20 16:35:00',12.5);

-- Feedback (ratings for completed, reasons for cancelled)
-- Note: Driver 6 (Irfan Khan) has consistently low ratings -> avg below 3.0
INSERT INTO Feedback (FeedbackID, BookingID, CustomerID, DriverRating, Comments, CancellationReason) VALUES
(1,1,101,4.5,'Smooth ride',NULL),
(2,2,101,4.0,'Good experience',NULL),
(3,3,101,NULL,'Cancelled by customer','Driver took too long to arrive'),
(4,4,102,4.0,'Good driver',NULL),
(5,5,102,NULL,'Cancelled by customer','Found cab too late'),
(6,6,103,3.8,'Average trip',NULL),
(7,7,103,3.8,'Decent ride',NULL),
(8,8,104,4.0,'Comfortable',NULL),
(9,9,104,NULL,'Cancelled by driver','Driver unavailable'),
(10,10,105,4.2,'Comfortable',NULL),
(11,11,106,3.0,'Okay ride',NULL),
(12,12,106,NULL,'Cancelled by customer','Change of plans'),
(13,13,107,4.9,'Best ride so far',NULL),
(14,14,108,3.5,'Fine, nothing special',NULL),
(15,15,101,2.0,'Rude and rash driving',NULL),
(16,16,109,2.5,'Took a longer route',NULL),
(17,17,109,NULL,'Cancelled by driver','Driver cancelled trip'),
(18,18,110,4.6,'Excellent service',NULL),
(19,19,110,4.7,'Very professional',NULL),
(20,20,111,3.9,'Smooth and on time',NULL),
(21,21,111,NULL,'Cancelled by customer','Surge pricing too high'),
(22,22,112,4.3,'Great driver',NULL),
(23,23,101,NULL,'Cancelled by customer','Driver took too long to arrive'),
(24,24,102,4.1,'Good ride',NULL),
(25,25,105,4.5,'Very comfortable',NULL),
(26,26,107,4.4,'Smooth ride',NULL),
(27,27,109,2.8,'Rough driving again',NULL),
(28,28,104,4.2,'Pleasant trip',NULL);

Select * From Customers;
Select * From Drivers;
Select * From Cabs;
Select * From Bookings;
Select * From Tripdetails;
Select * From Feedback;

#1st Question : Identify customers who have completed the most bookings. What insights can you draw about their behavior? 
SELECT C.CustomerID, C.Customer_Name, COUNT(*) AS TotalBookings
FROM Bookings B
JOIN Customers C ON B.CustomerID = C.CustomerID
GROUP BY C.CustomerID, C.Customer_Name
ORDER BY TotalBookings DESC;
#Insights : Rohan Mehta has the most bookings — 5 followed by Sneha Iyer, Priya Nair, Vivek Kulkarni. We should give them Additional discount on longer trips which would make them use the app more often as they are our loyal consumers. 

#2nd Question : Find customers who have canceled more than 30% of their total bookings. What could be the reason for frequent cancellations? 
SELECT CustomerID,
       COUNT(*) AS TotalBookings,
       SUM(CASE WHEN Booking_Status='Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
       (SUM(CASE WHEN Booking_Status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*))*100 AS CancelRate
FROM Bookings
GROUP BY CustomerID
HAVING CancelRate > 30;
#Insights : Likely causes from feedback: drivers arriving late, cabs found too late, or customer plan changes — a mix of supply-side and demand-side issues.

#3rd Question : Determine the busiest day of the week for bookings. How can the company optimize cab availability on peak days?
SELECT DAYNAME(BookingDate) AS Day, COUNT(*) AS TotalBookings
FROM Bookings
GROUP BY Day
ORDER BY TotalBookings DESC;
#Insights: Wednesday and Monday is busiest with 6 bookings, followed by a Friday with 5 Bookings. The company could pre-position more cabs and offer driver incentives on Wednesdays.

#4th Question : Identify drivers who have received an average rating below 3.0 in the past three months. What strategies can be implemented to improve their performance? 
SELECT D.DriverID, D.Driver_Name, AVG(F.DriverRating) AS AvgRating
FROM Drivers D
JOIN Bookings B ON D.DriverID = B.DriverID
JOIN Feedback F ON B.BookingID = F.BookingID
WHERE F.DriverRating IS NOT NULL
GROUP BY D.DriverID, D.Driver_Name
HAVING AvgRating < 3.0;
#Insights :  Irfan Khan is the lowest at 2.4. He should still be flagged for monitoring and to get Customer Feedback about him.

#5th Question : Find the top 5 drivers who have completed the longest trips in terms of distance. What does this say about their working patterns? 
SELECT D.DriverID, D.Driver_Name, T.Distance, B.BookingID
FROM TripDetails T
JOIN Bookings B ON T.BookingID = B.BookingID
JOIN Drivers D ON B.DriverID = D.DriverID
ORDER BY T.Distance DESC
LIMIT 5;
#Insights : Deepak Rane dominates long-distance trips on the Andheri–Powai corridor, indicating a consistent long-haul working pattern.

#6th Question : Identify drivers with a high percentage of canceled trips. Could this indicate driver unreliability? 
SELECT D.DriverID, D.Driver_Name,
       COUNT(*) AS TotalTrips,
       SUM(CASE WHEN B.Booking_Status='Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
       (SUM(CASE WHEN B.Booking_Status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*))*100 AS CancelRate
FROM Bookings B
JOIN Drivers D ON B.DriverID = D.DriverID
GROUP BY D.DriverID, D.Driver_Name
ORDER BY CancelRate DESC;
#Insight: Irfan Khan has the highest cancellation rate at 40% (2 of 5 trips), reinforcing the reliability concern already flagged by his low ratings. Vikas Kumar and Sanjay Singh are next at 33.3%.

#7th Question : Calculate the total revenue generated by completed bookings in the last 6 months. How has the revenue trend changed over time?  
SELECT SUM(Fare) AS TotalRevenue
FROM Bookings
WHERE Booking_Status = 'Completed'
  AND BookingDate >= DATE_SUB((SELECT MAX(BookingDate) FROM Bookings), INTERVAL 6 MONTH);
  
SELECT 
    DATE_FORMAT(Bookingdate, '%Y-%m') AS month,
    SUM(fare) AS monthly_revenue
FROM bookings
WHERE booking_status = 'Completed'
  AND Bookingdate >= DATE_SUB((SELECT MAX(BookingDate) FROM Bookings), INTERVAL 6 MONTH)
GROUP BY DATE_FORMAT(Bookingdate, '%Y-%m')
ORDER BY month;
#Insights : Total completed revenue = ₹6,395 across 21 completed trips, with a clear upward trend from May (₹2,440) → June (₹1,640) → July (₹1,305 in partial data), reflecting growing repeat usage from customers like Rohan, Karan, and Vivek.  

#8th Question : Identify the top 3 most frequently traveled routes based on PickupLocation and DropoffLocation. Should the company allocate more cabs to these routes?
SELECT PickupLocation, DropoffLocation, COUNT(*) AS Frequency
FROM Bookings
GROUP BY PickupLocation, DropoffLocation
ORDER BY Frequency DESC
LIMIT 3;
#Insights : Andheri → Powai — 7 trips ,Kothrud → Hinjewadi — 6 trips, Bandra → Andheri — 6 trips. The company should allocate more cabs to the Andheri_powai IT-corridor route, as it's the clear leader.

#9th Question : Determine if higher-rated drivers tend to complete more trips and earn higher fares. Is there a direct correlation between driver ratings and earnings? 
SELECT D.DriverID, D.Driver_Name,
       AVG(F.DriverRating) AS AvgRating,
       SUM(CASE WHEN B.Booking_Status='Completed' THEN B.Fare ELSE 0 END) AS TotalEarnings
FROM Drivers D
JOIN Bookings B ON D.DriverID = B.DriverID
LEFT JOIN Feedback F ON B.BookingID = F.BookingID
GROUP BY D.DriverID, D.Driver_Name
ORDER BY AvgRating DESC;
#Insights : No strong positive correlation here — Irfan Khan earns the most ₹685 despite a Lower rating, while Vikas Kumar earns ₹315 With a rating of 4.15. This implies trip volume/route length drives earnings more than rating does, in this sample.

#10th Question : Analyze the average waiting time (difference between booking time and trip start time) for different pickup locations. How can this be optimized to reduce delays? 
SELECT B.PickupLocation,
       AVG(TIMESTAMPDIFF(MINUTE, TIMESTAMP(B.BookingDate, B.BookingTime), T.TripStartTime)) AS AvgWaitMinutes
FROM Bookings B
JOIN TripDetails T ON B.BookingID = T.BookingID
GROUP BY B.PickupLocation
ORDER BY AvgWaitMinutes DESC;
#Insights : Andheri and Wakad show the highest wait times — likely due to traffic congestion or fewer cabs stationed there; the company could pre-stage cabs in these zones during peak hours.

#11th Question : Identify the most common reasons for trip cancellations from customer feedback. What actions can be taken to reduce cancellations? 
SELECT CancellationReason, COUNT(*) AS Frequency
FROM Feedback
WHERE CancellationReason IS NOT NULL
GROUP BY CancellationReason
ORDER BY Frequency DESC;
#Insights : Only "Driver took too long to arrive" appear twice after that Each reason appears once "Found cab too late," "Driver unavailable," "Change of plans", but 3 of 4 are driver/availability-related, not customer-initiated — pointing to a supply-side fix for example more drivers during peak windows as the priority.

#12th Question : Find out whether shorter trips (low-distance) contribute significantly to revenue. Should the company encourage more short-distance rides? 
SELECT
  SUM(CASE WHEN T.Distance < 15 THEN B.Fare ELSE 0 END) AS ShortTripRevenue,
  SUM(B.Fare) AS TotalRevenue,
  (SUM(CASE WHEN T.Distance < 15 THEN B.Fare ELSE 0 END)/SUM(B.Fare))*100 AS PctOfRevenue
FROM Bookings B
JOIN TripDetails T ON B.BookingID = T.BookingID
WHERE B.Booking_Status='Completed';
#Insights : Short trips (<15 km) generated ₹5325 Which is ≈31.26% of completed revenue. That's a meaningful chunk — short-distance rides are worth continuing to support, perhaps with a quick-ride discount to boost volume further.

#13th Question : Compare the revenue generated from 'Sedan' and 'SUV' cabs. Should the company invest more in a particular vehicle type? 
SELECT C.CabType, SUM(B.Fare) AS Revenue
FROM Bookings B
JOIN Cabs C ON B.CabID = C.CabID
WHERE B.Booking_Status='Completed'
GROUP BY C.CabType;
#Insights : SUV: ₹2385 vs Sedan: ₹2940. Sedan generate ~23% more revenue Than SUV — suggesting the company should consider investing in more Sedan, since each trip commands a higher fare.

#14th Question : Predict which customers are likely to stop using the service based on their last booking date and frequency of rides. How can customer retention be improved?
SELECT C.CustomerID, C.Customer_Name,
       MAX(B.BookingDate) AS LastBooking,
       COUNT(*) AS TotalBookings
FROM Bookings B
JOIN Customers C ON B.CustomerID = C.CustomerID
GROUP BY C.CustomerID, C.Customer_Name
ORDER BY LastBooking ASC, TotalBookings ASC;
#Insights :  Ananya Rao has only 1 booking and haven't returned since June — She has the highest churn risk. Arjun Verma (2 booking, last in May) is borderline. These customers should get re-engagement nudges (discount on next ride).

#15th Question : Analyze whether weekend bookings differ significantly from weekday bookings. Should the company introduce dynamic pricing based on demand? 
SELECT
  CASE WHEN DAYOFWEEK(BookingDate) IN (1,7) THEN 'Weekend' ELSE 'Weekday' END AS DayType,
  COUNT(*) AS TotalBookings,
  AVG(CASE WHEN Booking_Status='Completed' THEN Fare END) AS AvgFare
FROM Bookings
GROUP BY DayType;
#Insights : Weekday rides are More in count and earn a ~7.6% higher average fare, hinting that demand-based/dynamic pricing on weekdays could be profitable.
