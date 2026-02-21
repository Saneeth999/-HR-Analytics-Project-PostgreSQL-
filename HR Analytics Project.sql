


--                           HR Analytics Project



CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments (dept_name, location) VALUES
('Data Science', 'Hyderabad'),
('HR', 'Bangalore'),
('Finance', 'Mumbai'),
('IT Support', 'Chennai'),
('Marketing', 'Delhi');





CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    gender VARCHAR(10),
    hire_date DATE,
    dept_id INT,
    job_role VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


INSERT INTO employees (emp_name, gender, hire_date, dept_id, job_role) VALUES
('Rahul Sharma', 'Male', '2021-01-15', 1, 'Data Analyst'),
('Priya Reddy', 'Female', '2020-03-10', 1, 'Data Scientist'),
('Arjun Mehta', 'Male', '2019-07-20', 2, 'HR Executive'),
('Sneha Kapoor', 'Female', '2022-02-11', 3, 'Financial Analyst'),
('Vikram Rao', 'Male', '2018-11-05', 4, 'System Admin'),
('Ananya Singh', 'Female', '2021-09-17', 5, 'Marketing Executive'),
('Karthik Iyer', 'Male', '2020-06-25', 1, 'ML Engineer'),
('Meera Joshi', 'Female', '2019-12-01', 2, 'HR Manager'),
('Rohan Das', 'Male', '2022-04-15', 3, 'Accountant'),
('Divya Nair', 'Female', '2021-08-30', 4, 'IT Support Engineer');






CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INT,
    salary INT,
    salary_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO salaries (emp_id, salary, salary_date) VALUES
(1, 50000, '2023-01-01'),
(2, 90000, '2023-01-01'),
(3, 40000, '2023-01-01'),
(4, 60000, '2023-01-01'),
(5, 55000, '2023-01-01'),
(6, 45000, '2023-01-01'),
(7, 85000, '2023-01-01'),
(8, 70000, '2023-01-01'),
(9, 48000, '2023-01-01'),
(10, 52000, '2023-01-01');







CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    emp_id INT,
    month VARCHAR(20),
    year INT,
    days_present INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO attendance (emp_id, month, year, days_present) VALUES
(1, 'January', 2023, 20),
(2, 'January', 2023, 22),
(3, 'January', 2023, 18),
(4, 'January', 2023, 21),
(5, 'January', 2023, 19),
(6, 'January', 2023, 20),
(7, 'January', 2023, 23),
(8, 'January', 2023, 22),
(9, 'January', 2023, 17),
(10, 'January', 2023, 21);







CREATE TABLE promotions (
    promo_id SERIAL PRIMARY KEY,
    emp_id INT,
    promotion_date DATE,
    old_role VARCHAR(50),
    new_role VARCHAR(50),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);


INSERT INTO promotions (emp_id, promotion_date, old_role, new_role) VALUES
(3, '2022-05-01', 'HR Executive', 'Senior HR Executive'),
(1, '2022-08-15', 'Data Analyst', 'Senior Data Analyst'),
(6, '2023-01-10', 'Marketing Executive', 'Marketing Manager');




select * from employees;


                     -- 🏢 HR ANALYTICS PROJECT

 -- 1️⃣ Find the top 3 highest paid employees







 SELECT e.emp_id,e. emp_name,s.emp_id,s.salary
 FROM employees as e
 INNER JOIN salaries as s
 	ON e.emp_id=s.emp_id
 ORDER BY s.salary DESC
 LIMIT 3;




-- 2️⃣ Find average salary per department.





SELECT d.dept_name,AVG(s.salary)
FROM departments as d
JOIN employees as e
 	ON 	d.dept_id = e.dept_id
JOIN salaries as s 
	ON e.emp_id = s.emp_id
GROUP BY d.dept_name;




-- 3️⃣ List employees who joined before 2020.



SELECT emp_name,hire_date from employees 
WHERE EXTRACT(YEAR FROM hire_date) < 2020;


                       -- or
SELECT emp_id,
       emp_name,
       hire_date
FROM employees
WHERE hire_date < '2020-01-01'
ORDER BY hire_date;


-- 4️⃣ Find department-wise employee count



SELECT COUNT(e.emp_id),d.dept_name
FROM employees as e
JOIN departments as d
	ON e.dept_id=d.dept_id
GROUP BY d.dept_name
ORDER BY COUNT(e.emp_id) DESC ; 





-- 5️⃣ Find employees who have attendance less than 20 days.



SELECT e.emp_name,a.days_present
FROM employees as e
JOIN attendance as a
	ON e.emp_id = a.emp_id

WHERE a.days_present < 20;




-- 6️⃣ Rank employees based on salary (use window function).

SELECT e.emp_name,
		s.salary,
		RANK() OVER(ORDER BY s.salary DESC) AS salary_rank
FROM employees as e
JOIN salaries as s
	ON e.emp_id=s.emp_id;
		

-- 7️⃣ Find highest salary in each department.




SELECT d.dept_name,
       MAX(s.salary) AS highest_salary
FROM employees e
JOIN departments d 
    ON e.dept_id = d.dept_id
JOIN salaries s 
    ON e.emp_id = s.emp_id
GROUP BY d.dept_name
ORDER BY highest_salary DESC;

-- 1️⃣1️⃣ Find employees who never got promoted.







-- 8️⃣ Find employees who got promoted after 2022.




SELECT e.emp_name,
       p.promotion_date,
       p.old_role,
       p.new_role
FROM employees e
JOIN promotions p
    ON e.emp_id = p.emp_id
WHERE p.promotion_date > '2022-12-31'
ORDER BY p.promotion_date;


-- 9️⃣ Calculate total salary expense per department.


SELECT d.dept_name,SUM(s.salary) as salary_expense
FROM employees as e
JOIN departments as d
	ON e.dept_id = d.dept_id
JOIN salaries as s
	ON s.emp_id =e.emp_id
GROUP BY d.dept_name
ORDER BY salary_expense DESC;


-- 🔟 Find gender-wise average salary.


SELECT e.gender,
		AVG(s.salary) as average_salary
FROM employees as e
JOIN salaries as s
	ON e.emp_id =s.emp_id
GROUP BY e.gender
ORDER BY average_salary DESC;


-- 1️⃣1️⃣ Find employees who never got promoted.



SELECT e.emp_name,e.emp_id
FROM employees as e
WHERE NOT EXISTS(
					SELECT 1
					FROM promotions as p
					WHERE p.emp_id = e.emp_id
);





-- 1️⃣2️⃣ Find department with highest average salary.





SELECT d.dept_name,
       ROUND(AVG(s.salary), 2) AS avg_salary
FROM employees e
JOIN departments d
    ON e.dept_id = d.dept_id
JOIN salaries s
    ON e.emp_id = s.emp_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC
LIMIT 1;




-- 1️⃣3️⃣ Find employees hired in the last 3 years.




SELECT emp_id,
       emp_name,
       hire_date
FROM employees
WHERE hire_date >= CURRENT_DATE - INTERVAL '3 years'
ORDER BY hire_date DESC;




-- 1️⃣4️⃣ Find second highest salary in company.


SELECT MAX(salary)
FROM salaries
WHERE salary < 
				(SELECT MAX(SALARY)
				 FROM salaries );








-- 1️⃣5️⃣ Find employees whose salary is above company average.



SELECT e.emp_name,
       s.salary
FROM employees e
JOIN salaries s
    ON e.emp_id = s.emp_id
WHERE s.salary > (
    SELECT AVG(salary)
    FROM salaries
);
