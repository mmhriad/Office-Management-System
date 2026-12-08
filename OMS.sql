-- Office Management System
set pagesize 100;
set linesize 1000;

BEGIN
DBMS_OUTPUT.PUT_LINE('Welcome to Office Management System');
END;
/

Create TABLE OMS_Creator (
creator_id NUMBER,
creator_name VARCHAR2(20)
);

CREATE TABLE company (
company_id NUMBER PRIMARY KEY,
c_name VARCHAR2(30),
c_type VARCHAR2(30)
);

desc company;

CREATE TABLE office (
office_id NUMBER PRIMARY KEY,
company_id NUMBER,
o_type VARCHAR2(30),
o_name VARCHAR2(30),
FOREIGN KEY (company_id) REFERENCES company(company_id)
);

desc office;


CREATE TABLE department (
d_id NUMBER PRIMARY KEY,
d_name VARCHAR2(30),
company_id NUMBER,
office_id NUMBER,
FOREIGN KEY (company_id) REFERENCES company(company_id),
FOREIGN KEY (office_id) REFERENCES office(office_id)
);

desc department;


CREATE TABLE board_member (
bm_id NUMBER PRIMARY KEY,
bm_name VARCHAR2(30),
bm_role VARCHAR2(30),
company_id NUMBER,
FOREIGN KEY (company_id) REFERENCES company(company_id)
);

desc board_member;


CREATE TABLE employee (
e_id NUMBER PRIMARY KEY,
e_name VARCHAR2(30),
email VARCHAR2(30),
d_id NUMBER,
FOREIGN KEY (d_id) REFERENCES department(d_id)
);

desc employee;


CREATE TABLE security (
s_id NUMBER PRIMARY KEY,
s_name VARCHAR2(30),
s_email VARCHAR2(30),
e_id NUMBER,
FOREIGN KEY (e_id) REFERENCES employee(e_id)
);

desc security;


CREATE TABLE intern (
i_id NUMBER PRIMARY KEY,
i_name VARCHAR2(30),
i_email VARCHAR2(30),
e_id NUMBER,
FOREIGN KEY (e_id) REFERENCES employee(e_id)
);

desc intern;


CREATE TABLE task (
t_id NUMBER PRIMARY KEY,
t_name VARCHAR2(30),
t_description VARCHAR2(30),
t_status VARCHAR2(30),
e_id NUMBER,
i_id NUMBER,
FOREIGN KEY (e_id) REFERENCES employee(e_id),
FOREIGN KEY (i_id) REFERENCES intern(i_id)
);

desc task;


CREATE TABLE employee_work (
e_id NUMBER,
t_id NUMBER,
FOREIGN KEY (e_id) REFERENCES employee(e_id),
FOREIGN KEY (t_id) REFERENCES task(t_id)
);

desc employee_work;


CREATE TABLE intern_work (
i_id NUMBER,
t_id NUMBER,
FOREIGN KEY (i_id) REFERENCES intern(i_id),
FOREIGN KEY (t_id) REFERENCES task(t_id)
);

desc intern_work;

insert into OMS_Creator values(269, 'Mahmud');
insert into OMS_Creator values(66, 'mhriad');

select*from OMS_Creator;

-- COMPANY
insert into company values(111,'Ambuja','Real State');
insert into company values(112,'Sultan','Food');
insert into company values(113,'Apex','Textile');
insert into company values(114,'Square','Pharma');
insert into company values(115,'Beximco','IT');

select * from company;

-- OFFICE
insert into office values(222,111,'main','Uttara');
insert into office values(223,112,'sub','Tejgaon');
insert into office values(224,113,'main','Banani');
insert into office values(225,114,'sub','Dhanmondi');
insert into office values(226,115,'main','Gulshan');

select * from office;

-- DEPARTMENT
insert into department values(333,'HR',111,222);
insert into department values(334,'Finance',112,223);
insert into department values(335,'IT',113,224);
insert into department values(336,'Marketing',114,225);
insert into department values(337,'Operations',115,226);

select * from department;

-- BOARD MEMBER
insert into board_member values(444,'Mahmud','CEO',111);
insert into board_member values(445,'Mahamood','CFO',112);
insert into board_member values(446,'Kabir','CTO',113);
insert into board_member values(447,'Sultana','COO',114);
insert into board_member values(448,'Farhan','CMO',115);

select * from board_member;

-- EMPLOYEE
insert into employee values(555,'Mohammad','m@gmail.com',333);
insert into employee values(556,'Mohammod','mo@gmail.com',334);
insert into employee values(557,'Ahmad','ahmad@gmail.com',335);
insert into employee values(558,'Rahim','r@gmail.com',336);
insert into employee values(559,'Karim','k@gmail.com',337);

