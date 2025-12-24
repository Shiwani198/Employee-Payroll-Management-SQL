# Employee Payroll Management System (SQL Project)

##  Project Overview
This project is a **mini Employee Payroll Management System** implemented using **SQL**.  
It demonstrates the management of employees, departments, salaries, and attendance within a relational database.

This project highlights key **SQL concepts and skills**:

- Database creation and table design
- Primary and foreign key relationships
- JOIN queries across multiple tables
- Data insertion and retrieval
- Sorting and filtering
- Attendance tracking and status reporting

This project is suitable for **portfolio showcases, resumes, and technical interviews**, and it demonstrates **practical SQL and database management skills**.

---

## Database Structure

### 1. Department Table
| Column   | Type        | Description         |
|----------|------------|-------------------|
| dept_id  | INT (PK)   | Unique Department ID |
| dept_name| VARCHAR(50)| Name of Department |

### 2. Employee Table
| Column   | Type        | Description                  |
|----------|------------|------------------------------|
| emp_id   | INT (PK)   | Unique Employee ID           |
| emp_name | VARCHAR(50)| Employee Name                |
| salary   | INT        | Employee Salary              |
| dept_id  | INT (FK)   | Department ID (Foreign Key) |

### 3. Attendance Table
| Column       | Type        | Description                  |
|--------------|------------|------------------------------|
| emp_id       | INT (PK, FK)| Employee ID                 |
| working_days | INT        | Number of days worked        |
| status       | VARCHAR(10)| Attendance status (Present / Absent) |

---

## Sample Data

- **Departments:** HR, IT, Finance, Marketing, Operations, Sales  
- **Employees:** Amit, Neha, Rohit, Pooja, Ravi, Sneha, Karan, Anjali, Vikas, Meena, Arjun, Nisha, Sahil, Priya  
- **Attendance:** Random working days with Present/Absent status  

---

## Main Query

Displays all employees with:

- Employee ID  
- Name  
- Department  
- Salary  
- Working Days  
- Attendance Status  

**Example Result Table:**

| emp_id | emp_name   | dept_name | salary | working_days | status  |
|--------|------------|-----------|--------|--------------|--------|
| 102    | Neha       | HR        | 60000  | 28           | Present |
| 112    | Nisha      | HR        | 49000  | 26           | Present |
| 105    | Ravi       | HR        | 48000  | 24           | Absent  |
| 106    | Sneha      | IT        | 72000  | 29           | Present |
| 111    | Arjun      | IT        | 67000  | 28           | Present |
| 103    | Rohit      | IT        | 55000  | 25           | Absent  |
| 101    | Amit       | IT        | 50000  | 26           | Present |
| 114    | Priya      | Finance   | 76000  | 30           | Present |
| 104    | Pooja      | Finance   | 65000  | 27           | Present |
| 107    | Karan      | Finance   | 53000  | 26           | Present |
| 108    | Anjali     | Marketing | 61000  | 27           | Absent  |
| 113    | Sahil      | Marketing | 54000  | 24           | Absent  |
| 109    | Vikas      | Operations| 45000  | 23           | Present |
| 110    | Meena      | Sales     | 58000  | 25           | Absent  |

---

## How to Run

1. Open **MySQL Workbench** or any SQL client.  
2. Copy the `employee_payroll.sql` file content.  
3. Execute the script to **create the database, tables, and sample data**.  
4. Run the main query to view the result table.  

---

## Skills Highlighted

- SQL Database Design  
- Table Relationships (Primary & Foreign Keys)  
- JOIN Queries Across Multiple Tables  
- Sorting, Filtering, and Attendance Status  
- Data Management and Query Optimization  

---

