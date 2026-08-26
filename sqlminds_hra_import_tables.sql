create database sqlminds_hra;
use sqlminds_hra;
CREATE TABLE guests (
    guest_id VARCHAR(10) NOT NULL,
    guest_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    guest_type VARCHAR(50),
    preferred_room_type VARCHAR(50),
    loyalty_tier VARCHAR(50),
    account_since DATE,
    PRIMARY KEY (guest_id)
);
CREATE TABLE hotels (
    hotel_id VARCHAR(10) NOT NULL,
    hotel_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    star_rating DECIMAL(2,1),
    total_rooms INT,
    opened_date DATE,
    PRIMARY KEY (hotel_id)
);
CREATE TABLE staff (
    staff_id VARCHAR(10) NOT NULL,
    staff_name VARCHAR(100) NOT NULL,
    hire_date DATE,
    rating DECIMAL(3,2),
    department VARCHAR(100),
    is_active varchar(10),
    PRIMARY KEY (staff_id)
);
CREATE TABLE rooms (
    room_id VARCHAR(10) NOT NULL,
    hotel_id VARCHAR(10) NOT NULL,
    room_type VARCHAR(50),
    floor_number INT,
    max_occupancy INT,
    price_per_night DECIMAL(10,2),
    is_active varchar(10),
    PRIMARY KEY (room_id),
    
    CONSTRAINT rooms_ibfk_1
        FOREIGN KEY (hotel_id)
        REFERENCES hotels(hotel_id)
);
CREATE TABLE bookings (
    booking_id VARCHAR(10) NOT NULL,
    guest_id VARCHAR(10) NOT NULL,
    hotel_id VARCHAR(10) NOT NULL,
    booking_date DATE,
    room_type_requested VARCHAR(50),
    booking_channel VARCHAR(50),
    nights_booked INT,
    total_amount DECIMAL(10,2),
    PRIMARY KEY (booking_id),

    CONSTRAINT bookings_ibfk_1
        FOREIGN KEY (guest_id)
        REFERENCES guests(guest_id),

    CONSTRAINT bookings_ibfk_2
        FOREIGN KEY (hotel_id)
        REFERENCES hotels(hotel_id)
);
CREATE TABLE stays (
    stay_id VARCHAR(10) NOT NULL,
    booking_id VARCHAR(10) NOT NULL,
    room_id VARCHAR(10) NOT NULL,
    staff_id VARCHAR(10) NOT NULL,
    check_in_date DATE,
    check_out_date DATE,
    status VARCHAR(50),
    nights_stayed INT,
    service_requests INT,
    stay_duration_hrs DECIMAL(10,2),
    PRIMARY KEY (stay_id),

    CONSTRAINT stays_ibfk_1
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id),

    CONSTRAINT stays_ibfk_2
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CONSTRAINT stays_ibfk_3
        FOREIGN KEY (staff_id)
        REFERENCES staff(staff_id)
);

SELECT 'guests' AS table_name, COUNT(*) AS total_rows FROM guests
UNION ALL
SELECT 'hotels', COUNT(*) FROM hotels
UNION ALL
SELECT 'staff', COUNT(*) FROM staff
UNION ALL
SELECT 'rooms', COUNT(*) FROM rooms
UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings
UNION ALL
SELECT 'stays', COUNT(*) FROM stays;


-- Sprint 3: Basic Analysis / Data Exploration
-- Q1 What is the total number of guests?
SELECT COUNT(*) AS total_guests FROM guests;

-- Q2 What is the total number of bookings?
SELECT COUNT(*) AS total_bookings FROM bookings;

-- Q3 What is the total number of stays?
SELECT COUNT(*) AS total_stays FROM stays;

-- Q4 What are the different room types available? 
SELECT DISTINCT room_type FROM rooms;

-- Q5. How many staff members are currently active?
SELECT COUNT(*) AS active_staff FROM staff WHERE is_active = 1;

-- Q6. What are the different booking channels?
SELECT DISTINCT booking_channel FROM bookings;

-- Q7. What is the total booking amount across all bookings?
SELECT SUM(total_amount) AS total_booking_amount FROM bookings;

