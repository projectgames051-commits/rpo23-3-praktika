-- 1. Список броней: номер, дата заезда, ФИО гостя, номер, категория
SELECT b.booking_id, b.check_in, g.guest_name, r.room_number, rc.room_category
FROM Booking b
JOIN Guest g ON g.guest_id = b.guest_id
JOIN Room r ON r.room_number = b.room_number
JOIN RoomCategory rc ON rc.category_id = r.category_id
ORDER BY b.booking_id;

-- 2. Сумма услуг по каждой брони
SELECT b.booking_id, COALESCE(SUM(s.service_price * bs.service_qty), 0) AS services_total
FROM Booking b
LEFT JOIN BookingService bs ON bs.booking_id = b.booking_id
LEFT JOIN Service s ON s.service_id = bs.service_id
GROUP BY b.booking_id
ORDER BY b.booking_id;

-- 3. Гости, у которых больше одной брони
SELECT g.guest_name, COUNT(*) AS bookings_count
FROM Guest g
JOIN Booking b ON b.guest_id = g.guest_id
GROUP BY g.guest_id
HAVING COUNT(*) > 1
ORDER BY bookings_count DESC;

-- 4. Брони, в которых больше одной услуги
SELECT b.booking_id, COUNT(*) AS services_count
FROM Booking b
JOIN BookingService bs ON bs.booking_id = b.booking_id
GROUP BY b.booking_id
HAVING COUNT(*) > 1
ORDER BY b.booking_id;