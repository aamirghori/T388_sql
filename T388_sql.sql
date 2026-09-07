use T388_db;
select database();
show databases;

CREATE TABLE Employee (
EmployeeId INT PRIMARY KEY,
FullName VARCHAR(45) NOT NULL,
Department VARCHAR(45) NOT NULL,
Salary float NOT NULL,
Gender VARCHAR(45) NOT NULL,
Age INT NOT NULL
);
select  *from Employee;
insert into employee values 
(1001,"John Doe","IT",35000,"Male",25), 
(1002, 'Mary Smith', 'HR', 45000, 'Female', 27), 
(1003, 'James Brown', 'Finance', 50000, 'Male', 28), 
(1004, 'Mike Walker', 'Finance', 50000, 'Male', 28),
(1005, 'Linda Jones', 'HR', 75000, 'Female', 26), 
(1006, 'Anurag Mohanty', 'IT', 35000, 'Male', 25), 
(1007, 'Priyanka Dewangan', 'HR', 45000, 'Female', 27), 
(1008, 'Sambit Mohanty', 'IT', 50000, 'Male', 28), 
(1009, 'Pranaya Kumar', 'IT', 50000, 'Male', 28), 
(1010, 'Hina Sharma', 'HR', 75000, 'Female', 26);
DELETE FROM EMPLOYEE WHERE GENDER ="MALE";
DELETE FROM EMPLOYEE WHERE AGE >25;
ALTER TABLE EMPLOYEE ADD Location varchar(10);
ALTER TABLE EMPLOYEE ADD Bonus float after salary;
ALTER TABLE EMPLOYEE ADD Title varchar(5) first;

ALTER TABLE EMPLOYEE MODIFY fullname varchar(35);

ALTER TABLE EMPLOYEE CHANGE COLUMN LOCATION ADDRESS Varchar(36); 
DESC EMPLOYEE;

UPDATE EMPLOYEE SET LOCATION="THANE";
ALTER TABLE EMPLOYEE
DROP LOCATION, DROP BONUS, DROP TITLE;
DESC EMPLOYEE;

UPDATE EMPLOYEE SET LOCATION ="Dombivili"
WHERE DEPARTMENT = "IT";
DESC EMPLOYEE;

UPDATE EMPLOYEE SET TITLE ="Mrs."
where gender = "Female";

UPDATE EMPLOYEE SET BONUS = SALARY*0.05;