-- Q8. What is the average nights booked per booking?
SELECT AVG(nights_booked) AS average_nights_per_booking FROM bookings;

### Sprint 4: Objective-Based Analysis
#Analytical Question 1
-- Which hotels receive the highest number of bookings?
SELECT
    hotel_id,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY hotel_id
ORDER BY total_bookings DESC;

#Analytical Question 2
-- Which booking channels generate the most bookings?
SELECT
    booking_channel,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY booking_channel
ORDER BY total_bookings DESC;

#Analytical Question 3
-- Which room types are requested most frequently?
SELECT
    room_type_requested,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY room_type_requested
ORDER BY total_bookings DESC;

#Analytical Question 4
-- How does booking volume change over time?
SELECT
    YEAR(STR_TO_DATE(booking_date, '%Y-%m-%d')) AS booking_year,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY booking_year
ORDER BY booking_year;

#Analytical Question 5
-- Which booking channels generate the highest booking amount?
SELECT
    booking_channel,
    COUNT(booking_id) AS total_bookings,
    SUM(total_amount) AS total_booking_amount,
    AVG(total_amount) AS average_booking_amount
FROM bookings
GROUP BY booking_channel
ORDER BY total_booking_amount DESC;

#Analytical Question 6
-- Which hotels generate the highest booking amount?
SELECT
    hotel_id,
    COUNT(booking_id) AS total_bookings,
    SUM(total_amount) AS total_booking_amount,
    AVG(total_amount) AS average_booking_amount
FROM bookings
GROUP BY hotel_id
ORDER BY total_booking_amount DESC;

#Analytical Question 7
-- Which room types generate the highest booking revenue?
SELECT
    room_type_requested,
    COUNT(booking_id) AS total_bookings,
    SUM(total_amount) AS total_booking_amount,
    AVG(total_amount) AS average_booking_amount
FROM bookings
GROUP BY room_type_requested
ORDER BY total_booking_amount DESC;


###4.2 Understand Guest Booking Behaviour
#Analytical Question 1
-- Which guests have made the highest number of bookings?
SELECT
    guest_id,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY guest_id
ORDER BY total_bookings DESC;

#Analytical Question 2
-- Which guests have generated the highest total booking amount?
SELECT
    guest_id,
    COUNT(booking_id) AS total_bookings,
    SUM(total_amount) AS total_booking_amount
FROM bookings
GROUP BY guest_id
ORDER BY total_booking_amount DESC;

#Analytical Question 3
-- Which hotels receive bookings from the largest number of unique guests?
SELECT
    hotel_id,
    COUNT(DISTINCT guest_id) AS unique_guests,
    COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY hotel_id
ORDER BY unique_guests DESC;

#Analytical Question 4
-- Do Individual and Corporate guests differ in their booking behaviour?
SELECT
    g.guest_type,
    COUNT(b.booking_id) AS total_bookings,
    COUNT(DISTINCT b.guest_id) AS unique_guests,
    SUM(b.total_amount) AS total_booking_amount,
    AVG(b.total_amount) AS average_booking_amount,
    AVG(b.nights_booked) AS average_nights
FROM guests g
JOIN bookings b
    ON g.guest_id = b.guest_id
GROUP BY g.guest_type
ORDER BY total_booking_amount DESC;

#Analytical Question 5
-- Which guest type generates the highest booking revenue?
SELECT
    g.guest_type,
    SUM(b.total_amount) AS total_booking_amount,
    AVG(b.total_amount) AS average_booking_amount
FROM guests g
JOIN bookings b
    ON g.guest_id = b.guest_id
GROUP BY g.guest_type
ORDER BY total_booking_amount DESC;

#Analytical Question 6
-- How many bookings does each guest type make on average?
SELECT
    g.guest_type,
    COUNT(b.booking_id) AS total_bookings,
    COUNT(DISTINCT b.guest_id) AS unique_guests,
    ROUND(
        COUNT(b.booking_id) / COUNT(DISTINCT b.guest_id),
        2
    ) AS avg_bookings_per_guest
FROM guests g
JOIN bookings b
    ON g.guest_id = b.guest_id
GROUP BY g.guest_type;

