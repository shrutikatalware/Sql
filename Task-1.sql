-- 1. Create a table named Employee Details with the following 10 columns and use suitable constrint for every column:
Create table Employee_Details(EmployeeID serial, 
FirstName Varchar(50), 
LastName Varchar(50), 
Email Varchar(100), 
PhoneNumber Varchar(15), 
HireDate Date, 
Salary Decimal(10,2),
DepartmentID int,
isActive Boolean, 
JobTitle varchar(100)
)

-- 2. Insert data into the Employee_Details Table

Insert into  Employee_Details (EmployeeId,FirstName,LastName,Email,PhoneNUmber,HireDate,Salary,DepartmentID,IsActive,JobTitle)values(1,'Shrutika','Talware','shrutika@gmail.com',987654321,'2024-12-12',25000,1,'Yes','Software Engineering')
Insert into  Employee_Details (EmployeeId,FirstName,LastName,Email,PhoneNumber,HireDate,Salary,DepartmentID,IsActive,JobTitle)values(2,'Rani','Shau','shau@gmail.com',9876523321,'2024-12-13',26000,2,'Yes','HR Manager')
Insert into  Employee_Details (EmployeeId,FirstName,LastName,Email,PhoneNumber,HireDate,Salary,DepartmentID,IsActive,JobTitle)values(3,'Monu','Patel','monu@gmail.com',987654389,'2024-12-14',27000,3,'No','Project Manager')
Insert into  Employee_Details (EmployeeId,FirstName,LastName,Email,PhoneNumber,HireDate,Salary,DepartmentID,IsActive,JobTitle)values(4,'Riya','Oberoi','Riya@gmail.com',997654321,'2024-12-15',28000,1,'Yes','Office Manager')
Insert into  Employee_Details (EmployeeId,FirstName,LastName,Email,PhoneNumber,HireDate,Salary,DepartmentID,IsActive,JobTitle)values(5,'Sakashi','Rao','sakshi@gmail.com',987676321,'2024-12-19',29000,1,'Yes','Software Engineering')


-- 3. Insert data from a CSV file into the existing Employee_Details table that you created in Task 1.

--4.  Update the EmployeeDetails table by setting the DepartmentID to 0 for all employees 
		--where IsActive is set to False.
		Update Employee_Details set DepartmentId =0 where IsActive ='False'
		Select * from Employee_Details

		
--5.   Increase the Salary by 8% for employees who meet the following conditions: 
-- • IsActive = False 
-- • DepartmentID = 0 
-- • JobTitle is one of the following: 
-- 1. HR Manager 2. Financial Analyst 3. Business Analyst 4. Data Analyst
	
	update Employee_Details 
	set Salary =Salary * 1.08 
	Where IsActive =False
	AND DepartmentID=0
	AND JobTitle IN(
	'HR Manager',
	'Financial Analyst',
	'Business Analyst',
	'Data Analyst'
	)
	drop table Employee_details
-- 6. Retrieve the FirstName and LastName of employees whose Salary is between 
-- 30,000 and 50,000 and display the results as Name (for FirstName) and Surname (for 
-- LastName).
	select Firstname as Name, LastName as Surname from Employee_details where salary between 30000 and 50000

-- 	7. Retrieve all data from the Employee_Details table where the FirstName starts with 
-- the letter 'A'. 
	Select Firstname from Employee_Details where FirstName like 'A%'

-- 8. Delete the rows from the Employee_Details table where the EmployeeID is between 
-- 1 and 5.
	Delete from Employee_details where EmployeeID between 1 and 5

-- 9. Change the name of the table and specific column names in the existing database 
-- structure to enhance clarity. 
-- 	Instructions: 
-- 1. Rename the table from Employee_Details to employee_database. 
-- 2. Rename the columns as follows: 
-- o Change FirstName to Name. 
-- o Change LastName to Surname.
	ALter table Employee_details rename to employee_database
	Alter table employee_database rename FirstName to Name
	ALter table employee_database rename Lastname to Surname
	
-- 10: Add State Column and Update Data in PostgreSQL 
-- 1. Enhance the employee_database table by adding a new column for State and           
-- populating it based on the IsActive status of employees. 
-- Instructions 
-- 1. Add a new column named State with the following specifications: 
-- o Data type: VARCHAR 
-- o Constraint: NOT NULL 
-- 2. Update the State column with the following conditions: 
-- o Set State to 'India' for all employees where IsActive is TRUE. 
-- o Set State to 'USA' for all employees where IsActive is FALSE.

	Alter table employee_database add column state varchar not null Default 'India'
	Update employee_database
	set State ='India'
	Where IsActive ='True'
	Update employee_database
	set State = 'USA'
	where IsActive = 'False'

	