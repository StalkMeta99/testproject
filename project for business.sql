-- 1 Counting bookings --
SELECT count(booking_id)
FROM a;

-- 2 Total Booking Revenue --
SELECT SUM(total_amount) as total_revenue 
FROM a;

-- 3 Average per bookings spent --
SELECT AVG(total_amount)
FROM a;

-- 4 Average per night sleep bookings --
SELECT AVG(nights)
FROM a;

-- 5 highest numbers of booking month --
CREATE TABLE hihi
(SELECT *,SUBSTRING(check_in_date,6,2) as month_,left(check_in_date,4) as year_
FROM a);

SELECT month_,count(month_)
FROM hihi
GROUP BY month_
ORDER BY count(month_) DESC
LIMIT 1;

-- 6 highest revenue of booking month --

SELECT month_,sum(total_amount)
FROM hihi
GROUP BY month_
ORDER BY sum(total_amount) DESC
LIMIT 1;

-- 7 booking trend over time --
SELECT year_,count(booking_id),SUM(guests_count),SUM(total_amount)
FROM hihi
GROUP BY year_
ORDER BY year_ ASC;

-- 8 completed vs cancelled bookings
SELECT booking_status,count(booking_status)
FROM hihi
GROUP BY booking_status;

-- 9 cancellation rate --
SELECT count(booking_status)
FROM a;

SELECT count(booking_status)
FROM a
WHERE booking_status = "Cancelled";

SELECT (SELECT count(booking_status)
FROM a
WHERE booking_status = "Cancelled")/(SELECT count(booking_status)
FROM a) * 100 as percentage_of_cancelled_rate
FROM a
LIMIT 1;

-- 10 
SELECT *
FROM a;

-- 11 Count of unique guest --
CREATE TABLE hhhhh
(SELECT guest_id,count(guest_id)
FROM a
GROUP BY guest_id);

SELECT count(guest_id)
FROM hhhhh;

-- 12 Guests who have made the most bookings --
SELECT guest_id,count(guest_id)
FROM a
GROUP BY guest_id
ORDER BY count(guest_id) DESC
LIMIT 10;

-- 13 guests who generated the most revenue
SELECT guest_id,guest_name,COUNT(guest_id),SUM(total_amount)
FROM a
GROUP BY guest_id,guest_name
ORDER BY sum(total_amount) DESC;

-- 14 AVERAGE SPEND PER GUEST --
CREATE TABLE jjj
(SELECT guest_id,guest_name,COUNT(guest_id),SUM(total_amount)
FROM a
GROUP BY guest_id,guest_name);

SELECT AVG(`SUM(total_amount)`)
FROM jjj;

SELECT room_category,COUNT(room_category)
FROM a
WHERE booking_status = "Cancelled"
GROUP BY room_category;

create table kkk(
SELECT guest_id,guest_name,count(guest_id)
FROM a
GROUP BY guest_id,guest_name);

SELECT count(guest_id)
FROm kkk;

CREATE TABLE nnn(
SELECT guest_id,guest_name,count(guest_id)
FROM a
GROUP BY guest_id,guest_name
HAVING count(guest_id) > 1);

SELECT count(guest_id)
FROM nnn;

SELECT (SELECT count(guest_id)
FROM nnn)/(SELECT count(guest_id)
FROm kkk) * 100 as percentage_of_repeat_guest
FROM a
LIMIT 1;

SELECT guest_id,guest_name,sum(nights)
FROM a
GROUP BY guest_id,guest_name
ORDER BY sum(nights) DESC;

SELECT *
FROM a
ORDER BY nights DESC;

SELECT guest_id,guest_name,count(guest_id)
FROM a
GROUP BY guest_id,guest_name
HAVING count(guest_id) = 1;

SELECT room_category,count(booking_id)/(SELECT count(booking_id)
FROM a) * 100 as percentage_of_bookings
FROM a
GROUP by room_category;




SELECT count(booking_id)
FROM a;





