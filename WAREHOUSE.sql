-- ============================================================
-- CREATE DATABASE
-- CREATE A DATABASE NAMED WAREHOUSES.
-- ============================================================

DROP DATABASE IF EXISTS WAREHOUSES;
CREATE DATABASE WAREHOUSES;
USE WAREHOUSES;

-- ============================================================
-- CREATE CUSTOMER TABLE
-- Create a CUSTOMER table to store customer details.
-- ============================================================

CREATE TABLE CUSTOMER (
    C_ID INT(4),
    C_NAME VARCHAR(15),
    CITY VARCHAR(20),
    PRIMARY KEY (C_ID)
);


-- ============================================================
-- DESCRIBE CUSTOMER TABLE
-- Display the structure of the CUSTOMER table.
-- ============================================================

DESC CUSTOMER;

-- ============================================================
-- CREATE ORDERS TABLE
-- Create an ORDERS table to store order details.
-- ============================================================

CREATE TABLE ORDERS (
    O_ID INT(3),
    O_DATE DATE,
    C_ID INT(3),
    O_AMT INT(6),
    PRIMARY KEY (O_ID),
    FOREIGN KEY (C_ID) REFERENCES CUSTOMER(C_ID)
);

-- ============================================================
-- DESCRIBE ORDERS TABLE
-- Display the structure of the ORDERS table.
-- ============================================================

DESC ORDERS;

-- ============================================================
-- CREATE ORDER_ITEM TABLE
-- Create an ORDER_ITEM table to store order item details.
-- ============================================================

CREATE TABLE ORDER_ITEM (
    O_ID INT(3),
    ITEM_ID INT(3),
    QUANTITY INT(5),
    PRIMARY KEY (ITEM_ID),
    FOREIGN KEY (O_ID) REFERENCES ORDERS(O_ID)
);

-- ============================================================
-- DESCRIBE ORDER_ITEM TABLE
-- Display the structure of the ORDER_ITEM table.
-- ============================================================

DESC ORDER_ITEM;

-- ============================================================
-- CREATE ITEM TABLE
-- Create an ITEM table to store item details.
-- ============================================================

CREATE TABLE ITEM (
    ITEM_ID INT(3),
    UNIT_PRICE INT(6),
    PRIMARY KEY (ITEM_ID)
);

-- ============================================================
-- DESCRIBE ITEM TABLE
-- Display the structure of the ITEM table.
-- ============================================================

DESC ITEM;

-- ============================================================
-- CREATE WAREHOUSE TABLE
-- Create a WAREHOUSE table to store warehouse details.
-- ============================================================

CREATE TABLE WAREHOUSE (
    W_ID VARCHAR(10),
    CITY VARCHAR(50),
    PRIMARY KEY (W_ID)
);

-- ============================================================
-- DESCRIBE WAREHOUSE TABLE
-- Display the structure of the WAREHOUSE table.
-- ============================================================

DESC WAREHOUSE;

-- ============================================================
-- CREATE SHIPMENT TABLE
-- Create a SHIPMENT table to store shipment details.
-- ============================================================

CREATE TABLE SHIPMENT (
    O_ID INT(3),
    W_ID VARCHAR(10),
    SHIP_DATE DATE,
    FOREIGN KEY (O_ID) REFERENCES ORDERS(O_ID),
    FOREIGN KEY (W_ID) REFERENCES WAREHOUSE(W_ID)
);

-- ============================================================
-- DESCRIBE SHIPMENT TABLE
-- Display the structure of the SHIPMENT table.
-- ============================================================

DESC SHIPMENT;

-- ============================================================
-- INSERT RECORDS INTO CUSTOMER TABLE
-- Insert customer details into the CUSTOMER table.
-- ============================================================

INSERT INTO CUSTOMER VALUES
(101, 'ARPITHA', 'MYSORE'),
(102, 'SUMITHA', 'BANGALORE'),
(103, 'SURESH', 'MYSORE'),
(104, 'SITA', 'MANGALORE'),
(105, 'GEETHA', 'HASSAN');

-- ============================================================
-- DISPLAY CUSTOMER TABLE
-- Retrieve all records from the CUSTOMER table.
-- ============================================================

SELECT * FROM CUSTOMER;

-- ============================================================
-- INSERT RECORDS INTO ORDERS TABLE
-- Insert order details into the ORDERS table.
-- ============================================================

