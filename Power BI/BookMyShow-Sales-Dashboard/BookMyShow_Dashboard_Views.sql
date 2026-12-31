USE bookmyshow;

SELECT COUNT(*) FROM bookings;

CREATE OR REPLACE VIEW vw_sales AS
SELECT bk.booking_id, bk.customer_id, bk.booking_status, bk.payment_mode,
       bk.seats_booked, bk.total_amount,
       DATE(bk.booking_datetime) AS booking_date,
       sh.show_id, sh.show_time,
       e.title, e.category, e.genre, e.languages,
       vnu.venue_name, vnu.venue_type, vnu.city,
       cus.membership_tier, cus.gender, cus.age
FROM bookings bk
JOIN shows sh ON bk.show_id = sh.show_id
JOIN eventss e ON sh.event_id = e.event_id
JOIN venues vnu ON sh.venue_id = vnu.venue_id
JOIN customers cus ON bk.customer_id = cus.customer_id;

SELECT ROUND(SUM(total_amount), 2) AS total_revenue
FROM vw_sales
WHERE booking_status = 'Booked';
