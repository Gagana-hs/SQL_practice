--1. TABLE
CREATE TABLE employees (
    emp_id NUMBER,
    emp_name VARCHAR2(50),
    salary NUMBER,
    department VARCHAR2(50)
);

INSERT INTO employees VALUES (1, 'Amit', 30000, 'HR');
INSERT INTO employees VALUES (2, 'Neha', 50000, 'IT');
INSERT INTO employees VALUES (3, 'Raj', 40000, 'Finance');
COMMIT;

SELECT * FROM employees;


--Calculate annual salary
CREATE OR REPLACE FUNCTION get_annual_salary(p_salary NUMBER)
RETURN NUMBER
IS 
BEGIN
    RETURN p_salary * 12;
END;

select get_annual_salary(36) from dual;

SELECT emp_id, emp_name, salary, get_annual_salary(salary) as anuual_salary
FROM employees;

--Calculate bonus
CREATE OR REPLACE FUNCTION calculate_bonus(p_salary NUMBER)
RETURN NUMBER
IS
BEGIN
    IF p_salary > 40000 THEN
        RETURN p_salary * 0.20;
    ELSE
        RETURN p_salary * 0.10;
    END IF;
END;

SELECT emp_id, emp_name, salary, calculate_bonus(salary) as bonus 
FROM employees;

--Get department
CREATE OR REPLACE FUNCTION get_department(p_emp_id NUMBER)
RETURN VARCHAR2
IS 
    v_dept VARCHAR2(50);
BEGIN 
    SELECT department INTO v_dept 
    FROM employees 
    WHERE emp_id = p_emp_id;

    RETURN v_dept;
END;

SELECT emp_name, get_department(emp_id) as dept
FROM employees;


--Calling function in where clause
SELECT emp_name, salary
FROM employees
WHERE calculate_bonus(salary) > 5000;

--Function returnig string
CREATE OR REPLACE FUNCTION salary_grade(p_salary NUMBER)
RETURN VARCHAR2 
IS 
BEGIN 
    IF p_salary >= 50000 THEN 
        RETURN 'HIGH';
    ELSIF p_salary >= 30000 and p_salary <50000 THEN 
        RETURN 'MEDIUM';
    ELSE 
        RETURN 'LOW';
    END IF;
END;


SELECT emp_id, emp_name, salary, salary_grade(salary) as salary_grade 
FROM employees;





--2. TABLE
CREATE TABLE orders (
    order_id NUMBER,
    customer_id NUMBER,
    amount NUMBER
);


INSERT INTO orders VALUES(1, 100, 2000);
INSERT INTO orders VALUES(2, 101, 1500);
INSERT INTO orders VALUES(3, 102, 5000);
INSERT INTO orders VALUES(4, 103, 500);
INSERT INTO orders VALUES(5, 104, 1600);
commit;

select * from orders;

--Calculate diScount
CREATE OR REPLACE FUNCTION get_discount(p_amount NUMBER)
RETURN NUMBER 
IS 
BEGIN 
    IF p_amount >= 5000 THEN 
        RETURN p_amount * 0.15;
    ELSIF p_amount >= 2000 and p_amount < 50000 THEN 
        RETURN p_amount * 0.10;
    ELSE 
        RETURN p_amount * 0.05;
    END IF; 
END;

SELECT order_id, amount,
       get_discount(amount) AS discount,
       amount - get_discount(amount) AS final_amount
FROM orders;


--3. TABLE
CREATE TABLE accounts (
    acc_id NUMBER,
    balance NUMBER,
    account_type VARCHAR2(20)
);

INSERT INTO accounts VALUES(111, 50000, 'SAVINGS');
INSERT INTO accounts VALUES(112, 25000, 'SAVINGS');
INSERT INTO accounts VALUES(113, 30000, 'CURRENT');
INSERT INTO accounts VALUES(114, 15000, 'CURRENT');
INSERT INTO accounts VALUES(115, 10000, 'SAVINGS');
COMMIT;

SELECT * FROM accounts;

--Calculate interest
CREATE OR REPLACE FUNCTION calculate_interest (
    p_balance NUMBER,
    p_account_type VARCHAR2
)
RETURN NUMBER 
IS 
BEGIN 
    IF p_account_type = 'SAVINGS' THEN 
        RETURN p_balance * 0.04;
    ELSIF p_account_type = 'CURRENT' THEN 
        RETURN p_balance * 0.02;
    ELSE
        RETURN 0;
    END IF;
END;

SELECT acc_id,
       balance,
       calculate_interest(balance, account_type) AS interest
FROM accounts;


--4. TABLE (Data masking)
CREATE TABLE customers (
    cust_id NUMBER,
    phone VARCHAR2(15)
);

INSERT INTO customers VALUES (101, '1234567890');
INSERT INTO customers VALUES (102, '1234560987');
INSERT INTO customers VALUES (103, '1234561234');
INSERT INTO customers VALUES (104, '1234567632');
commit;

SELECT * FROM CUSTOMERS;


CREATE OR REPLACE FUNCTION mask_phone(p_phone VARCHAR2)
RETURN VARCHAR2
IS
BEGIN
    RETURN 'XXXXXX' || SUBSTR(p_phone, -4);
END;

SELECT cust_id,
       mask_phone(phone) AS masked_phone
FROM customers;