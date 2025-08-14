-- 1. Create a table and insert sample data
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT,
    JoiningDate DATE
);

INSERT INTO Employees VALUES
(1, 'Alice', 'HR', 50000, '2021-03-15'),
(2, 'Bob', 'Finance', 60000, '2020-06-10'),
(3, 'Charlie', 'IT', 75000, '2019-12-01'),
(4, 'David', 'IT', 80000, '2022-05-20'),
(5, 'Eva', 'Finance', 55000, '2021-07-18');

-- 2. Get employees with salary greater than 60000
SELECT * FROM Employees
WHERE Salary > 60000;

-- 3. Find average salary of each department
SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department;

-- 4. Count employees in each department
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- 5. Get employees who joined after 2021
SELECT * FROM Employees
WHERE JoiningDate > '2021-01-01';

-- 6. Find the highest paid employee
SELECT * FROM Employees
WHERE Salary = (SELECT MAX(Salary) FROM Employees);

-- 7. List employees ordered by salary descending
SELECT * FROM Employees
ORDER BY Salary DESC;

-- 8. Increase salary of IT department by 10%
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- 9. Delete employees from HR department
DELETE FROM Employees
WHERE Department = 'HR';

-- 10. Create a new table with employees having salary above average
CREATE TABLE HighSalaryEmployees AS
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Final check: View HighSalaryEmployees table
SELECT * FROM HighSalaryEmployees;
