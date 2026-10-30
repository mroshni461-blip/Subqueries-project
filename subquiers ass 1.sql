create database subsqueires ;
use subsqueires;

create table department(
dept_id varchar(10)  primary key,
dept_name varchar(100),
location varchar(100)
);

INSERT INTO department VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');

create table employees (
emp_id int primary key ,
emp_name varchar (100),
dept_id varchar (100),
salary float ,
foreign key (dept_id) references department(dept_id) );

INSERT INTO employees VALUES
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham', 'D01', 58000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D05', 65000) ;

create table sales (
sales_id int primary key ,
emp_id int ,
sales_amount float ,
sales_date date,
foreign key (emp_id) REFERENCES EMPLOYEES(emp_id)
);

INSERT INTO sales () VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');


Basic Level

1.Retrieve the names of employees who earn more than the average salary of all employees.

SELECT emp_ID ,EMP_NAME ,SALARY
FROM EMPLOYEES 
WHERE SALARY < ( SELECT AVG(SALARY) FROM EMPLOYEES);

2. Find the employees who belong to the department with the highest average salary.

SELECT EMP_ID,EMP_NAME ,SALARY
FROM EMPLOYEES 
WHERE DEPT_ID =(
        SELECT DEPT_ID 
        FROM EMPLOYEES
        GROUP BY DEPT_ID 
        ORDER BY AVG(SALARY) DESC
        LIMIT 1);

3. List all employees who have made at least one sale.

SELECT EMP_ID , EMP_NAME
FROM EMPLOYEES
WHERE EMP_ID IN(SELECT EMP_ID FROM SALES);
         
4. Find the employee with the highest sale amount.

SELECT EMP_ID, EMP_NAME 
FROM EMPLOYEES
WHERE EMP_ID =(
        SELECT EMP_ID FROM SALES 
	    WHERE SALES_AMOUNT = (
        SELECT MAX(SALES_AMOUNT)
        FROM SALES ));

5. Retrieve the names of employees whose salaries are higher than Shubham’s salary.

select emp_id, emp_name
from employees
where salary > (
		select salary from employees
		where emp_name = 'shubham') ;



Intermediate Level
1. Find employees who work in the same department as Abhishek.

select emp_name ,emp_id
from employees
where dept_id =(
        select dept_id
        from employees 
        where emp_name ='Abhishek');

2. List departments that have at least one employee earning more than ₹60,000.

SELECT dept_id,dept_name
FROM Department 
WHERE dept_id IN (
    SELECT dept_id 
    FROM Employees 
    WHERE salary > 60000
);

3. Find the department name of the employee who made the highest sale.

SELECT dept_name,dept_id
FROM Department
WHERE dept_id = (
    SELECT dept_id
    FROM Employees
    WHERE emp_id = (
        SELECT emp_id
        FROM Sales
        ORDER BY sales_amount DESC
        LIMIT 1));

4. Retrieve employees who have made sales greater than the average sale amount.

select emp_id, emp_name 
from employees
where emp_id in(
       select emp_id 
       from sales 
       where sales_amount > (select avg(sales_amount)from sales));


5. Find the total sales made by employees who earn more than the average salary.

select sum(sales_amount)
from sales
where emp_id in (
       select emp_id 
       from employees 
       where salary > (select avg(salary) from employees ));


Advanced Level

1. Find employees who have not made any sales.

select emp_id ,emp_name
from employees 
where emp_id not in(
       select emp_id from sales );

2.List departments where the average salary is above ₹55,000.
 
 select dept_name,dept_id
 from department 
 where dept_id in (
          select dept_id
          from employees 
          group by dept_id 
		having avg(salary) > 55000);
 
3. Retrieve department names where the total sales exceed ₹10,000.

SELECT DEPT_name,dept_id
 from department
 where dept_id in(
          select e.dept_id 
          from employees e
          join sales s on e.emp_id = s.emp_id 
          group by e.dept_id 
          having  sum(s.sales_amount) > 10000) ;


4. Find the employee who has made the second-highest sale.

select emp_name
from employees 
where emp_id in (
       select emp_id 
       from sales 
        where sales_amount =(select max(sales_amount) from sales 
        where sales_amount < (select max(sales_amount) from sales )));


5. Retrieve the names of employees whose salary is greater than the highest sale amount recorded.

select emp_name 
from employees 
where salary > (select max(sales_amount) from sales );







