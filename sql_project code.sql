
create database sql_project;
use sql_project;



-- Table 1: Job Department
CREATE TABLE JobDepartment (
    Job_ID INT PRIMARY KEY,
    jobdept VARCHAR(50),
    name VARCHAR(100),
    description TEXT,
    salaryrange VARCHAR(50)
);
-- Table 2: Salary/Bonus
CREATE TABLE SalaryBonus (
    salary_ID INT PRIMARY KEY,
    Job_ID INT,
    amount DECIMAL(10,2),
    annual DECIMAL(10,2),
    bonus DECIMAL(10,2),
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
-- Table 3: Employee
CREATE TABLE Employee (
    emp_ID INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    contact_add VARCHAR(100),
    emp_email VARCHAR(100) UNIQUE,
    emp_pass VARCHAR(50),
    Job_ID INT,
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID)
        REFERENCES JobDepartment(Job_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Table 4: Qualification
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    Emp_ID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID)
        REFERENCES Employee(emp_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Table 5: Leaves
CREATE TABLE Leaves (
    leave_ID INT PRIMARY KEY,
    emp_ID INT,
    date DATE,
    reason TEXT,
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table 6: Payroll
CREATE TABLE Payroll (
    payroll_ID INT PRIMARY KEY,
    emp_ID INT,
    job_ID INT,
    salary_ID INT,
    leave_ID INT,
    date DATE,
    report TEXT,
    total_amount DECIMAL(10,2),
    CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);


/* 1. EMPLOYEE INSIGHTS*/
/*How many unique employees are currently in the system? */
SELECT COUNT(DISTINCT EmpID) AS total_unique_employees
FROM Employee;


/*Which departments have the highest number of employees?*/
SELECT jd.JobDept AS Department,
       COUNT(DISTINCT p.EmpID) AS Total_Employees
FROM JobDepartment jd
JOIN Payroll p
     ON jd.JobID = p.JobID
GROUP BY jd.JobID, jd.JobDept
ORDER BY Total_Employees DESC
LIMIT 1;


/*What is the average salary per department?*/
SELECT jd.JobDept AS Department,
       AVG(sb.Amount) AS Average_Salary
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.JobDept
ORDER BY Average_Salary DESC;


/*Who are the top 5 highest-paid employees?*/
SELECT e.EmpID,
       e.FirstName,
       e.LastName,
       sb.Amount AS Salary
FROM Employee e
JOIN Payroll p
     ON e.EmpID = p.EmpID
JOIN salary_bonus sb
     ON p.SalaryID = sb.SalaryID
ORDER BY sb.Amount DESC
LIMIT 5;


/*What is the total salary expenditure across the company?*/
SELECT SUM(sb.Amount) AS Total_Salary_Expenditure
FROM Payroll p
JOIN salary_bonus sb
     ON p.SalaryID = sb.SalaryID;
     
     
/*2. JOB ROLE AND DEPARTMENT ANALYSIS*/
/*How many different job roles exist in each department?*/
SELECT JobDept AS Department,
       COUNT(DISTINCT Name) AS Total_Job_Roles
FROM JobDepartment
GROUP BY JobID, JobDept;


/*What is the average salary range per department?*/
SELECT jd.JobDept AS Department,
       AVG(sb.Amount) AS Average_Salary
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.JobDept;


/* Which job roles offer the highest salary?*/
SELECT jd.Name AS Job_Role,
       jd.JobDept AS Department,
       MAX(sb.Amount) AS Highest_Salary
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.Name, jd.JobDept
ORDER BY Highest_Salary DESC
LIMIT 1;


/*Which departments have the highest total salary allocation?*/
SELECT jd.JobDept AS Department,
       SUM(sb.Amount) AS Total_Salary_Allocation
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.JobDept
ORDER BY Total_Salary_Allocation DESC;


/*3. QUALIFICATION AND SKILLS ANALYSIS*/
/*How many employees have at least one qualification listed?*/
SELECT COUNT(DISTINCT EmpID) AS Employees_With_Qualifications
FROM Qualification;

/*Which positions require the most qualifications?*/
SELECT Position,
       COUNT(QualID) AS Total_Qualifications
FROM Qualification
GROUP BY Position
ORDER BY Total_Qualifications DESC;


/*Which employees have the highest number of qualifications?*/
SELECT e.EmpID,
       e.FirstName,
       e.LastName,
       COUNT(q.QualID) AS Total_Qualifications
FROM Employee e
JOIN Qualification q
     ON e.EmpID = q.EmpID
GROUP BY e.EmpID, e.FirstName, e.LastName
ORDER BY Total_Qualifications DESC;

/*4. LEAVE AND ABSENCE PATTERNS*/
/*Which year had the most employees taking leaves?*/
SELECT YEAR(Date) AS Leave_Year,
       COUNT(DISTINCT EmpID) AS Employees_On_Leave
FROM Leaves
GROUP BY YEAR(Date)
ORDER BY Employees_On_Leave DESC;


/*What is the average number of leave days taken by its employees per department?*/
SELECT jd.JobDept AS Department,
       AVG(dept_leave.Leave_Count) AS Avg_Leave_Days
FROM JobDepartment jd
JOIN (
    SELECT p.JobID, l.EmpID, COUNT(l.LeaveID) AS Leave_Count
    FROM Payroll p
    JOIN Leaves l
         ON p.EmpID = l.EmpID
    GROUP BY p.JobID, l.EmpID
) dept_leave
ON jd.JobID = dept_leave.JobID
GROUP BY jd.JobID, jd.JobDept;


/*Which employees have taken the most leaves?*/
SELECT e.EmpID,
       e.FirstName,
       e.LastName,
       COUNT(l.LeaveID) AS Total_Leaves
FROM Employee e
JOIN Leaves l
     ON e.EmpID = l.EmpID
GROUP BY e.EmpID, e.FirstName, e.LastName
ORDER BY Total_Leaves DESC;


/*What is the total number of leave days taken company-wide?*/
SELECT COUNT(LeaveID) AS Total_Leave_Days
FROM Leaves;


/*How do leave days correlate with payroll amounts?*/
SELECT e.EmpID,
       e.FirstName,
       e.LastName,
       COUNT(l.LeaveID) AS Total_Leaves,
       AVG(sb.Amount) AS Avg_Salary
FROM Employee e
JOIN Leaves l
     ON e.EmpID = l.EmpID
JOIN Payroll p
     ON e.EmpID = p.EmpID
JOIN salary_bonus sb
     ON p.SalaryID = sb.SalaryID
GROUP BY e.EmpID, e.FirstName, e.LastName
ORDER BY Total_Leaves DESC;


/*5. PAYROLL AND COMPENSATION ANALYSIS*/
/*What is the total monthly payroll processed?*/
SELECT YEAR(Date) AS Year,
       MONTH(Date) AS Month,
       SUM(TotalAmount) AS Total_Monthly_Payroll
FROM Payroll
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Year, Month;


/*What is the average bonus given per department?*/
SELECT jd.JobDept AS Department,
       AVG(sb.Bonus) AS Average_Bonus
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.JobDept;

/*Which department receives the highest total bonuses?*/
SELECT jd.JobDept AS Department,
       SUM(sb.Bonus) AS Total_Bonus
FROM JobDepartment jd
JOIN salary_bonus sb
     ON jd.JobID = sb.JobID
GROUP BY jd.JobID, jd.JobDept
ORDER BY Total_Bonus DESC
LIMIT 1;






/*What is the average value of total_amount after considering leave deductions?*/
SELECT AVG(TotalAmount) AS Avg_Pay_After_Leave_Deductions
FROM Payroll;









