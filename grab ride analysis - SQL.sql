use sampledb;

## 1. LIST ALL COMPLETED RIDES

select count(*)
from grab_analysis
where Booking_Status = 'Completed';
----------------------------------------------------------------------------------------------------

## 2. SHOW ALL RIDES BOOKED WITH "UPI PAYMENT"

select * 
from grab_analysis
where Payment_Method = 'UPI';

---------------------------------------------------------------------------------------------
## 3.FIND ALL RIDES WHERE THE "VEHICLE TYPE" WAS "AUTO"

select * 
from grab_analysis
where Vehicle_Type='Auto';
-------------------------------------------------------------------------------------------------

## 4.FIND THE TOTAL NUMBER OF RIDES BOOKED BY EACH "VEHICLE TYPE"

select Vehicle_Type,
count(*) as total_rides
from grab_analysis
group by Vehicle_Type;
-------------------------------------------------------------------------------------------------

## 5.CALCULATE THE "AVERAGE BOOKING VALUE" FOR COMPLETED RIDES

select avg(Booking_value) as avg_booking_value
from grab_analysis
where Booking_Status = 'Completed';
-----------------------------------------------------------------------------------------------------

## 6.FIND THE "MAXIMUM RIDE DISTANCE" TRAVELLED

select max(avg_CTAT) as max_distance
from grab_analysis;
--------------------------------------------------------------------------------------------------------

## 7.GET THE TOP 5 CUSTOMERS WHO SPEND THE MOST ON BOOKINGS

select Customer_ID,
sum(Booking_value) as total_spent
from grab_analysis
where Booking_Status = 'Completed'
group by Customer_ID
order by total_spent desc
limit 5;
--------------------------------------------------------------------------------------------------------

## 8.SHOW THE "MOST COMMOM REASON" FOR CUSTOMER CANCELLATION

select Reason_for_cancelling_by_customer,
count(*) as reason_count
from grab_analysis
where Reason_for_cancelling_by_customer is not null
group by Reason_for_cancelling_by_customer
order by reason_count desc
limit 1;
-------------------------------------------------------------------------------------------------------

## 9.FIND THE DRIVER RATING Vs CUSTOMER RATING DIFFERENCE FOR EACH RIDE

select Booking_ID, Driver_Ratings, Customer_Rating,
(Driver_Ratings-Customer_Rating) as rating_difference
from grab_analysis;

## 10.FIND THE "BUSIEST PICKUP LOCATION"

select Pickup_Location,
count(*) as total_rides
from grab_analysis
group by Pickup_Location
order by total_rides desc
limit 1;
