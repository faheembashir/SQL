	/* Data defination language (DDL) create and Modify or delete database objects(such as tables , columns and indexes) or in simple words make things exists.Works on columns

1. CREATE
2. ALTER----changes sturucture
3. DROP----Data and structure
4. TRUNCATE---


Data Manipulation language(DML): works on rows (values)
1.Insert---
2.Update---
3.Delete---Individual row 
4. Select ----Retrival of data */


create database ilsdb
use ilsdb

create table student(	
Name varchar(30),
Address varchar(30),
Class varchar(30)
)



alter table student
add Roll_no int
alter table student
drop Column address 

use ilsdb

create table employe(
id int,
Name varchar(30),
Address varchar(30),
salary int
)
select * from employe


insert into employe(id,Name,Address,salary)
values
(1,'faheem','Pulwama',10),
(2,'towheed','kakapora',40),
(3,'wasiq','Pampore',80),
(4,'shahid','srg',45)




update employe
set name='zaieem'
where id=1
delete employe
where id=1



select * from employe
where salary>=40

insert into employe(id,Name,Address,salary)
values
(5,'owias','mumb',73)


create table employee(
id int primary key,
Name varchar(30) not null,
Email varchar(30) unique not null,
Address varchar(30) default 'Kashmir',
Age int Check(Age>0)

)
drop table employee
Select * from employee

insert into employee(id,Name,Email,Age)
values
(1,'Faheem','f@gmail.com', 22)

delete from employee 
insert into employee(id,Name,Email)
values
(2,'zaieem','z@gmail.com')




use ilsdb
create table employee(
id int primary key,
Name varchar(30) not null,
Email varchar(30) unique not null,
Address varchar(30) default 'Kashmir',
Age int Check(Age>0),
salary int
)


select * from employee


INSERT INTO employee  (id, name, email, address, age, salary)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', 25, 35000),
(2, 'Amit Kumar', 'amit@gmail.com', 'Mumbai', 28, 45000),
(3, 'Priya Singh', 'priya@gmail.com', 'Bangalore', 24, 30000),
(4, 'Neha Verma', 'neha@gmail.com', 'Pune', 27, 40000),
(5, 'Arjun Mehta', 'arjun@gmail.com', 'Jaipur', 30, 55000),
(6, 'Sneha Gupta', 'sneha@gmail.com', 'Chandigarh', 26, 38000),
(7, 'Vikram Singh', 'vikram@gmail.com', 'Srinagar', 32, 60000),
(8, 'Anjali Sharma', 'anjali@gmail.com', 'Hyderabad', 23, 28000),
(9, 'Rohit Malhotra', 'rohit@gmail.com', 'Chennai', 29, 50000),
(10, 'Pooja Reddy', 'pooja@gmail.com', 'Kolkata', 25, 32000),
(11, 'Karan Patel', 'karan@gmail.com', 'Ahmedabad', 35, 75000),
(12, 'Simran Kaur', 'simran@gmail.com', 'Amritsar', 31, 65000),
(13, 'Aditya Joshi', 'aditya@gmail.com', 'Dehradun', 22, 25000),
(14, 'Meera Nair', 'meera@gmail.com', 'Kochi', 28, 42000),
(15, 'Sahil Khan', 'sahil@gmail.com', 'Srinagar', 26, 48000),
(16, 'Riya Kapoor', 'riya@gmail.com', 'Noida', 24, 33000),
(17, 'Manish Yadav', 'manish@gmail.com', 'Lucknow', 33, 58000),
(18, 'Divya Iyer', 'divya@gmail.com', 'Mysore', 27, 39000),
(19, 'Farhan Ahmed', 'farhan@gmail.com', 'Jammu', 30, 52000),
(20, 'Tanya Das', 'tanya@gmail.com', 'Bhopal', 29, 46000)



select * from employee
order by age desc

select * from employee
where id=11

select * from employee
where age>25

select top 1 * from employee
order by age desc

select * from employee
order by salary 

select * from employee
where address ='Srinagar' and salary>=30000

select * from employee
where salary between 10000 and 30000


select * from employee
where name like '%a'

select * from employee 
where name like 'k%'


CREATE TABLE HOUSE(
ID INT PRIMARY KEY,
NAME VARCHAR(30) NOT NULL,
ADDRESS VARCHAR(30) UNIQUE

)
Drop table HOUSE
SELECT * FROM HOUSE

INSERT INTO HOUSE(ID,NAME,ADDRESS)
VALUES(1,'FAHEEM','PULWAMA')
INSERT INTO HOUSE (ID ,NAME)
VALUES(2,'SHAHID')
INSERT INTO HOUSE (ID ,NAME,Address)
VALUES(3,'OWIAS','Kashmir')



````````````````````````````````

use ilsdb
select * from train

Select address, count(*) from employee
group by address 

select max(salary) from employee
group by address


select fare from train

use ilsdb

select address, count(*) from employe
group by address
having count(*) > 1

select address, sum(salary) from employe
group by address
having sum(salary) >10000

select avg(salary) from employee
where address='dehlhi'

select address, avg(salary) from employee
group by address
having avg(salary)>35000

select address, count(*) as no_employ from employee
group by address
order by no_employ desc

select address, avg(age) from employee
group by address
having AVG(age)>27


drop table employee
drop table employe
drop table department

create table department(	
Deptid int primary key,
DeptName varchar(30) Unique,
DeptLocation varchar(30) not null
)

select * from department