#Analytical Question 7
-- How does guest booking activity change over time?
SELECT
    YEAR(STR_TO_DATE(b.booking_date, '%Y-%m-%d')) AS booking_year,
    COUNT(b.booking_id) AS total_bookings,
    COUNT(DISTINCT b.guest_id) AS unique_guests,
    SUM(b.total_amount) AS total_booking_amount
FROM bookings b
GROUP BY booking_year
ORDER BY booking_year;

#Analytical Question 8
-- Who are the top repeat guests based on booking frequency?
SELECT
    guest_id,
    COUNT(booking_id) AS total_bookings,
    SUM(total_amount) AS total_booking_amount
FROM bookings
GROUP BY guest_id
HAVING COUNT(booking_id) >= 3
ORDER BY total_bookings DESC, total_booking_amount DESC;

###Sprint 4.3 — Evaluate Stay Performance.
#Analytical Question 1
-- What is the distribution of stays across different statuses?
SELECT
    status,
    COUNT(*) AS total_stays,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM stays),
        2
    ) AS percentage_of_stays
FROM stays
GROUP BY status
ORDER BY total_stays DESC;

#Analytical Question 2
-- What is the average stay duration for each stay status?
SELECT
    status,
    COUNT(*) AS total_stays,
    ROUND(AVG(nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(stay_duration_hrs), 2) AS avg_stay_duration_hrs
FROM stays
GROUP BY status
ORDER BY avg_nights_stayed DESC;

#Analytical Question 3
-- Which hotels have the highest number of completed stays?
SELECT
    b.hotel_id,
    COUNT(s.stay_id) AS completed_stays
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
WHERE s.status = 'Checked-out'
GROUP BY b.hotel_id
ORDER BY completed_stays DESC;

#Analytical Question 4
-- Which hotels have the highest number of no-shows and cancellations?
SELECT
    b.hotel_id,
    SUM(CASE WHEN s.status = 'No-show' THEN 1 ELSE 0 END) AS no_show_count,
    SUM(CASE WHEN s.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_count,
    COUNT(s.stay_id) AS total_stays
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY no_show_count DESC, cancelled_count DESC;

#Analytical Question 5
-- What percentage of stays are completed at each hotel?
SELECT
    b.hotel_id,
    COUNT(s.stay_id) AS total_stays,
    SUM(CASE
        WHEN s.status = 'Checked-out' THEN 1
        ELSE 0
    END) AS completed_stays,
    ROUND(
        SUM(CASE
            WHEN s.status = 'Checked-out' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(s.stay_id),
        2
    ) AS completion_rate
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY completion_rate DESC;

#Analytical Question 6
-- Which hotels have the longest average stay duration?
SELECT
    b.hotel_id,
    COUNT(s.stay_id) AS total_stays,
    ROUND(AVG(s.nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(s.stay_duration_hrs), 2) AS avg_stay_duration_hrs
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY avg_nights_stayed DESC;

#Analytical Question 7
-- What is the relationship between booking activity and stay outcomes across hotels?
SELECT
    b.hotel_id,
    COUNT(DISTINCT b.booking_id) AS total_bookings,
    COUNT(s.stay_id) AS total_stays,
    SUM(CASE WHEN s.status = 'Checked-out' THEN 1 ELSE 0 END) AS checked_out,
    SUM(CASE WHEN s.status = 'No-show' THEN 1 ELSE 0 END) AS no_shows,
    SUM(CASE WHEN s.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
    SUM(CASE WHEN s.status = 'In-progress' THEN 1 ELSE 0 END) AS in_progress
FROM bookings b
LEFT JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY total_bookings DESC;

#Analytical Question 8
-- How does stay performance change over time?
SELECT
    YEAR(STR_TO_DATE(check_in_date, '%Y-%m-%d')) AS stay_year,
    status,
    COUNT(*) AS total_stays
FROM stays
GROUP BY stay_year, status
ORDER BY stay_year, total_stays DESC;

###Sprint 4.4 — Understand Staff and Room Performance.
#Analytical Question 1
-- Which staff members have handled the highest number of stays?
SELECT
    staff_id,
    COUNT(stay_id) AS total_stays_handled
FROM stays
GROUP BY staff_id
ORDER BY total_stays_handled DESC;

#Analytical Question 2
-- Which staff members have handled the most completed stays?
SELECT
    staff_id,
    COUNT(stay_id) AS completed_stays
FROM stays
WHERE status = 'Checked-out'
GROUP BY staff_id
ORDER BY completed_stays DESC;

#Analytical Question 3
-- How do stay outcomes differ across staff members?
SELECT
    staff_id,
    COUNT(stay_id) AS total_stays,
    SUM(CASE WHEN status = 'Checked-out' THEN 1 ELSE 0 END) AS checked_out,
    SUM(CASE WHEN status = 'No-show' THEN 1 ELSE 0 END) AS no_show,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
    SUM(CASE WHEN status = 'In-progress' THEN 1 ELSE 0 END) AS in_progress
FROM stays
GROUP BY staff_id
ORDER BY total_stays DESC;

#Analytical Question 4
-- What is the average stay duration handled by each staff member?
SELECT
    staff_id,
    COUNT(stay_id) AS total_stays,
    ROUND(AVG(nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(stay_duration_hrs), 2) AS avg_stay_duration_hrs
FROM stays
GROUP BY staff_id
ORDER BY avg_stay_duration_hrs DESC;

#Analytical Question 5
-- Which room types are used most frequently?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY total_stays DESC;

#Analytical Question 6
-- What is the average stay duration for each room type?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays,
    ROUND(AVG(s.nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(s.stay_duration_hrs), 2) AS avg_stay_duration_hrs
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY avg_nights_stayed DESC;

#Analytical Question 7
-- Which individual rooms have the highest stay utilization?
SELECT
    room_id,
    COUNT(stay_id) AS total_stays,
    ROUND(AVG(nights_stayed), 2) AS avg_nights_stayed
FROM stays
GROUP BY room_id
ORDER BY total_stays DESC;

#Analytical Question 8
-- Which rooms have the highest number of service requests?
SELECT
    room_id,
    COUNT(stay_id) AS total_stays,
    SUM(service_requests) AS total_service_requests,
    ROUND(AVG(service_requests), 2) AS avg_service_requests
FROM stays
GROUP BY room_id
ORDER BY total_service_requests DESC;

#Analytical Question 9
-- Which staff members handle stays with the highest service-request workload?
SELECT
    staff_id,
    COUNT(stay_id) AS total_stays,
    SUM(service_requests) AS total_service_requests,
    ROUND(AVG(service_requests), 2) AS avg_service_requests_per_stay
FROM stays
GROUP BY staff_id
ORDER BY total_service_requests DESC;

#Analytical Question 10
-- How does staff workload compare with staff rating?
SELECT
    st.staff_id,
    st.staff_name,
    st.rating,
    COUNT(s.stay_id) AS total_stays_handled,
    ROUND(AVG(s.nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(s.service_requests), 2) AS avg_service_requests
FROM staff st
LEFT JOIN stays s
    ON st.staff_id = s.staff_id
GROUP BY
    st.staff_id,
    st.staff_name,
    st.rating
ORDER BY total_stays_handled DESC;

-- Which room types are used most frequently?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY total_stays DESC;

-- What is the average stay duration for each room type?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays,
    ROUND(AVG(s.nights_stayed), 2) AS avg_nights_stayed,
    ROUND(AVG(s.stay_duration_hrs), 2) AS avg_stay_duration_hrs
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY avg_nights_stayed DESC;

-- Which room types generate the most service requests?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays,
    SUM(s.service_requests) AS total_service_requests,
    ROUND(AVG(s.service_requests), 2) AS avg_service_requests
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY total_service_requests DESC;

###Sprint 4.5 — Identify Booking and Stay Problems.

-- 1. What are the most common stay statuses?
SELECT
    status,
    COUNT(stay_id) AS total_stays
FROM stays
GROUP BY status
ORDER BY total_stays DESC;


-- 2. Which bookings resulted in cancellations or no-shows?
SELECT
    booking_id,
    status,
    check_in_date,
    check_out_date,
    nights_stayed,
    service_requests
FROM stays
WHERE status IN ('Cancelled', 'No-show')
ORDER BY status, check_in_date;


-- 3. Which hotels have the highest number of cancellations and no-shows?
SELECT
    b.hotel_id,
    SUM(CASE
        WHEN s.status = 'Cancelled' THEN 1
        ELSE 0
    END) AS cancelled_stays,
    SUM(CASE
        WHEN s.status = 'No-show' THEN 1
        ELSE 0
    END) AS no_show_stays,
    COUNT(s.stay_id) AS total_stays
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY cancelled_stays DESC, no_show_stays DESC;


-- 4. Which hotels have the highest problem rate?
-- Problem = Cancelled + No-show
SELECT
    b.hotel_id,
    COUNT(s.stay_id) AS total_stays,
    SUM(CASE
        WHEN s.status IN ('Cancelled', 'No-show') THEN 1
        ELSE 0
    END) AS problem_stays,
    ROUND(
        SUM(CASE
            WHEN s.status IN ('Cancelled', 'No-show') THEN 1
            ELSE 0
        END) * 100.0 / COUNT(s.stay_id),
        2
    ) AS problem_rate
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY problem_rate DESC;


-- 5. Which stays have a high number of service requests?
-- High service requests = 5 or more
SELECT
    stay_id,
    booking_id,
    room_id,
    staff_id,
    service_requests,
    status,
    nights_stayed
FROM stays
WHERE service_requests >= 5
ORDER BY service_requests DESC;


-- 6. Do stays with more service requests have different outcomes?
SELECT
    status,
    COUNT(stay_id) AS total_stays,
    ROUND(AVG(service_requests), 2) AS avg_service_requests,
    ROUND(AVG(nights_stayed), 2) AS avg_nights_stayed
FROM stays
GROUP BY status
ORDER BY avg_service_requests DESC;


-- 7. Which hotels have the highest total service-request workload?
SELECT
    b.hotel_id,
    COUNT(s.stay_id) AS total_stays,
    SUM(s.service_requests) AS total_service_requests,
    ROUND(AVG(s.service_requests), 2) AS avg_requests_per_stay
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.hotel_id
ORDER BY total_service_requests DESC;


-- 8. Which booking channels have higher cancellation
--    and no-show rates?
SELECT
    b.booking_channel,
    COUNT(s.stay_id) AS total_stays,
    SUM(CASE
        WHEN s.status = 'Cancelled' THEN 1
        ELSE 0
    END) AS cancelled,
    SUM(CASE
        WHEN s.status = 'No-show' THEN 1
        ELSE 0
    END) AS no_shows,
    ROUND(
        SUM(CASE
            WHEN s.status IN ('Cancelled', 'No-show') THEN 1
            ELSE 0
        END) * 100.0 / COUNT(s.stay_id),
        2
    ) AS problem_rate
FROM bookings b
JOIN stays s
    ON b.booking_id = s.booking_id
GROUP BY b.booking_channel
ORDER BY problem_rate DESC;


-- 9. Which room types have the highest problem rates?
SELECT
    r.room_type,
    COUNT(s.stay_id) AS total_stays,
    SUM(CASE
        WHEN s.status IN ('Cancelled', 'No-show') THEN 1
        ELSE 0
    END) AS problem_stays,
    ROUND(
        SUM(CASE
            WHEN s.status IN ('Cancelled', 'No-show') THEN 1
            ELSE 0
        END) * 100.0 / COUNT(s.stay_id),
        2
    ) AS problem_rate
FROM stays s
JOIN rooms r
    ON s.room_id = r.room_id
GROUP BY r.room_type
ORDER BY problem_rate DESC;


-- 10. What proportion of stays are completed,
--     in-progress, or problematic?
SELECT
    CASE
        WHEN status = 'Checked-out' THEN 'Completed'
        WHEN status = 'In-progress' THEN 'In-progress'
        WHEN status IN ('Cancelled', 'No-show') THEN 'Problem'
        ELSE 'Other'
    END AS stay_category,
    COUNT(stay_id) AS total_stays,
    ROUND(
        COUNT(stay_id) * 100.0 /
        (SELECT COUNT(*) FROM stays),
        2
    ) AS percentage
FROM stays
GROUP BY stay_category
ORDER BY total_stays DESC;






use sqlminds_hra;
SELECT
    YEAR(booking_date) AS booking_year,
    MONTH(booking_date) AS booking_month,
    COUNT(*) AS total_bookings,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_booking_value
FROM bookings
GROUP BY
    YEAR(booking_date),
    MONTH(booking_date)
ORDER BY
    booking_year,
    booking_month;
#--------Yearly Revenue Growth------#

WITH yearly_revenue AS (
    SELECT
        YEAR(booking_date) AS booking_year,
        COUNT(*) AS total_bookings,
        ROUND(SUM(total_amount), 2) AS total_revenue
    FROM bookings
    GROUP BY YEAR(booking_date)
)
SELECT
    booking_year,
    total_bookings,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY booking_year) AS previous_year_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY booking_year))
        * 100.0
        / LAG(total_revenue) OVER (ORDER BY booking_year),
        2
    ) AS revenue_growth_percentage
FROM yearly_revenue
ORDER BY booking_year;
#--------Revenue by Room Type------#

SELECT
    room_type_requested AS room_type,
    COUNT(*) AS total_bookings,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_booking_value,
    ROUND(
        SUM(total_amount) * 100.0 /
        SUM(SUM(total_amount)) OVER (),
        2
    ) AS revenue_percentage
FROM bookings
GROUP BY room_type_requested
ORDER BY total_revenue DESC;
#--------Revenue by Booking Channel------#

SELECT
    booking_channel,
    COUNT(*) AS total_bookings,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_booking_value,
    ROUND(
        SUM(total_amount) * 100.0 /
        SUM(SUM(total_amount)) OVER (),
        2
    ) AS revenue_percentage
FROM bookings
GROUP BY booking_channel
ORDER BY total_revenue DESC;
#--------Revenue by Guest Type------#

SELECT
    g.guest_type,
    COUNT(b.booking_id) AS total_bookings,
    ROUND(SUM(b.total_amount), 2) AS total_revenue,
    ROUND(AVG(b.total_amount), 2) AS avg_booking_value,
    ROUND(
        SUM(b.total_amount) * 100.0 /
        SUM(SUM(b.total_amount)) OVER (),
        2
    ) AS revenue_percentage
FROM guests g
JOIN bookings b
    ON g.guest_id = b.guest_id
GROUP BY g.guest_type
ORDER BY total_revenue DESC;
#--------Revenue by Hotel------#

SELECT
    h.hotel_id,
    h.hotel_name,
    h.city,
    COUNT(b.booking_id) AS total_bookings,
    ROUND(SUM(b.total_amount), 2) AS total_revenue,
    ROUND(AVG(b.total_amount), 2) AS avg_booking_value
FROM hotels h
JOIN bookings b
    ON h.hotel_id = b.hotel_id
GROUP BY
    h.hotel_id,
    h.hotel_name,
    h.city
ORDER BY total_revenue DESC;
#--------Revenue by City------#

SELECT
    h.city,
    COUNT(b.booking_id) AS total_bookings,
    ROUND(SUM(b.total_amount), 2) AS total_revenue,
    ROUND(AVG(b.total_amount), 2) AS avg_booking_value
FROM hotels h
JOIN bookings b
    ON h.hotel_id = b.hotel_id
GROUP BY h.city
ORDER BY total_revenue DESC;
#--------Booking Value by Channel and Room Type------#

SELECT
    booking_channel,
    room_type_requested AS room_type,
    COUNT(*) AS total_bookings,
    ROUND(AVG(total_amount), 2) AS avg_booking_value,
    ROUND(SUM(total_amount), 2) AS total_revenue
FROM bookings
GROUP BY
    booking_channel,
    room_type_requested
ORDER BY
    avg_booking_value DESC;
#--------Booking Trend by Year and Room Type------#

SELECT
    YEAR(booking_date) AS booking_year,
    room_type_requested AS room_type,
    COUNT(*) AS total_bookings,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_booking_value
FROM bookings
GROUP BY
    YEAR(booking_date),
    room_type_requested
ORDER BY
    booking_year,
    total_revenue DESC;

