--Before insert trigger
--Validate salary before inserting

CREATE OR REPLACE TRIGGER check_salary
BEFORE INSERT ON employees 
FOR EACH ROW
BEGIN 
    IF: NEW.salary < 10000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary too low');
    END IF;
END;

INSERT INTO employees VALUES(6, 'Gagana', 55000, 'IT');

INSERT INTO employees VALUES(7, 'Lubdha', 9000, 'Finance');

SELECT * FROM EMPLOYEES;

--After insert trigger
--Log employee creation

CREATE TABLE emp_log (
    log_id NUMBER,
    message VARCHAR2(100)
);

CREATE OR REPLACE TRIGGER log_employee 
AFTER INSERT ON employees 
FOR EACH ROW
BEGIN 
    INSERT INTO emp_log 
    VALUES(:NEW.emp_id, 'Employee added');
END;

INSERT INTO employees VALUES(7, 'Lubdha', 25000, 'Finance');
INSERT INTO employees VALUES(8, 'Shankar', 65000, 'HR');
INSERT INTO employees VALUES(5, 'Theja', 70000, 'HR');

SELECT * FROM employees;

SELECT * FROM emp_log;


--BEFORE UPDATE Trigger
--Restrict salary reduction

CREATE OR REPLACE TRIGGER prevent_salary_cut
BEFORE UPDATE ON employees 
FOR EACH ROW
BEGIN 
    IF :NEW.salary < :OLD.salary THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be reduced');
    END IF;
END;

UPDATE employees SET salary = 20000 WHERE emp_id = 3;

--AFTER DELETE Trigger
--Keep audit record

CREATE TABLE emp_delete_log(
    emp_id NUMBER,
    deleted_on DATE
);

CREATE OR REPLACE TRIGGER delete_log 
AFTER DELETE ON employees 
FOR EACH ROW 
BEGIN 
    INSERT INTO emp_delete_log 
    VALUES (:OLD.emp_id, sysdate);
END;

DELETE FROM employees WHERE emp_id = 3;

SELECT * FROM emp_delete_log;


--Trigger Without FOR EACH ROW (Statement Level)

CREATE OR REPLACE TRIGGER emp_statement_trigger
AFTER INSERT ON employees
BEGIN
    DBMS_OUTPUT.PUT_LINE('Data inserted');
END;

INSERT INTO employees VALUES (3, 'GAGANA', 36000, 'IT');