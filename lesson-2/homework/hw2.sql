Lesson 2: DDL and DML Commands
Notes before doing the tasks:

Tasks should be solved using SQL Server.
Case insensitivity applies.
Alias names do not affect the score.
Scoring is based on the correct output.
One correct solution is sufficient.
Basic-Level Tasks (10)

--Create a table Employees with columns: EmpID INT, Name (VARCHAR(50)), and Salary (DECIMAL(10,2)).

 create table Employees (
    EmpID int,
    Name varchar(50),
    Salary decimal(10,2));

--Insert three records into the Employees table using different INSERT INTO approaches (single-row insert and multiple-row insert).

insert into Employees (EmpID, Name, Salary)
  values (1, 'Sardor', 6500.00);

  insert into Employees (EmpID, Name, Salary)
  values (2, 'Adolat', 5200.00),
       (3, 'Nodir', 4800.00);

-- Update the Salary of an employee to 7000 where EmpID = 1.
  
  update Employees 
  set Salary = 7000
  where EmpID = 1

-- Delete a record from the Employees table where EmpID = 2.

 delete from Employees
  where EmpID = 2

-- Give a brief definition for difference between DELETE, TRUNCATE, and DROP.

-- DELETE: tanlangan qatorlarni o'chiradi (WHERE ishlaydi), jadval qoladi.
-- TRUNCATE: barcha qatorlarni o'chiradi, jadval qoladi, tezroq ishlaydi.
-- DROP: jadvalning o'zi va tuzilmasi o'chiriladi.


--Modify the Name column in the Employees table to VARCHAR(100).

 alter table Employees
  alter column Name varchar(100)


--Add a new column Department (VARCHAR(50)) to the Employees table.

  alter table Employees
  add Department varchar(50)



-- Change the data type of the Salary column to FLOAT.

alter table Employees
  alter column Salary float


--Create another table Departments with columns DepartmentID (INT, PRIMARY KEY) and DepartmentName (VARCHAR(50))

 create table Departments (DepartmentID int primary key,
              DepartmentName varchar(50))
.
--Remove all records from the Employees table without deleting its structure.

Truncate table Employees

Intermediate-Level Tasks (6)

-- Insert five records into the Departments table using INSERT INTO SELECT method(you can write anything you want as data).

insert into Departments (DepartmentID, DepartmentName)
  values (1,'HR'),
  (2, 'Finance'),
  (3, 'Budget'),
  (4, 'Strategy'),
  (5, 'IT');
-- Update the Department of all employees where Salary > 5000 to 'Management'.
 update  employees
  set salary='Management'
  where salary>5000


--Write a query that removes all employees but keeps the table structure intact.

Delete from Employees 

-- Drop the Department column from the Employees table.
alter table Employees
  drop column Department;
-- Rename the Employees table to StaffMembers using SQL commands.

 Exec sp_rename 'Employees', 'StaffMembers'; 

-- Write a query to completely remove the Departments table from the database.

drop table if exists Departments


Advanced-Level Tasks (9)


--Create a table named Products with at least 5 columns, including: ProductID (Primary Key), ProductName (VARCHAR), Category (VARCHAR), Price (DECIMAL)

 DROP TABLE IF EXISTS PRODUCTS
  Create table Products(
    ProductID INT primary key, 
    ProductName varchar(50), 
    Category varchar(50), 
    Price DECIMAL (10,2)
    );
-- Add a CHECK constraint to ensure Price is always greater than 0.

Alter table Products
  add constraint CK_Products_Price_Positive
  check (Price > 0);


--Modify the table to add a StockQuantity column with a DEFAULT value of 50.

Alter table Products
  add StockQuantity int constraint DF_Products_Stock default 50;


--Rename Category to ProductCategory

Exec sp_rename 'Products.Category', 'ProductCategory', 'COLUMN';


--Insert 5 records into the Products table using standard INSERT INTO queries.

insert into Products (ProductID, ProductName) values 
  
  (1,'Apple'), 
  (2,'Banana'), 
  (3,'Lemon'), 
  (4,'Peach'), 
  (5,'Mango'); 


-- Use SELECT INTO to create a backup table called Products_Backup containing all Products data.

Select *into Products_Backup from Products;

--Rename the Products table to Inventory.

exec sp_rename 'Products', 'Inventory';

--Alter the Inventory table to change the data type of Price from DECIMAL(10,2) to FLOAT.

alter table Inventory
  alter column price float;


--Add an IDENTITY column named ProductCode that starts from 1000 and increments by 5 to Inventory table.

ALTER TABLE Inventory
ADD ProductCode INT IDENTITY(1000, 5);
