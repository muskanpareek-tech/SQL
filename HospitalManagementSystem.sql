-- Hospital Management System
-- Database: Microsoft SQL Server
-- Original learning project retrieved from the shared SQL Fiddle.
-- Personal-looking sample details have been replaced with fictional demo values
-- before preparing this file for a public GitHub repository.

-- =========================================================
-- 1. DEPARTMENT TABLE
-- =========================================================
CREATE TABLE department (
    dept_id INT PRIMARY KEY IDENTITY(501,1),
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO department(dept_name) VALUES ('cardiology');
INSERT INTO department(dept_name) VALUES ('neurology');
INSERT INTO department(dept_name) VALUES ('dermatology'), ('dentistry');

SELECT * FROM department;

-- =========================================================
-- 2. DOCTOR TABLE
-- =========================================================
CREATE TABLE doctor (
    doc_id INT PRIMARY KEY IDENTITY(101,1),
    doc_fname VARCHAR(50) NOT NULL,
    doc_mname VARCHAR(50),
    doc_lname VARCHAR(50),
    doc_sal FLOAT,
    doc_city VARCHAR(50) DEFAULT 'Jodhpur',
    doc_state VARCHAR(50) DEFAULT 'Rajasthan',
    doc_dob DATE,
    doc_specialization VARCHAR(50),
    doc_phno VARCHAR(10) CHECK (doc_phno NOT LIKE '%[^0-9]%'),
    doc_dept INT,
    doc_gen CHAR,
    FOREIGN KEY (doc_dept) REFERENCES department(dept_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

INSERT INTO doctor
(doc_fname, doc_mname, doc_lname, doc_gen, doc_sal, doc_city, doc_state,
 doc_dob, doc_specialization, doc_phno, doc_dept)
VALUES
('Aarav', NULL, 'Mehta', 'm', 80000, DEFAULT, DEFAULT, '1987-04-27',
 'Cardiologist', '9000000001', 501);

INSERT INTO doctor
(doc_fname, doc_mname, doc_lname, doc_gen, doc_sal, doc_city, doc_state,
 doc_dob, doc_specialization, doc_phno, doc_dept)
VALUES
('Rohan', 'Kumar', 'Sharma', 'm', 75000, 'Udaipur', DEFAULT, '1985-06-15',
 'Neurologist', '9000000002', 502),
('Neha', NULL, 'Verma', 'f', 68000, 'Jaipur', DEFAULT, '1990-11-20',
 'Dermatologist', '9000000003', 503);

INSERT INTO doctor
(doc_fname, doc_mname, doc_lname, doc_gen, doc_sal, doc_city, doc_state,
 doc_dob, doc_specialization, doc_phno, doc_dept)
VALUES
('Arjun', 'Singh', 'Rajput', 'm', 82000, DEFAULT, DEFAULT, '1982-03-10',
 'Dentist', '9000000004', 504),
('Pooja', 'Kumari', 'Mehta', 'f', 70000, 'Kota', 'Rajasthan', '1988-08-25',
 'Cardiologist', '9000000005', 501);

SELECT COUNT(*) AS total_records FROM doctor;
SELECT * FROM doctor;

-- =========================================================
-- 3. PATIENT TABLE
-- =========================================================
CREATE TABLE patient (
    pat_id INT PRIMARY KEY IDENTITY(1001,2),
    pat_fname VARCHAR(50) NOT NULL,
    pat_lname VARCHAR(50),
    pat_city VARCHAR(50) DEFAULT 'Jodhpur',
    pat_state VARCHAR(50) DEFAULT 'Rajasthan',
    pat_age INT,
    pat_gender CHAR(1),
    pat_disease VARCHAR(50),
    pat_phno VARCHAR(10) CHECK (pat_phno NOT LIKE '%[^0-9]%')
);

INSERT INTO patient
(pat_fname, pat_lname, pat_city, pat_state, pat_age, pat_gender, pat_disease, pat_phno)
VALUES
('Rahul', 'Sharma', DEFAULT, DEFAULT, 45, 'M', 'Diabetes', '9111111111'),
('Priya', 'Verma', 'Jaipur', DEFAULT, 32, 'F', 'Migraine', '9222222222');

INSERT INTO patient
(pat_fname, pat_lname, pat_city, pat_state, pat_age, pat_gender, pat_disease, pat_phno)
VALUES
('Amit', 'Singh', 'Ahmedabad', 'Gujarat', 58, 'M', 'Hypertension', '9333333333'),
('Neha', 'Mehta', 'Udaipur', 'Rajasthan', 27, 'F', 'Asthma', '9444444444');

SELECT * FROM patient;

-- =========================================================
-- 4. APPOINTMENT TABLE
-- =========================================================
CREATE TABLE appointment (
    app_id VARCHAR(5) PRIMARY KEY,
    app_schedule DATETIME
);

-- ALTER command: adding foreign keys
ALTER TABLE appointment ADD pat_id INT, doc_id INT;

ALTER TABLE appointment
ADD FOREIGN KEY (doc_id) REFERENCES doctor(doc_id)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE appointment
ADD FOREIGN KEY (pat_id) REFERENCES patient(pat_id)
    ON UPDATE CASCADE ON DELETE CASCADE;

INSERT INTO appointment (app_id, app_schedule, pat_id, doc_id)
VALUES
('app01', '2026-09-15 10:00:00', 1001, 101),
('app02', '2026-09-15 11:30:00', 1007, 102);

INSERT INTO appointment (app_id, app_schedule, pat_id, doc_id)
VALUES
('app03', '2026-09-16 09:30:00', 1003, 103),
('app04', '2026-09-16 12:00:00', 1005, 104);

SELECT * FROM appointment;

-- =========================================================
-- 5. BASIC SQL QUERIES
-- =========================================================
SELECT * FROM patient;
SELECT * FROM patient WHERE pat_age > 30;
SELECT * FROM doctor WHERE doc_gen = 'f';
SELECT * FROM doctor WHERE doc_dept = 501;
SELECT * FROM doctor WHERE doc_sal > 50000 AND doc_city = 'jodhpur';
SELECT * FROM patient ORDER BY pat_age;
SELECT * FROM doctor WHERE doc_fname LIKE 'p%';

UPDATE patient SET pat_age = 40 WHERE pat_id = 1001;
SELECT * FROM patient WHERE pat_id = 1001;

-- Without NULL handling: NULL middle name makes the complete name NULL
SELECT doc_fname + ' ' + doc_mname + ' ' + doc_lname AS doc_name
FROM doctor;

-- With NULL handling: COALESCE() replaces NULL with an empty string
SELECT doc_fname + ' ' + COALESCE(doc_mname + ' ', '') + doc_lname AS doc_name
FROM doctor;

-- Display full name using CONCAT()
SELECT CONCAT(doc_fname, ' ', doc_mname, ' ', doc_lname) AS full_name
FROM doctor;

-- Display full name using CONCAT_WS()
SELECT CONCAT_WS(' ', doc_fname, doc_mname, doc_lname) AS full_name
FROM doctor;

DELETE FROM patient WHERE pat_city = 'jaipur';
SELECT * FROM patient;
SELECT * FROM appointment;

-- =========================================================
-- 6. AGGREGATE FUNCTIONS, GROUP BY AND HAVING
-- =========================================================
SELECT COUNT(*) AS total_doctors FROM doctor;
SELECT pat_city, COUNT(*) AS patient FROM patient GROUP BY pat_city;

-- Data insertion in patient table
INSERT INTO patient
VALUES
('Khushi', 'Prajapat', 'Jodhpur', 'Rajasthan', 23, 'F', 'Asthma', '9555555555'),
('Harshit', 'Chauhan', 'Jodhpur', 'Rajasthan', 45, 'M', 'Cancer', '9666666666');

-- 1. COUNT(*) counts all rows, including NULL values.
SELECT pat_city, COUNT(*) AS no_of_patient
FROM patient
GROUP BY pat_city
HAVING COUNT(*) > 2;

-- 2. COUNT(pat_city) ignores NULL values.
SELECT pat_city, COUNT(pat_city) AS no_of_patient
FROM patient
GROUP BY pat_city
HAVING COUNT(pat_city) > 2;

-- 3. COUNT(pat_id) counts patient IDs after excluding NULL cities.
SELECT pat_city, COUNT(pat_id) AS no_of_patient
FROM patient
WHERE pat_city IS NOT NULL
GROUP BY pat_city
HAVING COUNT(pat_id) > 2;

-- Data insertion in appointment table
INSERT INTO appointment (app_id, app_schedule, pat_id, doc_id)
VALUES
('app05', '2026-09-23 10:00', 1001, 105),
('app06', '2026-09-23 11:00', 1005, 105),
('app07', '2026-09-23 12:00', 1007, 103),
('app08', '2026-09-24 12:00', 1009, 102);

SELECT doc_id, COUNT(pat_id) AS no_of_patients
FROM appointment
GROUP BY doc_id
HAVING COUNT(pat_id) >= 2;

-- Patient table queries
SELECT * FROM patient;

SELECT pat_gender, AVG(pat_age) AS average_age
FROM patient
GROUP BY pat_gender;

SELECT COUNT(*) AS female_patient
FROM patient
WHERE pat_gender = 'f';

SELECT doc_dept, AVG(doc_sal) AS average_salary
FROM doctor
GROUP BY doc_dept;

-- Before increment
SELECT doc_id, doc_sal FROM doctor;

UPDATE doctor SET doc_sal = doc_sal * 1.05;
-- doc_sal = doc_sal + (doc_sal * 5 / 100)

-- After increment
SELECT doc_id, doc_sal FROM doctor;

-- =========================================================
-- 7. JOINS
-- =========================================================
SELECT
    CONCAT(p.pat_fname, ' ', p.pat_lname) AS pat_name,
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doc_name
FROM patient AS p
INNER JOIN appointment AS a ON p.pat_id = a.pat_id
INNER JOIN doctor AS d ON a.doc_id = d.doc_id;

SELECT
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doc_name,
    de.dept_name
FROM doctor AS d
INNER JOIN department AS de ON d.doc_dept = de.dept_id;

SELECT
    CONCAT(p.pat_fname, ' ', p.pat_lname) AS pat_name,
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doc_name,
    a.app_schedule AS app_detail
FROM patient AS p
INNER JOIN appointment AS a ON p.pat_id = a.pat_id
INNER JOIN doctor AS d ON a.doc_id = d.doc_id;

INSERT INTO doctor
(doc_fname, doc_mname, doc_lname, doc_gen, doc_sal, doc_city, doc_state,
 doc_dob, doc_specialization, doc_phno, doc_dept)
VALUES
('Raj', NULL, 'Vyas', 'm', 45000, 'Jodhpur', DEFAULT, '1985-06-15',
 'Neurologist', '9777777777', 502);

SELECT
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doc_name,
    CONCAT(p.pat_fname, ' ', p.pat_lname) AS pat_name
FROM doctor AS d
LEFT JOIN appointment AS a ON d.doc_id = a.doc_id
LEFT JOIN patient AS p ON a.pat_id = p.pat_id;

SELECT
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doc_name,
    COUNT(a.doc_id) AS total_appointments
FROM doctor AS d
INNER JOIN appointment AS a ON d.doc_id = a.doc_id
GROUP BY d.doc_id, d.doc_fname, d.doc_mname, d.doc_lname
HAVING COUNT(a.doc_id) > 1;

SELECT
    CONCAT(p.pat_fname, ' ', p.pat_lname) AS 'cardiology department patients'
FROM patient AS p
INNER JOIN appointment AS a ON p.pat_id = a.pat_id
INNER JOIN doctor AS d ON a.doc_id = d.doc_id
WHERE d.doc_specialization = 'Cardiologist'
GROUP BY p.pat_fname, p.pat_lname;

SELECT
    CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) AS doctor_name,
    de.dept_name,
    d.doc_sal
FROM doctor AS d
INNER JOIN department AS de ON d.doc_dept = de.dept_id
WHERE de.dept_name = 'Cardiology';

SELECT
    CONCAT(p.pat_fname, ' ', p.pat_lname) AS [Dr. Sharma's Patients]
FROM patient AS p
INNER JOIN appointment AS a ON p.pat_id = a.pat_id
INNER JOIN doctor AS d ON a.doc_id = d.doc_id
WHERE CONCAT(d.doc_fname, ' ', d.doc_mname, ' ', d.doc_lname) = 'Rohan Kumar Sharma';

-- =========================================================
-- 8. VIEWS
-- =========================================================
GO
CREATE VIEW doc_depart AS
SELECT doc_id, doc_sal FROM doctor;
GO

SELECT * FROM doc_depart;

GO
CREATE VIEW Doctor_Department AS
SELECT d.doc_id, dp.dept_name
FROM doctor AS d
INNER JOIN department AS dp ON d.doc_dept = dp.dept_id;
GO

SELECT * FROM Doctor_Department;

-- =========================================================
-- 9. STORED PROCEDURES
-- =========================================================

-- 1. SELECT
GO
CREATE PROCEDURE show_dept
AS
BEGIN
    SELECT * FROM department;
END
GO

EXEC show_dept;

-- 2. INPUT (single)
GO
CREATE PROCEDURE show_doc @id INT
AS
BEGIN
    SELECT doc_fname FROM doctor WHERE doc_id = @id;
END
GO

EXEC show_doc 101;

-- 3. INPUT (multiple)
GO
CREATE PROCEDURE doctor_dept @dept_id INT, @salary INT
AS
BEGIN
    SELECT *
    FROM doctor
    WHERE (doc_dept = @dept_id) AND (doc_sal > @salary);
END
GO

EXEC doctor_dept 501, 70000;

-- 4. INSERT
GO
CREATE PROCEDURE add_dept @name VARCHAR(50)
AS
BEGIN
    INSERT INTO department(dept_name) VALUES (@name);
    SELECT * FROM department WHERE dept_name = @name;
END
GO

EXEC add_dept 'emergency';

-- 5. UPDATE
GO
CREATE PROCEDURE update_dept @id INT, @name VARCHAR(50)
AS
BEGIN
    UPDATE department SET dept_name = @name WHERE dept_id = @id;
    SELECT * FROM department WHERE dept_id = @id;
END
GO

EXEC update_dept 505, 'emergency care';

-- 6. DELETE
GO
CREATE PROCEDURE delete_dept @id INT
AS
BEGIN
    DELETE FROM department WHERE dept_id = @id;
    SELECT * FROM department;
END
GO

EXECUTE delete_dept 505;

-- 7. IF-ELSE
GO
CREATE PROCEDURE check_dept @id INT
AS
BEGIN
    IF EXISTS (SELECT * FROM department WHERE dept_id = @id)
    BEGIN
        PRINT 'department found';
        SELECT * FROM department WHERE dept_id = @id;
    END
    ELSE
    BEGIN
        PRINT 'department not found';
    END
END
GO

EXEC check_dept 501;
GO
EXEC check_dept 505;

-- 8. TRY-CATCH
GO
CREATE PROCEDURE exc_handling @id INT
AS
IF EXISTS (SELECT 1 FROM doctor WHERE doc_id = @id)
BEGIN
    BEGIN TRY
        SELECT doc_id, doc_sal / 0 FROM doctor WHERE doc_id = @id;
    END TRY
    BEGIN CATCH
        PRINT 'something went wrong!';
        PRINT ERROR_MESSAGE();
    END CATCH
END
ELSE
BEGIN
    PRINT 'record not exists';
END
GO

EXEC exc_handling 101;
GO
EXEC exc_handling 201;

-- 9. OUTPUT
GO
CREATE PROCEDURE get_doc_sal @id INT, @sal INT OUTPUT
AS
BEGIN
    SELECT @sal = doc_sal FROM doctor WHERE doc_id = @id;
END
GO

DECLARE @result INT;
EXEC get_doc_sal @id = 101, @sal = @result OUTPUT;
SELECT @result + 5000 AS Salary_With_Bonus;

-- 10. RETURN
GO
CREATE PROCEDURE check_sal @id INT
AS
IF EXISTS (SELECT 1 FROM doctor WHERE (@id = doc_id) AND (doc_sal > 50000))
BEGIN
    PRINT 'YES';
    RETURN 1;
END
ELSE
BEGIN
    PRINT 'NO';
    RETURN 0;
END
GO

DECLARE @sal INT;
EXEC @sal = check_sal 101;
SELECT @sal AS salary_more_than_50000;

-- =========================================================
-- 10. FUNCTIONS
-- =========================================================

-- Scalar function
GO
CREATE FUNCTION sal_category (@doc_id INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @salary FLOAT;

    SELECT @salary = doc_sal
    FROM doctor
    WHERE doc_id = @doc_id;

    IF (@salary > 50000)
    BEGIN
        RETURN 'High Salary';
    END
    ELSE
    BEGIN
        RETURN 'Low Salary';
    END

    RETURN NULL;
END;
GO

SELECT dbo.sal_category(101) AS Salary_Category;

-- Table-valued function
GO
CREATE FUNCTION get_doctors (@dept_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT doc_id, doc_fname, doc_sal
    FROM doctor
    WHERE doc_dept = @dept_id
);
GO

SELECT * FROM dbo.get_doctors(501);
