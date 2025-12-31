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

