-- ============================================================
-- CREATE DATABASE
-- Create a database named SALESPERSON.
-- ============================================================

DROP DATABASE IF EXISTS SALESPERSON;

CREATE DATABASE SALESPERSON;
USE SALESPERSON;

-- ============================================================
-- CREATE SALE TABLE
-- Create a SALE table to store salesperson details.
-- ============================================================

CREATE TABLE SALE (
    SSN VARCHAR(10),
    NAME VARCHAR(10),
    START_YEAR INT(4),
    DEPT_NO INT(3),
    PRIMARY KEY (SSN)
);

-- ============================================================
-- DESCRIBE SALE TABLE
-- Display the structure and details of columns in the SALE table.
-- ============================================================

DESC SALE;

-- ============================================================
-- CREATE TRIP TABLE
-- Create a TRIP table to store salesperson travel details.
-- ============================================================

CREATE TABLE TRIP (
    SSN VARCHAR(10),
    FROM_CITY VARCHAR(30),
    TO_CITY VARCHAR(30),
    DEPARTURE_DATE DATE,
    RETURN_DATE DATE,
    TRIP_ID INT(4),
    PRIMARY KEY (TRIP_ID),
    FOREIGN KEY (SSN) REFERENCES SALE(SSN)
);



-- ============================================================
-- DESCRIBE TRIP TABLE
-- Display the structure and details of columns in the TRIP table.
-- ============================================================

DESC TRIP;

-- ============================================================
-- CREATE EXPENSES TABLE
-- Create an EXPENSES table to store trip expense details.
-- ============================================================

CREATE TABLE EXPENSES(
    TRIP_ID INT(4),
    ACCOUNT_ID INT(5),
    AMOUNT INT(6),
    FOREIGN KEY (TRIP_ID) REFERENCES TRIP(TRIP_ID)
);

-- ============================================================
-- DESCRIBE EXPENSES TABLE
-- Display the structure and details of columns in the EXPENSES table.
-- ============================================================

DESC EXPENSES;

-- ============================================================
-- INSERT RECORDS INTO SALE TABLE
-- Insert salesperson details into the SALE table.
-- ============================================================

INSERT INTO SALE VALUES
('SS01','HARI','2020', 01),
('SS02', 'HARSHA','2021',02),
('SS03','MOKSHA','2022',01),
('SS04','SHASHANK','2021',02),
('SS05','RAHUL','2022',03);

-- ============================================================
-- DISPLAY SALE TABLE
-- Retrieve all records from the SALE table.
-- ============================================================

SELECT * FROM SALE;

-- ============================================================
-- INSERT RECORDS INTO TRIP TABLE
-- Insert travel details into the TRIP table.
-- ============================================================

INSERT INTO TRIP VALUES 
('SS01','MYSORE','BENGALURU','2026-11-12','2026-11-14',101),
('SS02','MYSORE','DELHI','2026-11-14','2026-11-20',102),
('SS03','BENGALURU','SAN FRANCISCO','2026-10-25','2026-11-20',103),
('SS04','MYSORE','SAN FRANCISCO','2026-11-18','2026-12-12',104),
('SS05','HASSAN','MUMBAI','2026-11-15','2026-11-27',105);

-- ============================================================
-- DISPLAY TRIP TABLE
-- Retrieve all records from the TRIP table.
-- ============================================================

SELECT * FROM TRIP;

-- ============================================================
-- INSERT RECORDS INTO EXPENSES TABLE
-- Insert expense details into the EXPENSES table.
-- ============================================================

INSERT INTO EXPENSES VALUES
(101,11,5000),
(102,22,10000),
(103,33,25000),
(104,44,30000),
(105,55,7000);

-- ============================================================
-- DISPLAY EXPENSES TABLE
-- Retrieve all records from the EXPENSES table.
-- ============================================================

SELECT * FROM EXPENSES;


-- ============================================================
-- Q1:DISPLAY TRIP DETAILS WHERE EXPENSES EXCEED 5000
-- Retrieve all attributes of trips whose expense amount
-- is greater than Rs. 5000.
-- ============================================================

SELECT * FROM TRIP
WHERE TRIP_ID IN 
(SELECT TRIP_ID FROM EXPENSES GROUP BY TRIP_ID HAVING SUM(AMOUNT)>5000);

SELECT TRIP.*
FROM TRIP
JOIN EXPENSES
ON TRIP.TRIP_ID = EXPENSES.TRIP_ID
WHERE EXPENSES.AMOUNT > 5000;

-- ============================================================
-- DISPLAY SSN AND NAME OF SALESPERSONS WHO TRAVELLED TO
-- SAN FRANCISCO
-- Retrieve SSN and NAME from SALE table for salespersons
-- who travelled to SAN FRANCISCO.
-- ============================================================

SELECT SSN, NAME FROM SALE
WHERE SSN IN
(SELECT SSN FROM TRIP WHERE TO_CITY="SAN FRANCISCO");

-- ============================================================
-- DISPLAY TOTAL TRIP EXPENSES OF SALESPERSON RAHUL
-- Calculate the total expenses increased by the salesperson
-- whose name is RAHUL.
-- ============================================================

SELECT SUM(AMOUNT) FROM EXPENSES
WHERE TRIP_ID = '101';