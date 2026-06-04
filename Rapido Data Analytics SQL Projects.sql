CREATE DATABASE Rapido;

Use Rapido;

LOAD DATA LOCAL INFILE 'C:/Users/mehbu_ve1m2un/Desktop/Rapido.csv'
INTO TABLE Bookings
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM Bookings LIMIT 5;

-- 1. Retrieve all successful bookings:

CREATE VIEW Successfull_Bookings AS
SELECT * FROM Bookings
WHERE Booking_Status= 'success'

SELECT * FROM Successfull_Bookings;


-- 2. Find the average ride distance for each vehicle type:

CREATE VIEW average_ride_distance_for_each_vehicle As
SELECT Vehicle_Type , AVG(Ride_Distance) AS Avg_Distance
From Bookings
GROUP BY Vehicle_Type;

SELECT * FROM average_ride_distance_for_each_vehicle;

-- Get the total number of cancelled rides by customers:

CREATE VIEW Cancelled_rides AS
SELECT COUNT(*) FROM Bookings
WHERE Booking_Status = 'cancelled by Customer';

SELECT * FROM Cancelled_rides;

-- #4. List the top 5 customers who booked the highest number of rides:
Create View Top_5_Customers As
SELECT Customer_ID, COUNT(Booking_ID) as total_rides
FROM Bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC LIMIT 5;

SELECT * FROM Top_5_Customers;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:

SELECT COUNT(*) FROM Bookings
WHERE cancelled_Rides_by_Driver = 'Personal & car related issue';


#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
SELECT 
MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
FROM Bookings WHERE Vehicle_Type = 'Prime Sedan'; 

SELECT * FROM Max_Min_Driver_Rating;

-- 7. Retrieve all rides where payment was made using UPI:
Create VIEW upi_payment AS 
SELECT * FROM Bookings
WHERE Payment_Method = 'UPI'

SELECT * FROM upi_payment;

-- 8. Find the average customer rating per vehicle type:
CREATE VIEW Avg_Customer_Rating AS 
SELECT Vehicle_Type, 
AVG (Customer_Rating) as Avg_Customer_Rating
FROM Bookings
GROUP BY Vehicle_Type;

SELECT * FROM Avg_Customer_Rating;

-- #9. Calculate the total booking value of rides completed successfully:
SELECT SUM(Booking_Value) as total_successful_ride_value
FROMbookings
WHERE Booking_Status = 'Success';

Create VIEW ride_completed_successful As 
SELECT SUM(Booking_Value) as total_successful_ride_value
FROM Bookings
WHERE Booking_Status = 'Success';

SELECT * from ride_completed_successful;

#10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_Reason As
SELECT Booking_ID, Incomplete_Rides_Reason
FROM Bookings
WHERE Incomplete_Rides = 'Yes';

SELECT * FROM Incomplete_Rides_Reason;