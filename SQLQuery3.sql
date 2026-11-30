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


















