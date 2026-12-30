CREATE DATABASE TEST;

USE TEST;

CREATE TABLE department(
Dept_ID int primary key,
Dept_name varchar(30));

CREATE TABLE employee(
Emp_ID int primary key,
Emp_name varchar(50),
Dept_ID int ,
salary decimal(10,2),
city varchar(30),
joinDate date )

insert into department
values
(1,'IT'),
(2, 'HR'),
(3,'Sales');

insert into employee
values
(1,'Asha',1,35000,'Kochi','2024-01-15'),
(2,'Binu',2,28000,'Calicut','2023-06-10'),
(3,'Charan',1,42000,'Kochi','2022-11-01'),
(4,'Diya',3,30000,'Thrissur','2024-03-20'),
(5,'Eshan',3,38000,'Calicut','2021-08-05'),
(6,'Farah',2,32000,'Kochi','2025-02-12');



select * from employee;

select * from department;


1)
select * from employee;

2)
select * from employee where salary >30000;

3)
select * from employee where city='Kochi' order by salary desc;

4)
select Dept_ID,count(*) as total_employees  from employee  group by Dept_ID ;

5)
select Dept_ID,avg(salary) as average_salary from employee group by Dept_ID;

6)
select * from employee;

select * from department;

select Emp_name,Dept_name,salary
from employee
inner join
department
on employee.Dept_ID =department.Dept_ID;

7)
select min(salary) as lowest_salary from employee;
select max(salary) as highest_salary from employee;


create table customer1(
Cus_ID int primary key,
Cus_name varchar(50),
City varchar(30));

create table orders(
Ord_ID int primary key,
Cus_ID int,
Order_date date,
Amount decimal(10,2),
Order_status varchar(20));

insert into customer1
values
(1,'Nila','Kochi'),
(2,'Arun','Calicut'),
(3,'Sara','Kochi'),
(4,'Vivek','Kannur');

insert into orders
values
(201,1,'2025-01-10',4500,'Delivered'),
(202,2,'2025-01-12',2500,'Pending'),
(203,1,'2025-02-05',3200,'Delivered'),
(204,3,'2025-02-11',7000,'Cancelled'),
(205,4,'2025-03-01',1800,'Delivered'),
(206,2,'2025-03-08',5200,'Delivered');

SELECT * FROM ORDERS;
SELECT * FROM CUSTOMER1


1)
select * from orders where Order_status ='Delivered'

2)
select * from orders where Amount BETWEEN 2000 AND 5000;

3)
SELECT Cus_name,
Ord_ID,Order_date,Amount,Order_status
from customer1
inner join
orders on customer1.Cus_ID=orders.Cus_ID;

4)
SELECT Cus_name,sum(Amount) as TOTAL_AMOUNT
from customer1
inner join
orders on customer1.Cus_ID=orders.Cus_ID
group by customer1.Cus_name;

5)
select Order_status,count(*) as Total_Count
from Orders group by Order_status

6)
select Cus_name,City
from customer1
left join Orders
on customer1.Cus_ID=Orders.Cus_ID
where Ord_ID is null;

7)
select top 1 Cus_ID,sum(Amount) as Total_Amount 
from orders group by Cus_ID
order by Total_Amount desc;