INSERT INTO ORDERS VALUES
(201, '2026-11-21', 101, 2000),
(202, '2026-11-26', 102, 2020),
(203, '2026-11-20', 103, 200),
(204, '2026-11-20', 104, 4000),
(205, '2026-11-23', 105, 100);

-- ============================================================
-- DISPLAY ORDERS TABLE
-- Retrieve all records from the ORDERS table.
-- ============================================================

SELECT * FROM ORDERS;

-- ============================================================
-- INSERT RECORDS INTO ORDER_ITEM TABLE
-- Insert order item details into the ORDER_ITEM table.
-- ============================================================

INSERT INTO ORDER_ITEM VALUES
(201, 301, 5),
(202, 302, 6),
(203, 303, 7),
(204, 304, 2),
(205, 305, 4);

-- ============================================================
-- DISPLAY ORDER_ITEM TABLE
-- Retrieve all records from the ORDER_ITEM table.
-- ============================================================

SELECT * FROM ORDER_ITEM;

-- ============================================================
-- INSERT RECORDS INTO ITEM TABLE
-- Insert item details into the ITEM table.
-- ============================================================

INSERT INTO ITEM VALUES
(301, 2000),
(302, 2020),
(303, 200),
(304, 4000),
(305, 100);

-- ============================================================
-- DISPLAY ITEM TABLE
-- Retrieve all records from the ITEM table.
-- ============================================================

SELECT * FROM ITEM;

-- ============================================================
-- INSERT RECORDS INTO WAREHOUSE TABLE
-- Insert warehouse details into the WAREHOUSE table.
-- ============================================================

INSERT INTO WAREHOUSE VALUES
('W1', 'MYSORE'),
('W2', 'DELHI'),
('W3', 'BANGALORE'),
('W4', 'MANGALORE'),
('W5', 'HASSAN');

-- ============================================================
-- DISPLAY WAREHOUSE TABLE
-- Retrieve all records from the WAREHOUSE table.
-- ============================================================

SELECT * FROM WAREHOUSE;

-- ============================================================
-- INSERT RECORDS INTO SHIPMENT TABLE
-- Insert shipment details into the SHIPMENT table.
-- ============================================================

INSERT INTO SHIPMENT VALUES
(201, 'W1', '2026-11-22'),
(202, 'W2', '2026-11-27'),
(203, 'W3', '2026-11-23'),
(204, 'W4', '2026-11-24'),
(205, 'W5', '2026-11-21');

-- ============================================================
-- DISPLAY SHIPMENT TABLE
-- Retrieve all records from the SHIPMENT table.
-- ============================================================

SELECT * FROM SHIPMENT;

-- ============================================================
-- LIST THE ORDER ID AND SHIPMENT DATE FOR ALL
-- ORDERS SHIPPED FROM WAREHOUSE W2.
-- ============================================================

SELECT O_ID, SHIP_DATE
FROM SHIPMENT
WHERE W_ID = 'W2';


-- ============================================================
-- LIST THE WAREHOUSE INFORMATION ALONG WITH
-- THE CUSTOMER NAME WHO ORDERED THE SUPPLIED ITEMS.
-- ============================================================

SELECT DISTINCT W.W_ID, W.CITY, C.C_NAME
FROM WAREHOUSE W, SHIPMENT S, ORDERS O, CUSTOMER C
WHERE W.W_ID = S.W_ID
AND S.O_ID = O.O_ID
AND O.C_ID = C.C_ID;


-- ============================================================
-- LIST THE ORDERS THAT WERE NOT SHIPPED WITHIN
-- 30 DAYS OF ORDERING.
-- ============================================================

SELECT O.*
FROM ORDERS O
JOIN SHIPMENT S
ON O.O_ID = S.O_ID
WHERE DATEDIFF(S.SHIP_DATE, O.O_DATE) > 30;

-- ============================================================
-- LIST THE WAREHOUSE INFORMATION FROM WHICH THE
-- CUSTOMER NAME WHO ARE SUPPLIED IN ORDERS BUT
-- ORDER ID WAREHOUSE.
-- ============================================================

SELECT DISTINCT W.W_ID, W.CITY, C.C_NAME, O.O_ID
FROM WAREHOUSE W, SHIPMENT S, ORDERS O, CUSTOMER C
WHERE W.W_ID = S.W_ID
AND S.O_ID = O.O_ID
AND O.C_ID = C.C_ID;