CREATE DATABASE Training_Management;
USE Training_Management;

CREATE TABLE course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(100),
    start_date DATE,
    end_date DATE,
    fee DOUBLE
);

CREATE TABLE student (
    student_id VARCHAR(10) PRIMARY KEY,
    student_full_name VARCHAR(150) NOT NULL,
    student_email VARCHAR(255) UNIQUE,
    student_phone VARCHAR(15) UNIQUE,
    student_dob DATE,
    gender ENUM ('male','female','other')
);

CREATE TABLE enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enroll_date DATE,
    enrollment_status VARCHAR(20),
    slot_count INT NOT NULL DEFAULT 1,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    payment_method VARCHAR(50),
    payment_amount DOUBLE,
    payment_date DATE,
    payment_status VARCHAR(20),
    FOREIGN KEY (enrollment_id) REFERENCES enrollment(enrollment_id)
);

INSERT INTO course VALUES
('C001','Web Fullstack','IT','2025-01-10','2025-05-10',500),
('C002','Data Analyst','IT','2025-02-01','2025-04-30',450),
('C003','Digital Marketing','Marketing','2025-03-05','2025-06-05',300),
('C004','Graphic Design','Design','2025-01-15','2025-03-15',350),
('C005','AI Basics','IT','2025-02-20','2025-07-20',600);

INSERT INTO student VALUES
('S001','Nguyen Van A','a@gmail.com','0900000001','1999-05-12','Male'),
('S002','Tran Thi B','b@gmail.com','0900000002','2001-10-02','Female'),
('S003','Le Van C','c@gmail.com','0900000003','1998-12-20','Male'),
('S004','Pham Thi D','d@gmail.com','0900000004','2003-01-15','Female'),
('S005','Hoang Van E','e@gmail.com','0900000005','1995-07-09','Other');

INSERT INTO enrollment (student_id, course_id, enroll_date, enrollment_status, slot_count) VALUES
('S001','C001','2025-01-01','Confirmed',2),
('S002','C002','2025-01-05','Cancelled',1),
('S003','C003','2025-01-10','Pending',3),
('S004','C004','2025-02-01','Confirmed',1),
('S005','C005','2025-02-15','Confirmed',2);

INSERT INTO payment (enrollment_id, payment_method, payment_amount, payment_date, payment_status) VALUES
(1,'Credit Card',500,'2025-01-02','Pending'),
(2,'Cash',0,'2025-01-06','Failed'),
(3,'Bank Transfer',90,'2025-01-12','Pending'),
(4,'Credit Card',350,'2025-02-02','Failed'),
(5,'Cash',600,'2025-02-16','Pending');

UPDATE payment
SET payment_status = 'Success'
WHERE payment_method = 'Credit Card'
  AND payment_amount > 0
  AND payment_date < CURRENT_DATE;

UPDATE payment
SET payment_status = 'Pending'
WHERE payment_method = 'Bank Transfer'
  AND payment_amount < 100
  AND payment_date < CURRENT_DATE;

DELETE FROM payment
WHERE payment_status = 'Pending'
  AND payment_method = 'Cash';
  
SELECT student_id, student_full_name, student_email, student_dob, gender
FROM student
ORDER BY student_full_name ASC
LIMIT 5;

SELECT course_id, course_name, category, fee
FROM course
ORDER BY fee DESC;

SELECT s.student_id, s.student_full_name, e.course_id, e.enrollment_status
FROM enrollment e
JOIN student s ON e.student_id = s.student_id
WHERE e.enrollment_status = 'Cancelled';

SELECT e.course_id, e.student_id, c.course_name, e.slot_count
FROM enrollment e
JOIN course c ON e.course_id = c.course_id
WHERE e.enrollment_status = 'Confirmed'
ORDER BY e.slot_count DESC;
SELECT s.student_id, s.student_full_name, e.course_id, e.slot_count
FROM enrollment e
JOIN student s ON e.student_id = s.student_id
WHERE e.slot_count BETWEEN 2 AND 3
ORDER BY s.student_full_name;
SELECT s.student_id, s.student_full_name, e.slot_count, p.payment_status
FROM payment p
JOIN enrollment e ON p.enrollment_id = e.enrollment_id
JOIN student s ON s.student_id = e.student_id
WHERE e.slot_count >= 2
  AND p.payment_status = 'Pending';
SELECT s.student_id, s.student_full_name, p.payment_amount
FROM payment p
JOIN enrollment e ON p.enrollment_id = e.enrollment_id
JOIN student s ON e.student_id = s.student_id
WHERE p.payment_status = 'Success';

SELECT s.student_id, s.student_full_name, e.slot_count, e.enrollment_status
FROM enrollment e
JOIN student s ON s.student_id = e.student_id
WHERE e.slot_count > 1
ORDER BY e.slot_count DESC
LIMIT 5;

SELECT course_id, COUNT(*) AS total_enrolled
FROM enrollment
GROUP BY course_id
ORDER BY total_enrolled DESC
LIMIT 1;

SELECT s.student_id, s.student_full_name, s.student_dob, p.payment_status
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN payment p ON p.enrollment_id = e.enrollment_id
WHERE YEAR(s.student_dob) < 2000
  AND p.payment_status = 'Success';