select * from employee;

-- SECURITY
insert into security values(666,'Riad','riad@gmail.com',555);
insert into security values(667,'Rifat','rifat@gmail.com',556);
insert into security values(668,'Tanvir','tanvir@gmail.com',557);
insert into security values(669,'Shakib','shakib@gmail.com',558);
insert into security values(670,'Tamim','tamim@gmail.com',559);

select * from security;

-- INTERN
insert into intern values(777,'sadia','s@gmail.com',555);
insert into intern values(778,'anjum','a@gmail.com',556);
insert into intern values(779,'mim','m@gmail.com',557);
insert into intern values(780,'nusrat','n@gmail.com',558);
insert into intern values(781,'tania','t@gmail.com',559);

select * from intern;

-- TASK
insert into task values(888,'Create PPT','Client final presentaion','incomplete',555,777);
insert into task values(889,'Create DOC','Client final documentation','complete',556,778);
insert into task values(890,'Bug Fix','System issue fix','complete',557,779);
insert into task values(891,'Ad Campaign','Social media promotion','incomplete',558,780);
insert into task values(892,'Audit Report','Financial audit review','incomplete',559,781);

select * from task;

-- EMPLOYEE WORK
insert into employee_work values(555,888);
insert into employee_work values(556,889);
insert into employee_work values(557,890);
insert into employee_work values(558,891);
insert into employee_work values(559,892);

select * from employee_work;

-- INTERN WORK
insert into intern_work values(777,888);
insert into intern_work values(778,889);
insert into intern_work values(779,890);
insert into intern_work values(780,891);
insert into intern_work values(781,892);

select * from intern_work;

-- Update
UPDATE OMS_Creator SET creator_name = 'Hossain' WHERE creator_id = 66;

-- Display
SELECT * FROM OMS_Creator;

-- Alter Table
ALTER TABLE OMS_Creator ADD (creator_email VARCHAR2(30));
SELECT * FROM OMS_Creator;

-- Rename
ALTER TABLE OMS_Creator RENAME COLUMN creator_email TO email;
SELECT * FROM OMS_Creator;
-- Delete
DELETE FROM OMS_Creator WHERE creator_id = 66;

-- Display
SELECT * FROM OMS_Creator;

-- Drop Table
DROP TABLE OMS_Creator;

-- AND
SELECT * FROM task
WHERE e_id = 555 AND t_status = 'incomplete';

-- OR
SELECT * FROM department
WHERE company_id = 111 OR company_id = 112;

-- AND NOT
SELECT * FROM employee
WHERE (d_id = 333 OR d_id = 334) AND NOT e_name = 'Mohammad';

-- Union
SELECT e_name FROM employee
UNION
SELECT i_name FROM intern;

-- Union All
SELECT e_name FROM employee
UNION ALL
SELECT i_name FROM intern;

-- Intersection
SELECT e_id FROM employee
INTERSECT
SELECT e_id FROM security;

-- Minus
SELECT e_id FROM employee
MINUS
SELECT e_id FROM intern;

-- IN
SELECT e_name, email
FROM employee
WHERE d_id IN (333, 334);

-- NOT IN
SELECT t_name, t_status
FROM task
WHERE e_id NOT IN (555);


-- SOME
SELECT c_name
FROM company
WHERE company_id = SOME (SELECT company_id FROM office);

-- ALL
SELECT e_name
FROM employee
WHERE e_id > ALL (SELECT e_id FROM intern WHERE e_id < 556);

-- EXISTS
SELECT e_name FROM employee e WHERE EXISTS (SELECT 1 FROM task t WHERE t.e_id = e.e_id AND t.t_status = 'complete');

-- NOT EXISTS
SELECT e_name FROM employee e WHERE NOT EXISTS (SELECT 1 FROM task t WHERE t.e_id = e.e_id AND t.t_status = 'complete');

-- UNIQUE
SELECT d_name
FROM department
WHERE d_id IN (
SELECT UNIQUE d_id
FROM employee
);


SELECT d_id
FROM employee
GROUP BY d_id
HAVING COUNT(email) = COUNT(DISTINCT email);

-- Wildcard %
SELECT e_name, email
FROM employee
WHERE e_name LIKE 'Moham%';

-- Wildcard _
SELECT bm_name, bm_role
FROM board_member
WHERE bm_role LIKE 'C__';

-- Inner Join
SELECT e.e_name, d.d_name, c.c_name
FROM employee e
INNER JOIN department d ON e.d_id = d.d_id
INNER JOIN company c ON d.company_id = c.company_id;

-- Left Join
SELECT e.e_name, t.t_name
FROM employee e
LEFT JOIN task t ON e.e_id = t.e_id;

