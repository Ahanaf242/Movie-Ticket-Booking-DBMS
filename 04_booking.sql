USE movie_ticket_lab;

DELIMITER //
CREATE TRIGGER check_booking_time
BEFORE INSERT ON ticket
FOR EACH ROW
BEGIN
    IF NEW.booked_at >= (SELECT starts_at FROM screening WHERE show_id = NEW.show_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Booking must be before showtime';
    END IF;
END//

CREATE PROCEDURE book_seat(IN p_show INT, IN p_customer INT, IN p_seat INT)
BEGIN
    INSERT INTO ticket (show_id, customer_id, seat_no, booked_at)
    VALUES (p_show, p_customer, p_seat, NOW());
END//
DELIMITER ;

CREATE VIEW show_sales AS
SELECT s.show_id, s.starts_at, COUNT(t.ticket_id) AS sold,
       10 - COUNT(t.ticket_id) AS seats_left,
       s.price * COUNT(t.ticket_id) AS sales_bdt
FROM screening s
LEFT JOIN ticket t ON t.show_id = s.show_id
GROUP BY s.show_id, s.starts_at, s.price;
