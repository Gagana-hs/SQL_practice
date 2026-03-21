--Insert data into employees table

CREATE OR REPLACE PROCEDURE add_employee(
    p_id NUMBER,
    p_name VARCHAR2,
    p_salary NUMBER,
    p_dept VARCHAR2
)
IS 
BEGIN 
    INSERT INTO employees 
    VALUES(p_id, p_name, p_salary, p_dept);
    COMMIT;
END;



BEGIN
    add_employee(4, 'Adarsh', 80000, 'IT');
END;

SELECT * FROM employees;

--Update salary

CREATE OR REPLACE PROCEDURE update_salary(
    p_emp_id NUMBER,
    p_increment NUMBER
)
IS 
BEGIN
    UPDATE employees 
    SET salary = salary + p_increment
    WHERE emp_id = p_emp_id;
    COMMIT;
END;

BEGIN 
    update_salary(3,3000);
END;

SELECT * FROM employees;

--Get salary 

CREATE OR REPLACE PROCEDURE get_salary(
    p_emp_id NUMBER, 
    p_salary OUT NUMBER
)
IS 
BEGIN 
    SELECT salary INTO p_salary 
    FROM employees 
    WHERE emp_id = p_emp_id;
END;

DECLARE
    v_salary NUMBER; 
BEGIN 
    get_salary(2, v_salary);
    DBMS_OUTPUT.PUT_LINE('SALARY ' || v_salary);
END;


--Increase salary 

CREATE OR REPLACE PROCEDURE increase_salary(
    p_salary IN OUT NUMBER
)
IS
BEGIN
    p_salary := p_salary + 1000;
END;

DECLARE
    v_sal NUMBER := 30000;
BEGIN
    increase_salary(v_sal);
    DBMS_OUTPUT.PUT_LINE(v_sal);
END;


--Procedure with condition 

CREATE OR REPLACE PROCEDURE give_bonus(
    p_emp_id NUMBER
)
IS 
    v_salary NUMBER;
BEGIN 
    SELECT salary INTO v_salary 
    FROM employees 
    WHERE emp_id = p_emp_id;

    IF v_salary > 50000 THEN 
        UPDATE employees 
        SET salary = salary + 5000
         WHERE emp_id = p_emp_id;
    ELSE 
        UPDATE employees 
        SET salary = salary + 2000
         WHERE emp_id = p_emp_id;
    END IF;
END;

BEGIN 
    give_bonus(4);
END;

SELECT * FROM employees;

--Check account balance

SELECT * FROM accounts;

CREATE OR REPLACE PROCEDURE get_balance(
    p_acc_id NUMBER,
    p_balance OUT NUMBER
)
IS 
BEGIN 
    SELECT balance INTO p_balance 
    FROM accounts 
    WHERE acc_id = p_acc_id;
END;

DECLARE 
    v_balance NUMBER;
BEGIN 
    get_balance(112, v_balance);
    DBMS_OUTPUT.PUT_LINE('BALANCE ' || v_balance);
END;

--Procedure with exception handling 
--Find employee

CREATE OR REPLACE PROCEDURE find_employee(
    p_emp_id NUMBER
)
IS
    v_name employees.emp_name%TYPE;
BEGIN
    SELECT emp_name INTO v_name
    FROM employees
    WHERE emp_id = p_emp_id;

    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found');
END;


BEGIN
    find_employee(2);
END;

BEGIN
    find_employee(12);
END;