INSERT INTO department(Deptid,DeptName,DeptLocation)
VALUES
(100,'CS','srg'),
(101,'Sales','blr'),
(102,'HR','pul')

select * from department

CREATE TABLE employe
(
EmpId int primary key,
Name varchar(30) Not null,
Salary int Not null,
Age int Not null,
Address varchar(30) Not null,
DeptId int,
Foreign key(DeptId) references department(deptId)
)
select * from employe

INSERT INTO employe (EmpId, Name, Salary, Age, Address, DeptId)
VALUES
(1, 'Aamir', 35000, 24, 'Srinagar', 100),
(2, 'Rahul', 42000, 28, 'Bangalore', 101),
(3, 'Zaid', 50000, 32, 'Pulwama', 102),
(4, 'Arjun', 30000, 23, 'Delhi', 100),
(5, 'Sameer', 45000, 29, 'Mumbai', 101),
(6, 'Bilal', 55000, 35, 'Srinagar', 102),
(7, 'Rohan', 38000, 26, 'Jammu', 100),
(8, 'Adil', 60000, 38, 'Anantnag', 102),
(9, 'Karan', 32000, 25, 'Chandigarh', 101),
(10, 'Faizan', 48000, 30, 'Baramulla', 100),
(11, 'Aman', 27000, 22, 'Delhi', 101),
(12, 'Danish', 52000, 34, 'Srinagar', 102),
(13, 'Vikas', 40000, 27, 'Pune', 100),
(14, 'Umar', 65000, 40, 'Pulwama', 102),
(15, 'Ravi', 36000, 24, 'Mumbai', 101),
(16, 'Imran', 47000, 31, 'Srinagar', 100),
(17, 'Nikhil', 33000, 25, 'Jammu', 101),
(18, 'Yasir', 58000, 36, 'Anantnag', 102),
(19, 'Sahil', 39000, 28, 'Delhi', 100),
(20, 'Mohit', 44000, 29, 'Bangalore', 101),
(21, 'Tariq', 62000, 39, 'Pulwama', 102),
(22, 'Deepak', 31000, 23, 'Pune', 100),
(23, 'Shahid', 49000, 33, 'Srinagar', 101),
(24, 'Akhil', 37000, 26, 'Mumbai', 100),
(25, 'Naveed', 53000, 35, 'Baramulla', 102),
(26, 'Rizwan', 41000, 28, 'Jammu', 101),
(27, 'Sanjay', 34000, 24, 'Delhi', 100),
(28, 'Irfan', 57000, 37, 'Anantnag', 102),
(29, 'Manoj', 46000, 30, 'Pune', 101),
(30, 'Waseem', 51000, 34, 'Srinagar', 100);

select avg(salary) from employe
---- salary less than average salary
select * from employe
where salary<(select avg(salary) from employe)

---- 2nd highest salary
select  max(salary) from employe
where salary < (select max(salary) from employe)

-- 3rd highest salary

select max(salary) from employe
where salary < (select max(salary) from employe
where salary < (select max(salary) from employe)
)
-- working in same dept as sameer
select * from employe
where deptid=(select deptid from employe
where name='sameer'
)
-- earning same salary as sameer
select * from employe
where salary=(select salary from employe
where name='sameer'
)
-- higest salary in each department

select * from employe e
where salary=(
select max(salary) from employe
where deptid=e.deptid
)


use ilsdb


----- HOME WORK -----------


--- salary greater than average salary

select * from employe
where salary>(select avg(salary) from employe)


---- age greater than avg age

select * from employe
where age>(select avg(age) from employe)

-- earning more than zaid
select * from employe
where salary >(select salary from employe
where name='zaid'
)



----- address same as sameer
select * from employe
where address=(select address from employe
where name='sameer'
)


--- employes belonging to cs department

select * from employe
where deptid=(select deptid from department
where deptname='CS'
)


-----employes not in sales


select * from employe
where deptid not in (select deptid from department 
where deptname='Sales'
)


---name and locaion of the department where the higest paid employe works

select deptname ,deptlocation from department
where deptid=(select deptid from employe 
where salary=(select max(salary) from employe
)
)


--- passengers paid same fare as passenger 12

select * from train
where fare=(select fare from train
where passengerid=12
)

---pasengers whose age is equal to the oldest female

select * from train 
where Age=(
select MAX(age) from train
where Sex='female'
)

--- passengers having same fare as passenger class 3

select * from train
where fare in (select fare from train
where Pclass=3
)


--- fare paid by passengers which is greater tha avg fare paid female pasengers
SELECT *
FROM train
WHERE Fare >
(
    SELECT AVG(Fare)
    FROM train
    WHERE Sex = 'female'
);


use ilsdb


select * from department

select * from employe

insert into department(Deptid,DeptName,DeptLocation)
values
(103,'CC','GBL'),
(104,'Help','Kul')

drop table employe

insert into employe(EmpId,Name,Salary,Age,Address)
values
(31,'Rahil',20000,23,'Islamabad'),
(32,'Shahid',30000,24,'Baramula')

----- joins ------

---inner join
select e.name, d.deptname from employe e join department d
on e.DeptId=d.Deptid

---Left join

select e.name, d.deptname from employe e left join department d
on e.deptId=d.Deptid

--- Right join
select e.name, d.deptname from employe e right join department d
on e.deptId=d.deptid


--full outer join   
select e.name, d.deptname from employe e full outer join department d
on e.deptId=d.deptId
