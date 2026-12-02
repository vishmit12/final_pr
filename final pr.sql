DROP DATABASE IF EXISTS smart_event_management;
CREATE DATABASE smart_event_management;
USE smart_event_management;

CREATE TABLE Venues (
    venue_id INT AUTO_INCREMENT PRIMARY KEY,
    venue_name VARCHAR(150) NOT NULL,
    location VARCHAR(150) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0)
);

CREATE TABLE Organizers (
    organizer_id INT AUTO_INCREMENT PRIMARY KEY,
    organizer_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(20)
);

CREATE TABLE Events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(200) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT NOT NULL,
    organizer_id INT NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0),
    total_seats INT NOT NULL CHECK (total_seats > 0),
    available_seats INT NOT NULL CHECK (available_seats >= 0),
    CONSTRAINT fk_events_venue FOREIGN KEY (venue_id) 
        REFERENCES Venues(venue_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_events_organizer FOREIGN KEY (organizer_id) 
        REFERENCES Organizers(organizer_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Attendees (
    attendee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20)
);

CREATE TABLE Tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    attendee_id INT NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Confirmed', 'Cancelled', 'Pending') DEFAULT 'Pending',
    CONSTRAINT fk_tickets_event FOREIGN KEY (event_id) 
        REFERENCES Events(event_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_tickets_attendee FOREIGN KEY (attendee_id) 
        REFERENCES Attendees(attendee_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uq_attendee_event UNIQUE (event_id, attendee_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL CHECK (amount_paid >= 0),
    payment_status ENUM('Success', 'Failed', 'Pending') DEFAULT 'Pending',
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payments_ticket FOREIGN KEY (ticket_id) 
        REFERENCES Tickets(ticket_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO Venues (venue_name, location, capacity) VALUES
('Grand Convention Center', 'Mumbai', 1000),
('Tech Park Auditorium', 'Bengaluru', 500),
('Riverside Amphitheater', 'Ahmedabad', 300),
('Royal Heritage Hall', 'Delhi', 800),
('Skyline Arena', 'Pune', 600);

INSERT INTO Organizers (organizer_name, contact_email, phone_number) VALUES
('Apex Events', 'contact@apexevents.com', '9876543210'),
('NextGen Summits', 'info@nextgensummits.com', '9876543211'),
('Vibe Concerts', 'hello@vibeconcerts.com', '9876543212'),
('EduSpark Forums', 'support@eduspark.com', '9876543213');

INSERT INTO Events (event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats) VALUES
('AI & Cloud Summit 2026', '2026-12-15', 2, 1, 2500.00, 500, 300),
('Winter Music Fest', '2026-12-22', 1, 3, 1500.00, 1000, 150),
('Startup Pitch Day', '2026-12-10', 3, 1, 1000.00, 300, 0),
('Global FinTech Expo', '2027-01-18', 4, 2, 3500.00, 800, 600),
('Cybersecurity Con', '2026-12-28', 5, 1, 2000.00, 600, 240),
('Data Science Bootcamp', '2027-02-05', 2, 1, 1800.00, 500, 500);

INSERT INTO Attendees (name, email, phone_number) VALUES
('  Aarav Sharma  ', 'aarav.sharma@example.com', '9123456780'),
('Priya Patel', 'priya.patel@example.com', '9123456781'),
('  Rohan Verma ', NULL, '9123456782'),
('Sneha Iyer', 'sneha.iyer@example.com', '9123456783'),
('Vikram Mehta', 'vikram.mehta@example.com', '9123456784'),
('Ananya Joshi', NULL, '9123456785');

INSERT INTO Tickets (event_id, attendee_id, booking_date, status) VALUES
(1, 1, NOW() - INTERVAL 2 DAY, 'Confirmed'),
(2, 1, NOW() - INTERVAL 1 DAY, 'Confirmed'),
(1, 2, NOW() - INTERVAL 5 DAY, 'Confirmed'),
(3, 2, NOW() - INTERVAL 10 DAY, 'Confirmed'),
(2, 3, NOW() - INTERVAL 3 DAY, 'Pending'),
(4, 4, NOW() - INTERVAL 6 DAY, 'Confirmed'),
(5, 5, NOW() - INTERVAL 1 DAY, 'Pending');

INSERT INTO Payments (ticket_id, amount_paid, payment_status, payment_date) VALUES
(1, 2500.00, 'Success', NOW() - INTERVAL 2 DAY),
(2, 1500.00, 'Success', NOW() - INTERVAL 1 DAY),
(3, 2500.00, 'Success', NOW() - INTERVAL 5 DAY),
(4, 1000.00, 'Success', NOW() - INTERVAL 10 DAY),
(5, 1500.00, 'Pending', NOW() - INTERVAL 3 DAY),
(6, 3500.00, 'Success', NOW() - INTERVAL 6 DAY),
(7, 2000.00, 'Failed', NOW() - INTERVAL 1 DAY);

INSERT INTO Venues (venue_name, location, capacity) 
VALUES ('Metro Exhibition Hall', 'Hyderabad', 750);

INSERT INTO Organizers (organizer_name, contact_email, phone_number) 
VALUES ('TechWave Media', 'team@techwave.io', '9988776655');

INSERT INTO Events (event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats) 
VALUES ('Cloud Native DevCon', '2026-12-20', 6, 5, 1200.00, 750, 750);

INSERT INTO Attendees (name, email, phone_number) 
VALUES ('Kabir Das', 'kabir.das@example.com', '9001122334');

INSERT INTO Tickets (event_id, attendee_id, status) 
VALUES (7, 7, 'Confirmed');

SELECT * FROM Events WHERE event_name LIKE '%Summit%';
SELECT * FROM Venues WHERE location = 'Mumbai';
SELECT * FROM Organizers WHERE organizer_name LIKE '%Apex%';
SELECT * FROM Attendees WHERE email IS NOT NULL;
SELECT * FROM Tickets WHERE status = 'Confirmed';

UPDATE Events SET ticket_price = 2750.00, available_seats = available_seats - 1 WHERE event_id = 1;
UPDATE Venues SET capacity = 1200 WHERE venue_id = 1;
UPDATE Organizers SET phone_number = '9999988888' WHERE organizer_id = 1;
UPDATE Attendees SET email = 'rohan.verma@example.com' WHERE attendee_id = 3;
UPDATE Tickets SET status = 'Cancelled' WHERE ticket_id = 7;

DELETE FROM Tickets WHERE ticket_id = 7;
DELETE FROM Events WHERE event_id = 7;

SELECT e.event_id, e.event_name, e.event_date, v.venue_name, v.location
FROM Events e
JOIN Venues v ON e.venue_id = v.venue_id
WHERE v.location = 'Bengaluru' AND e.event_date >= CURDATE();

SELECT e.event_id, e.event_name, SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t ON e.event_id = t.event_id
JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING total_revenue > 0
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DISTINCT a.attendee_id, a.name, a.email, t.booking_date
FROM Attendees a
JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE t.booking_date >= NOW() - INTERVAL 7 DAY;

SELECT event_id, event_name, event_date, total_seats, available_seats
FROM Events
WHERE MONTH(event_date) = 12 
  AND available_seats > (total_seats * 0.50);

SELECT DISTINCT a.attendee_id, a.name, a.email
FROM Attendees a
LEFT JOIN Tickets t ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE t.ticket_id IS NOT NULL 
   OR p.payment_status = 'Pending';

SELECT event_id, event_name, total_seats, available_seats
FROM Events
WHERE NOT (available_seats = 0);

SELECT event_id, event_name, event_date, ticket_price
FROM Events
ORDER BY event_date ASC;

SELECT e.event_id, e.event_name, COUNT(t.attendee_id) AS attendee_count
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id AND t.status != 'Cancelled'
GROUP BY e.event_id, e.event_name
ORDER BY attendee_count DESC;

SELECT e.event_id, e.event_name, COALESCE(SUM(p.amount_paid), 0) AS total_revenue
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id AND p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC;

SELECT SUM(amount_paid) AS total_system_revenue
FROM Payments
WHERE payment_status = 'Success';

SELECT e.event_id, e.event_name, COUNT(t.ticket_id) AS total_attendees
FROM Events e
JOIN Tickets t ON e.event_id = t.event_id
WHERE t.status = 'Confirmed'
GROUP BY e.event_id, e.event_name
ORDER BY total_attendees DESC
LIMIT 1;

SELECT 
    ROUND(AVG(ticket_price), 2) AS average_ticket_price,
    MIN(ticket_price) AS lowest_ticket_price,
    MAX(ticket_price) AS highest_ticket_price
FROM Events;

SELECT e.event_id, e.event_name, e.event_date, e.ticket_price, v.venue_name, v.location, v.capacity
FROM Events e
INNER JOIN Venues v ON e.venue_id = v.venue_id;

SELECT a.attendee_id, a.name, a.email, t.ticket_id, p.payment_status
FROM Attendees a
INNER JOIN Tickets t ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status IS NULL OR p.payment_status != 'Success';

SELECT e.event_id, e.event_name, e.event_date
FROM Tickets t
RIGHT JOIN Events e ON t.event_id = e.event_id
WHERE t.ticket_id IS NULL;

SELECT a.attendee_id, a.name, a.email, t.ticket_id
FROM Attendees a
LEFT JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE t.ticket_id IS NULL
UNION
SELECT a.attendee_id, a.name, a.email, t.ticket_id
FROM Attendees a
RIGHT JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE a.attendee_id IS NULL;

SELECT e.event_id, e.event_name, SUM(p.amount_paid) AS event_revenue
FROM Events e
JOIN Tickets t ON e.event_id = t.event_id
JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > (
    SELECT AVG(event_total)
    FROM (
        SELECT SUM(p2.amount_paid) AS event_total
        FROM Tickets t2
        JOIN Payments p2 ON t2.ticket_id = p2.ticket_id
        WHERE p2.payment_status = 'Success'
        GROUP BY t2.event_id
    ) AS avg_sales_subquery
);

SELECT attendee_id, name, email
FROM Attendees
WHERE attendee_id IN (
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);

SELECT organizer_id, organizer_name, contact_email
FROM Organizers
WHERE organizer_id IN (
    SELECT organizer_id
    FROM Events
    GROUP BY organizer_id
    HAVING COUNT(event_id) > 3
);

SELECT 
    MONTH(event_date) AS event_month_num,
    MONTHNAME(event_date) AS event_month_name,
    COUNT(*) AS total_events
FROM Events
GROUP BY event_month_num, event_month_name
ORDER BY event_month_num;

SELECT 
    event_id,
    event_name,
    event_date,
    DATEDIFF(event_date, CURDATE()) AS days_remaining
FROM Events
WHERE event_date >= CURDATE()
ORDER BY days_remaining ASC;

SELECT 
    payment_id,
    ticket_id,
    amount_paid,
    DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS formatted_payment_date
FROM Payments;

SELECT organizer_id, UPPER(organizer_name) AS organizer_name_upper
FROM Organizers;

SELECT attendee_id, TRIM(name) AS cleaned_name
FROM Attendees;

SELECT attendee_id, TRIM(name) AS name, COALESCE(email, 'Not Provided') AS contact_email
FROM Attendees;

SELECT 
    e.event_id,
    e.event_name,
    COALESCE(SUM(p.amount_paid), 0) AS total_revenue,
    RANK() OVER (ORDER BY COALESCE(SUM(p.amount_paid), 0) DESC) AS revenue_rank
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id AND p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name;

SELECT 
    payment_id,
    DATE(payment_date) AS sale_date,
    amount_paid,
    SUM(amount_paid) OVER (ORDER BY payment_date, payment_id) AS cumulative_sales
FROM Payments
WHERE payment_status = 'Success';

SELECT 
    t.event_id,
    e.event_name,
    t.ticket_id,
    t.booking_date,
    COUNT(t.ticket_id) OVER (
        PARTITION BY t.event_id 
        ORDER BY t.booking_date, t.ticket_id
    ) AS running_attendee_total
FROM Tickets t
JOIN Events e ON t.event_id = e.event_id
WHERE t.status != 'Cancelled';

SELECT 
    event_id,
    event_name,
    total_seats,
    available_seats,
    CASE 
        WHEN available_seats < (0.20 * total_seats) THEN 'High Demand'
        WHEN available_seats BETWEEN (0.20 * total_seats) AND (0.50 * total_seats) THEN 'Moderate Demand'
        ELSE 'Low Demand'
    END AS demand_category
FROM Events;

SELECT 
    payment_id,
    ticket_id,
    amount_paid,
    CASE 
        WHEN payment_status = 'Success' THEN 'Successful'
        WHEN payment_status = 'Failed' THEN 'Failed'
        ELSE 'Pending'
    END AS payment_status_label
FROM Payments;
