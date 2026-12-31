-- HR PROJECT: PostgreSQL version for pgAdmin
-- First create a database named hr in pgAdmin, then open Query Tool for that database.
-- This script creates the tables, inserts the sample data, creates the view,
-- and runs the 48 practice queries from the supplied MySQL document.
-- Note: DROP TABLE ... CASCADE removes existing objects with these names.

DROP VIEW IF EXISTS emp_details_view CASCADE;
DROP TABLE IF EXISTS job_history, employees, departments, jobs, locations, countries, regions CASCADE;


-- ============================================
-- HR DATABASE - COMPLETE MYSQL SCRIPT
-- ============================================
-- ============================================
-- 1. REGIONS TABLE
-- ============================================
CREATE TABLE regions (
region_id INTEGER PRIMARY KEY,
region_name VARCHAR(25)
);

-- ============================================
-- 2. COUNTRIES TABLE
-- ============================================
CREATE TABLE countries (
country_id CHAR(2) PRIMARY KEY,
country_name VARCHAR(40),
region_id INTEGER,
FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- ============================================
-- 3. LOCATIONS TABLE
-- ============================================
CREATE TABLE locations (
location_id INTEGER PRIMARY KEY,
street_address VARCHAR(40),
postal_code VARCHAR(12),
city VARCHAR(30) NOT NULL,
state_province VARCHAR(25),
country_id CHAR(2),
FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

-- ============================================
-- 4. JOBS TABLE
-- ============================================
CREATE TABLE jobs (
job_id VARCHAR(10) PRIMARY KEY,
job_title VARCHAR(35) NOT NULL,
min_salary DECIMAL(8,0),
max_salary DECIMAL(8,0)
);

-- ============================================
-- 5. DEPARTMENTS TABLE
-- ============================================
CREATE TABLE departments (
department_id INTEGER PRIMARY KEY,
department_name VARCHAR(30) NOT NULL,
manager_id INTEGER,
location_id INTEGER,
FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- ============================================
-- 6. EMPLOYEES TABLE
-- ============================================
CREATE TABLE employees (
employee_id INTEGER PRIMARY KEY,
first_name VARCHAR(20),
last_name VARCHAR(25) NOT NULL,
email VARCHAR(25) NOT NULL,
phone_number VARCHAR(20),
hire_date DATE NOT NULL,
job_id VARCHAR(10) NOT NULL,
salary DECIMAL(8,2) NOT NULL,
commission_pct DECIMAL(2,2),
manager_id INTEGER,
department_id INTEGER,
FOREIGN KEY (job_id) REFERENCES jobs(job_id),
FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- ============================================
-- 7. JOB_HISTORY TABLE
-- ============================================
CREATE TABLE job_history (
employee_id INTEGER NOT NULL,
start_date DATE NOT NULL,
end_date DATE NOT NULL,
job_id VARCHAR(10) NOT NULL,
department_id INTEGER NOT NULL,
PRIMARY KEY (employee_id, start_date),
FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
FOREIGN KEY (job_id) REFERENCES jobs(job_id),
FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- ============================================
-- INSERT REGIONS
-- ============================================
INSERT INTO regions VALUES
(1,'Europe'),
(2,'Americas'),
(3,'Asia'),
(4,'Middle East and Africa');

-- ============================================
-- INSERT COUNTRIES
-- ============================================
INSERT INTO countries VALUES
('US','United States of America',2),
('UK','United Kingdom',1),
('CA','Canada',2),
('DE','Germany',1),
('IN','India',3);

-- ============================================
-- INSERT LOCATIONS
-- ============================================
INSERT INTO locations VALUES
(1400,'2014 Jabberwocky Rd','26192','Southlake','Texas','US'),
(1500,'2011 Interiors Blvd','99236','South San Francisco','California','US'),
(1700,'2004 Charade Rd','98199','Seattle','Washington','US'),
(1800,'147 Spadina Ave','M5V 2L7','Toronto','Ontario','CA'),
(2400,'8204 Arthur St',NULL,'London',NULL,'UK'),
(2500,'Magdalen Centre','OX9 9ZB','Oxford','Oxford','UK'),
(2700,'Schwanthalerstr. 7031','80925','Munich','Bavaria','DE'),
(2100,'1298 Vileparle (E)','490231','Mumbai','Maharashtra','IN');

-- ============================================
-- INSERT JOBS
-- ============================================
INSERT INTO jobs VALUES
('AC_ACCOUNT','Public Accountant',4200,9000),
('AC_MGR','Accounting Manager',8200,16000),
('AD_ASST','Administration Assistant',3000,6000),
('AD_PRES','President',20000,40000),
('AD_VP','Administration Vice President',15000,30000),
('FI_ACCOUNT','Accountant',4200,9000),
('FI_MGR','Finance Manager',8200,16000),
('HR_REP','Human Resources Representative',4000,9000),
('IT_PROG','Programmer',4000,10000),
('MK_MAN','Marketing Manager',9000,15000),
('MK_REP','Marketing Representative',4000,9000),
('PR_REP','Public Relations Representative',4500,10500),
('PU_CLERK','Purchasing Clerk',2500,5500),
('PU_MAN','Purchasing Manager',8000,15000),
('SA_MAN','Sales Manager',10000,20000),
('SA_REP','Sales Representative',6000,12000),
('SH_CLERK','Shipping Clerk',2500,5500),
('ST_CLERK','Stock Clerk',2000,5000),
('ST_MAN','Stock Manager',5500,8500);

-- ============================================
-- INSERT DEPARTMENTS
-- ============================================
INSERT INTO departments VALUES
(10,'Administration',NULL,1700),
(20,'Marketing',NULL,1800),
(30,'Purchasing',NULL,1700),
(40,'Human Resources',NULL,2400),
(50,'Shipping',NULL,1500),
(60,'IT',NULL,1400),
(70,'Public Relations',NULL,2700),
(80,'Sales',NULL,2500),
(90,'Executive',NULL,1700),
(100,'Finance',NULL,1700),
(110,'Accounting',NULL,1700);

-- ============================================
-- INSERT EMPLOYEES (107 RECORDS)
-- ============================================
INSERT INTO employees
(employee_id, first_name, last_name, email, phone_number,
hire_date, job_id, salary, commission_pct, manager_id, department_id)
VALUES

(100,'Steven','King','SKING','515.123.4567','1987-06-17','AD_PRES',24000.00,NULL,NULL,90),
(101,'Neena','Kochhar','NKOCHHAR','515.123.4568','1989-09-21','AD_VP',17000.00,NULL,100,90),
(102,'Lex','De Haan','LDEHAAN','515.123.4569','1993-01-13','AD_VP',17000.00,NULL,100,90),
(103,'Alexander','Hunold','AHUNOLD','590.423.4567','1990-01-03','IT_PROG',9000.00,NULL,102,60),
(104,'Bruce','Ernst','BERNST','590.423.4568','1991-05-21','IT_PROG',6000.00,NULL,103,60),
(105,'David','Austin','DAUSTIN','590.423.4569','1997-06-25','IT_PROG',4800.00,NULL,103,60),
(106,'Valli','Pataballa','VPATABAL','590.423.4560','1998-02-05','IT_PROG',4800.00,NULL,103,60),
(107,'Diana','Lorentz','DLORENTZ','590.423.5567','1999-02-07','IT_PROG',4200.00,NULL,103,60),
(108,'Nancy','Greenberg','NGREENBE','515.124.4569','1994-08-17','FI_MGR',12000.00,NULL,101,100),
(109,'Daniel','Faviet','DFAVIET','515.124.4169','1994-08-16','FI_ACCOUNT',9000.00,NULL,108,100),
(110,'John','Chen','JCHEN','515.124.4269','1997-09-28','FI_ACCOUNT',8200.00,NULL,108,100),
(111,'Ismael','Sciarra','ISCIARRA','515.124.4369','1997-09-30','FI_ACCOUNT',7700.00,NULL,108,100),
(112,'Jose Manuel','Urman','JMURMAN','515.124.4469','1998-03-07','FI_ACCOUNT',7800.00,NULL,108,100),
(113,'Luis','Popp','LPOPP','515.124.4567','1999-12-07','FI_ACCOUNT',6900.00,NULL,108,100),
(114,'Den','Raphaely','DRAPHEAL','515.127.4561','1994-12-07','PU_MAN',11000.00,NULL,100,30),
(115,'Alexander','Khoo','AKHOO','515.127.4562','1995-05-18','PU_CLERK',3100.00,NULL,114,30),
(116,'Shelli','Baida','SBAIDA','515.127.4563','1997-12-24','PU_CLERK',2900.00,NULL,114,30),
(117,'Sigal','Tobias','STOBIAS','515.127.4564','1997-07-24','PU_CLERK',2800.00,NULL,114,30),
(118,'Guy','Himuro','GHIMURO','515.127.4565','1998-11-15','PU_CLERK',2600.00,NULL,114,30),
(119,'Karen','Colmenares','KCOLMENA','515.127.4566','1999-08-10','PU_CLERK',2500.00,NULL,114,30),
(120,'Matthew','Weiss','MWEISS','650.123.1234','1996-07-18','ST_MAN',8000.00,NULL,100,50),
(121,'Adam','Fripp','AFRIPP','650.123.2234','1997-04-10','ST_MAN',8200.00,NULL,100,50),
(122,'Payam','Kaufling','PKAUFLIN','650.123.3234','1995-05-01','ST_MAN',7900.00,NULL,100,50),
(123,'Shanta','Vollman','SVOLLMAN','650.123.4234','1997-10-10','ST_MAN',6500.00,NULL,100,50),
(124,'Kevin','Mourgos','KMOURGOS','650.123.5234','1999-11-16','ST_MAN',5800.00,NULL,100,50),
(125,'Julia','Nayer','JNAYER','650.124.1214','1997-07-16','ST_CLERK',3200.00,NULL,120,50),
(126,'Irene','Mikkilineni','IMIKKILI','650.124.1224','1998-09-28','ST_CLERK',2700.00,NULL,120,50),
(127,'James','Landry','JLANDRY','650.124.1334','1999-01-14','ST_CLERK',2400.00,NULL,120,50),
(128,'Steven','Markle','SMARKLE','650.124.1434','2000-03-08','ST_CLERK',2200.00,NULL,120,50),
(129,'Laura','Bissot','LBISSOT','650.124.5234','1997-08-20','ST_CLERK',3300.00,NULL,121,50),
(130,'Mozhe','Atkinson','MATKINSO','650.124.6234','1997-10-30','ST_CLERK',2800.00,NULL,121,50),
(131,'James','Marlow','JAMRLOW','650.124.7234','1997-02-16','ST_CLERK',2500.00,NULL,121,50),
(132,'TJ','Olson','TJOLSON','650.124.8234','1999-04-10','ST_CLERK',2100.00,NULL,121,50),
(133,'Jason','Mallin','JMALLIN','650.127.1934','1996-06-14','ST_CLERK',3300.00,NULL,122,50),
(134,'Michael','Rogers','MROGERS','650.127.1834','1998-08-26','ST_CLERK',2900.00,NULL,122,50),
(135,'Ki','Gee','KGEE','650.127.1734','1999-12-12','ST_CLERK',2400.00,NULL,122,50),
(136,'Hazel','Philtanker','HPHILTAN','650.127.1634','2000-02-06','ST_CLERK',2200.00,NULL,122,50),
(137,'Renske','Ladwig','RLADWIG','650.121.1234','1995-07-14','ST_CLERK',3600.00,NULL,123,50),
(138,'Stephen','Stiles','SSTILES','650.121.2034','1997-10-26','ST_CLERK',3200.00,NULL,123,50),
(139,'John','Seo','JSEO','650.121.2019','1998-02-12','ST_CLERK',2700.00,NULL,123,50),
(140,'Joshua','Patel','JPATEL','650.121.1834','1998-04-06','ST_CLERK',2500.00,NULL,123,50),
(141,'Trenna','Rajs','TRAJS','650.121.8009','1995-10-17','ST_CLERK',3500.00,NULL,124,50),
(142,'Curtis','Davies','CDAVIES','650.121.2994','1997-01-29','ST_CLERK',3100.00,NULL,124,50),
(143,'Randall','Matos','RMATOS','650.121.2874','1998-03-15','ST_CLERK',2600.00,NULL,124,50),
(144,'Peter','Vargas','PVARGAS','650.121.2004','1998-07-09','ST_CLERK',2500.00,NULL,124,50),
(145,'John','Russell','JRUSSEL','011.44.1344.429268','1996-10-01','SA_MAN',14000.00,0.40,100,80),
(146,'Karen','Partners','KPARTNER','011.44.1344.467268','1997-01-05','SA_MAN',13500.00,0.30,100,80),
(147,'Alberto','Errazuriz','AERRAZUR','011.44.1344.429278','1997-03-10','SA_MAN',12000.00,0.30,100,80),
(148,'Gerald','Cambrault','GCAMBRAU','011.44.1344.619268','1999-10-15','SA_MAN',11000.00,0.30,100,80),
(149,'Eleni','Zlotkey','EZLOTKEY','011.44.1344.429018','2000-01-29','SA_MAN',10500.00,0.20,100,80),
(150,'Peter','Tucker','PTUCKER','011.44.1344.129268','1997-01-30','SA_REP',10000.00,0.30,145,80),
(151,'David','Bernstein','DBERNSTE','011.44.1344.345268','1997-03-24','SA_REP',9500.00,0.25,145,80),
(152,'Peter','Hall','PHALL','011.44.1344.478968','1997-08-20','SA_REP',9000.00,0.25,145,80),
(153,'Christopher','Olsen','COLSEN','011.44.1344.498718','1998-03-30','SA_REP',8000.00,0.20,145,80),
(154,'Nanette','Cambrault','NCAMBRAU','011.44.1344.987668','1998-12-09','SA_REP',7500.00,0.20,145,80),
(155,'Oliver','Tuvault','OTUVAULT','011.44.1344.486508','1999-11-23','SA_REP',7000.00,0.15,145,80),
(156,'Janette','King','JKING','011.44.1345.429268','1996-01-30','SA_REP',10000.00,0.35,146,80),
(157,'Patrick','Sully','PSULLY','011.44.1345.929268','1996-03-04','SA_REP',9500.00,0.35,146,80),
(158,'Allan','McEwen','AMCEWEN','011.44.1345.829268','1996-08-01','SA_REP',9000.00,0.35,146,80),
(159,'Lindsey','Smith','LSMITH','011.44.1345.729268','1997-03-10','SA_REP',8000.00,0.30,146,80),
(160,'Louise','Doran','LDORAN','011.44.1345.629268','1997-12-15','SA_REP',7500.00,0.30,146,80),
(161,'Sarath','Sewall','SSEWALL','011.44.1345.529268','1998-11-03','SA_REP',7000.00,0.25,146,80),
(162,'Clara','Vishney','CVISHNEY','011.44.1346.129268','1997-11-11','SA_REP',10500.00,0.25,147,80),
(163,'Danielle','Greene','DGREENE','011.44.1346.229268','1999-03-19','SA_REP',9500.00,0.15,147,80),
(164,'Mattea','Marvins','MMARVINS','011.44.1346.329268','2000-01-24','SA_REP',7200.00,0.10,147,80),
(165,'David','Lee','DLEE','011.44.1346.529268','2000-02-23','SA_REP',6800.00,0.10,147,80),
(166,'Sundar','Ande','SANDE','011.44.1346.629268','2000-03-24','SA_REP',6400.00,0.10,147,80),
(167,'Amit','Banda','ABANDA','011.44.1346.729268','2000-04-21','SA_REP',6200.00,0.10,147,80),
(168,'Lisa','Ozer','LOZER','011.44.1343.929268','1997-03-11','SA_REP',11500.00,0.25,148,80),
(169,'Harrison','Bloom','HBLOOM','011.44.1343.829268','1998-03-23','SA_REP',10000.00,0.20,148,80),
(170,'Tayler','Fox','TFOX','011.44.1343.729268','1998-01-24','SA_REP',9600.00,0.20,148,80),
(171,'William','Smith','WSMITH','011.44.1343.629268','1999-02-23','SA_REP',7400.00,0.15,148,80),
(172,'Elizabeth','Bates','EBATES','011.44.1343.529268','1999-03-24','SA_REP',7300.00,0.15,148,80),
(173,'Sundita','Kumar','SKUMAR','011.44.1343.329268','2000-04-21','SA_REP',6100.00,0.10,148,80),
(174,'Ellen','Abel','EABEL','011.44.1644.429267','1996-05-11','SA_REP',11000.00,0.30,149,80),
(175,'Alyssa','Hutton','AHUTTON','011.44.1644.429266','1997-03-19','SA_REP',8800.00,0.25,149,80),
(176,'Jonathon','Taylor','JTAYLOR','011.44.1644.429265','1998-03-24','SA_REP',8600.00,0.20,149,80),
(177,'Jack','Livingston','JLIVINGS','011.44.1644.429264','1998-04-23','SA_REP',8400.00,0.20,149,80),
(178,'Kimberely','Grant','KGRANT','011.44.1644.429263','1999-05-24','SA_REP',7000.00,0.15,149,NULL),
(179,'Charles','Johnson','CJOHNSON','011.44.1644.429262','2000-01-04','SA_REP',6200.00,0.10,149,80),
(180,'Winston','Taylor','WTAYLOR','650.507.9876','1998-01-24','SH_CLERK',3200.00,NULL,120,50),
(181,'Jean','Fleaur','JFLEAUR','650.507.9877','1998-02-23','SH_CLERK',3100.00,NULL,120,50),
(182,'Martha','Sullivan','MSULLIVA','650.507.9878','1999-06-21','SH_CLERK',2500.00,NULL,120,50),
(183,'Girard','Geoni','GGEONI','650.507.9879','2000-02-03','SH_CLERK',2800.00,NULL,120,50),
(184,'Nandita','Sarchand','NSARCHAN','650.509.1876','1996-01-27','SH_CLERK',4200.00,NULL,121,50),
(185,'Alexis','Bull','ABULL','650.509.2876','1997-02-20','SH_CLERK',4100.00,NULL,121,50),
(186,'Julia','Dellinger','JDELLING','650.509.3876','1998-06-24','SH_CLERK',3400.00,NULL,121,50),
(187,'Anthony','Cabrio','ACABRIO','650.509.4876','1999-02-07','SH_CLERK',3000.00,NULL,121,50),
(188,'Kelly','Chung','KCHUNG','650.505.1876','1997-06-14','SH_CLERK',3800.00,NULL,122,50),
(189,'Jennifer','Dilly','JDILLY','650.505.2876','1997-08-13','SH_CLERK',3600.00,NULL,122,50),
(190,'Timothy','Gates','TGATES','650.505.3876','1998-07-11','SH_CLERK',2900.00,NULL,122,50),
(191,'Randall','Perkins','RPERKINS','650.505.4876','1999-12-19','SH_CLERK',2500.00,NULL,122,50),
(192,'Sarah','Bell','SBELL','650.501.1876','1996-02-04','SH_CLERK',4000.00,NULL,123,50),
(193,'Britney','Everett','BEVERETT','650.501.2876','1997-03-03','SH_CLERK',3900.00,NULL,123,50),
(194,'Samuel','McCain','SMCCAIN','650.501.3876','1998-07-01','SH_CLERK',3200.00,NULL,123,50),
(195,'Vance','Jones','VJONES','650.501.4876','1999-03-17','SH_CLERK',2800.00,NULL,123,50),
(196,'Alana','Walsh','AWALSH','650.507.9811','1998-04-24','SH_CLERK',3100.00,NULL,124,50),
(197,'Kevin','Feeney','KFEENEY','650.507.9822','1998-05-23','SH_CLERK',3000.00,NULL,124,50),
(198,'Donald','OConnell','DOCONNEL','650.507.9833','1999-06-21','SH_CLERK',2600.00,NULL,124,50),
(199,'Douglas','Grant','DGRANT','650.507.9844','2000-01-13','SH_CLERK',2600.00,NULL,124,50),
(200,'Jennifer','Whalen','JWHALEN','515.123.4444','1987-09-17','AD_ASST',4400.00,NULL,101,10),
(201,'Michael','Hartstein','MHARTSTE','515.123.5555','1996-02-17','MK_MAN',13000.00,NULL,100,20),
(202,'Pat','Fay','PFAY','603.123.6666','1997-08-17','MK_REP',6000.00,NULL,201,20),
(203,'Susan','Mavris','SMAVRIS','515.123.7777','1994-06-07','HR_REP',6500.00,NULL,101,40),
(204,'Hermann','Baer','HBAER','515.123.8888','1994-06-07','PR_REP',10000.00,NULL,101,70),
(205,'Shelley','Higgins','SHIGGINS','515.123.8080','1994-06-07','AC_MGR',12000.00,NULL,101,110),
(206,'William','Gietz','WGIETZ','51hr5.123.8181','1994-06-07','AC_ACCOUNT',8300.00,NULL,205,110);

-- ============================================
-- CREATE EMPLOYEE DETAILS VIEW
-- ============================================
CREATE VIEW emp_details_view AS
SELECT
e.employee_id,
e.job_id,
e.manager_id,
e.department_id,
d.location_id,
l.country_id,
e.first_name,
e.last_name,
e.salary,
e.commission_pct,
d.department_name,
j.job_title,
l.city,
l.state_province,
c.country_name,
r.region_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN jobs j ON e.job_id = j.job_id
LEFT JOIN locations l ON d.location_id = l.location_id
LEFT JOIN countries c ON l.country_id = c.country_id
LEFT JOIN regions r ON c.region_id = r.region_id;

-- ============================================
-- VERIFICATION QUERIES
-- ============================================
-- PostgreSQL equivalent of SHOW TABLES
SELECT table_name
FROM information_schema.tables
WHERE table_schema = current_schema()
  AND table_type = 'BASE TABLE'
ORDER BY table_name;
SELECT COUNT(*) AS total_employees
FROM employees;

SELECT * FROM employees;

SELECT * FROM departments;

SELECT * FROM jobs;

SELECT * FROM emp_details_view;

-- 01. Display all employee records
SELECT *
FROM employees;

--02. Display each employee’s first name, last name, salary and job ID.
-- 02. Display each employee's first name, last name, salary and job ID
SELECT first_name, last_name, salary, job_id
FROM employees;
-- 02. Display each employee's first name, last name, salary and job ID
SELECT first_name, last_name, salary, job_id
FROM employees;

-- 03. List employees whose salary is greater than 5,000
SELECT *
FROM employees
WHERE salary > 5000;

-- 04. List employees working in department 50
SELECT *
FROM employees
WHERE department_id = 50;

-- 05. Find employees whose first name starts with the letter A
SELECT *
FROM employees
WHERE first_name LIKE 'A%';

-- 06. Find employees whose salary is between 5,000 and 10,000
SELECT *
FROM employees
WHERE salary BETWEEN 5000 AND 10000;

-- 07. List employees hired after 1 January 1998
SELECT *
FROM employees
WHERE hire_date > '1998-01-01';

-- 08. Find employees whose commission percentage is NULL
SELECT *
FROM employees
WHERE commission_pct IS NULL;

-- 09. List employees working in the IT_PROG or SA_REP job roles
SELECT *
FROM employees
WHERE job_id IN ('IT_PROG', 'SA_REP');

-- 10. Display employees in descending order of salary
SELECT *
FROM employees
ORDER BY salary DESC;

--  (Phase 2 — Salary & Workforce Analysis) 11. Calculate the total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 12. Find the highest salary in the organisation
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 14. Calculate the average salary of all employees
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees;

-- 15. Calculate the total salary expenditure of the organisation
SELECT SUM(salary) AS total_salary_expenditure
FROM employees;

-- 16. Display the number of employees in each department
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- 17. Calculate the average salary for each department
SELECT department_id, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- 18. Find departments where the average salary is greater than 8,000
SELECT department_id, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 8000
ORDER BY avg_salary DESC;

-- 19. Calculate the total salary paid for each job role
SELECT job_id, SUM(salary) AS total_salary
FROM employees
GROUP BY job_id
ORDER BY total_salary DESC;

-- 20. Find the number of employees hired in each year
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year, COUNT(*) AS employees_hired
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year;

-- (phase 3 )  separtment & employees reporting ( joins )  21. Display employee names along with their department names
SELECT
e.first_name,
e.last_name,
d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 23. Display all departments and their employees, including departments that currently have no employees
SELECT
d.department_name,
e.first_name,
e.last_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
ORDER BY d.department_name;

-- 24. Find employees working in the Sales department
SELECT
e.employee_id,
e.first_name,
e.last_name,
e.job_id,
e.salary,
d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Sales';

-- 25. Display each department name and its total salary expenditure
SELECT
d.department_name,
COALESCE(SUM(e.salary), 0) AS total_salary_expenditure
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_salary_expenditure DESC;

-- 26. Identify departments that have no employees
SELECT
d.department_id,
d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- 27. Display employee name and the location ID of their department
SELECT
e.first_name,
e.last_name,
d.location_id
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 28. Find the department with the highest number of employees
SELECT
d.department_name,
COUNT(e.employee_id) AS employee_count
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY employee_count DESC
LIMIT 1;

-- Phase 4 — Advanced Business Questions (SUBQUERIES)  29. Find employees earning more than the average salary of the organisation
SELECT
employee_id,
first_name,
last_name,
salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- 30. Find the employee or employees earning the highest salary
SELECT
employee_id,
first_name,
last_name,
salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Find employees earning more than the average salary of their own department
SELECT
e.employee_id,
e.first_name,
e.last_name,
e.department_id,
e.salary
FROM employees e
WHERE e.salary > (
SELECT AVG(e2.salary)
FROM employees e2
WHERE e2.department_id = e.department_id
)
ORDER BY e.department_id, e.salary DESC;

-- 32. Find employees working in the same department as Steven King
SELECT
employee_id,
first_name,
last_name,
department_id,
job_id,
salary
FROM employees
WHERE department_id = (
SELECT department_id
FROM employees
WHERE first_name = 'Steven' AND last_name = 'King'
)
AND NOT (first_name = 'Steven' AND last_name = 'King');

-- 33. Find employees whose salary is greater than Bruce Ernst's salary
SELECT
employee_id,
first_name,
last_name,
job_id,
salary
FROM employees
WHERE salary > (
SELECT salary
FROM employees
WHERE first_name = 'Bruce' AND last_name = 'Ernst'
)
ORDER BY salary DESC;

-- 34. Find departments whose average salary is greater than the overall company average salary
SELECT
department_id,
ROUND(AVG(salary), 2) AS dept_avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > (SELECT AVG(salary) FROM employees)
ORDER BY dept_avg_salary DESC;

-- Phase 5 — Employee Classification (CASE)  35. Classify employees by salary: High, Medium, and Low Salary
SELECT
employee_id,
first_name,
last_name,
salary,
CASE
WHEN salary > 15000 THEN 'High Salary'
WHEN salary BETWEEN 8000 AND 15000 THEN 'Medium Salary'
ELSE 'Low Salary'
END AS salary_category
FROM employees
ORDER BY salary DESC;

-- 36. Display employee name and commission status as Eligible or Not Eligible
SELECT
employee_id,
first_name,
last_name,
commission_pct,
CASE
WHEN commission_pct IS NOT NULL THEN 'Eligible'
ELSE 'Not Eligible'
END AS commission_status
FROM employees
ORDER BY commission_status, first_name;

-- 37. Classify employees into hiring-year groups using a CASE expression
SELECT
employee_id,
first_name,
last_name,
hire_date,
CASE
WHEN EXTRACT(YEAR FROM hire_date) < 1995 THEN 'Veteran (Before 1995)'
WHEN EXTRACT(YEAR FROM hire_date) BETWEEN 1995 AND 1997 THEN 'Mid-Tenure (1995–1997)'
ELSE 'Recent Hire (1998 & Later)'
END AS hiring_group
FROM employees
ORDER BY hire_date;

-- 38. Display employee name, salary and a salary grade using a CASE expression
SELECT
first_name,
last_name,
salary,
CASE
WHEN salary >= 20000 THEN 'Grade A'
WHEN salary >= 12000 THEN 'Grade B'
WHEN salary >= 6000  THEN 'Grade C'
ELSE 'Grade D'
END AS salary_grade
FROM employees
ORDER BY salary DESC;

-- Phase 6 — Advanced HR Analytics (WINDOW FUNCTIONS)  39. Find the second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 40. Rank employees based on salary using a window function
SELECT
employee_id,
first_name,
last_name,
department_id,
salary,
DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_dense_rank,
RANK() OVER (ORDER BY salary DESC) AS salary_rank,
ROW_NUMBER() OVER (ORDER BY salary DESC) AS salary_row_num
FROM employees
ORDER BY salary DESC, employee_id;

-- 41. Display employee name, salary and department-wise average salary
SELECT
first_name,
last_name,
department_id,
salary,
ROUND(AVG(salary) OVER (PARTITION BY department_id), 2) AS dept_avg_salary
FROM employees
ORDER BY department_id, salary DESC;

-- 43. Display employee name, salary and the previous salary in employee_id order using LAG()
SELECT
employee_id,
first_name,
last_name,
salary,
LAG(salary) OVER (ORDER BY employee_id) AS previous_salary
FROM employees
ORDER BY employee_id;

-- 44. Calculate a running total of salaries ordered by employee_id
SELECT
employee_id,
first_name,
last_name,
salary,
SUM(salary) OVER (ORDER BY employee_id) AS running_total_salary
FROM employees
ORDER BY employee_id;

-- 46. Display each employee's salary and the difference from the department's maximum salary
SELECT
employee_id,
first_name,
last_name,
department_id,
salary,
MAX(salary) OVER (PARTITION BY department_id) AS dept_max_salary,
MAX(salary) OVER (PARTITION BY department_id) - salary AS diff_from_dept_max
FROM employees
ORDER BY department_id, salary DESC;

-- 48. Display the number of employees hired each year and show the hiring trend in year order
SELECT
EXTRACT(YEAR FROM hire_date) AS hire_year,
COUNT(*) AS employees_hired
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year ASC;