-- Right Join
SELECT c.c_name, o.o_name
FROM office o
RIGHT JOIN company c ON o.company_id = c.company_id;

-- Join
SELECT e.e_name, i.i_name
FROM employee e
FULL JOIN intern i ON e.e_id = i.e_id;

-- COUNT()
SELECT COUNT(*) FROM employee;

-- SUM()
SELECT SUM(e_id) FROM employee;

-- AVG()
SELECT AVG(e_id) FROM employee;

-- MAX()
SELECT MAX(company_id) FROM company;

-- MIN()
SELECT MIN(company_id) FROM company;

-- Group By
SELECT d_id, COUNT(e_id) AS total_employees
FROM employee
GROUP BY d_id;

-- Having
SELECT d_id, COUNT(e_id) AS total_employees
FROM employee
GROUP BY d_id
HAVING COUNT(e_id) > 0;

-- Create View
CREATE VIEW Employee_Task_View AS
SELECT e.e_name, d.d_name, t.t_name, t.t_status
FROM employee e
JOIN department d ON e.d_id = d.d_id
JOIN task t ON e.e_id = t.e_id;

-- Use View
SELECT * FROM Employee_Task_View;


BEGIN
DBMS_OUTPUT.PUT_LINE('

PL/SQL Codes
');
END;
/
-- Variable
DECLARE
emp_name VARCHAR2(30);
emp_id NUMBER;
BEGIN
emp_name := 'Mohammad';
emp_id := 555;
DBMS_OUTPUT.PUT_LINE(emp_name);
DBMS_OUTPUT.PUT_LINE(emp_id);
END;
/

-- %TYPE
DECLARE
e_name employee.e_name%TYPE;
BEGIN
SELECT e_name
INTO e_name
FROM employee
WHERE e_id = 555;
DBMS_OUTPUT.PUT_LINE(e_name);
END;
/

-- %ROWTYPE
DECLARE
e1 employee%ROWTYPE;
BEGIN
SELECT * INTO e1 FROM employee
WHERE e_name = 'Mohammad';
DBMS_OUTPUT.PUT_LINE(e1.email);
END;
/

-- IF-ELSE Statement
DECLARE
task_count NUMBER;
BEGIN
SELECT COUNT(*)
INTO task_count
FROM task
WHERE e_id = 555;

IF task_count >= 2 THEN
DBMS_OUTPUT.PUT_LINE('Heavy Workload');
ELSIF task_count = 1 THEN
DBMS_OUTPUT.PUT_LINE('Normal Workload');
ELSE
DBMS_OUTPUT.PUT_LINE('No Tasks Assigned');
END IF;
END;
/

-- Array
DECLARE
TYPE dept_array IS TABLE OF VARCHAR2(30)
INDEX BY PLS_INTEGER;
depts dept_array;
BEGIN
depts(1) := 'HR';
DBMS_OUTPUT.PUT_LINE(depts(1));
END;
/

-- VARRAY
DECLARE
TYPE name_array IS VARRAY(5) OF VARCHAR2(50);
names name_array := name_array(
'Mohammad',
'Mohammod',
'Riad'
);
BEGIN
DBMS_OUTPUT.PUT_LINE(names(1));
END;
/

-- Loop
DECLARE
v_id NUMBER := 111;
BEGIN
LOOP
DBMS_OUTPUT.PUT_LINE(v_id);
v_id := v_id + 1;
EXIT WHEN v_id > 112;
END LOOP;
END;
/

-- While Loop
DECLARE
v_task_id NUMBER := 888;
BEGIN
WHILE v_task_id <= 889 LOOP
DBMS_OUTPUT.PUT_LINE(v_task_id);
v_task_id := v_task_id + 1;
END LOOP;
END;
/

-- 3. For Loop
BEGIN
FOR i IN 777..778 LOOP
DBMS_OUTPUT.PUT_LINE(i);
END LOOP;
END;
/

-- Procedure
CREATE OR REPLACE PROCEDURE greet_employee
IS
BEGIN
DBMS_OUTPUT.PUT_LINE('Welcome to the Company!');
END;
/

-- Execute:
EXEC greet_employee;

-- Function
CREATE OR REPLACE FUNCTION get_company_count
RETURN NUMBER
IS
total NUMBER;
BEGIN
SELECT COUNT(*) INTO total FROM company;
RETURN total;
END;
/

-- Use:
SELECT get_company_count FROM dual;

-- Cursor Basics
DECLARE
CURSOR c1 IS
SELECT e_name FROM employee;
e_name employee.e_name%TYPE;
BEGIN
OPEN c1;
LOOP
FETCH c1 INTO e_name;
EXIT WHEN c1%NOTFOUND;
DBMS_OUTPUT.PUT_LINE(e_name);
END LOOP;
CLOSE c1;
END;
/
