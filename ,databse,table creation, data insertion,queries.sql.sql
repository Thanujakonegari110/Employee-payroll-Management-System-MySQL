ALTER TABLE EMPLOYEE
ADD CONSTRAINT F1 FOREIGN KEY (DEPT_ID) REFERENCES DEPARTMENT(DEPT_ID);
DESC EMPLOYEE;
ALTER TABLE EMPLOYEE
ADD PHONE VARCHAR(15) NOT NULL;
DESC EMPLOYEE;
alter table employee
rename column PHONE to phone;
desc employee;
create table salary(salary_id int primary key,emp_id int,basic_salary decimal(10,2),bonus decimal(10,2),deduction decimal(10,2),foreign key(emp_id)references employee(emp_id));
create table attendance(attendance_id int primary key,emp_id int,attendance_date date,status varchar(30),foreign key(emp_id) references employee(emp_id));
rename table attendance to present;
rename table present to attendance;
create table leave_record(leave_id int primary key,emp_id int,leave_type varchar(20),start_date date,end_date date,reason varchar(100),foreign key(emp_id) references employee(emp_id));
show tables;
describe employee;

alter table leave_record modify reason varchar(100) not null;
alter table leave_record modify reason varchar(100);
desc leave_record;
insert into department values(101,'HR','Hyderabad'),(102,'IT','Banaglore'),(103,'Finance','Chennai'),(104,'Sales','Mumbai'),(105,'Marketing','Pune');
select * from department;
desc employee;
INSERT INTO Employee VALUES
(1,'Rahul','Sharma','Male',25,'rahul@gmail.com','2024-01-10',102,'9876543210'),
(2,'Priya','Reddy','Female',24,'priya@gmail.com','2024-02-15',101,'9876543211'),
(3,'Amit','Kumar','Male',28,'amit@gmail.com','2024-03-05',103,'9876543212'),
(4,'Sneha','Patel','Female',26,'sneha@gmail.com','2024-01-20',104,'9876543213'),
(5,'Arjun','Verma','Male',27,'arjun@gmail.com','2024-04-12',105,'9876543214'),
(6,'Kiran','Rao','Male',24,'kiran@gmail.com','2024-02-08',102,'9876543215'),
(7,'Anjali','Singh','Female',25,'anjali@gmail.com','2024-03-14',101,'9876543216'),
(8,'Vijay','Naidu','Male',29,'vijay@gmail.com','2024-05-10',103,'9876543217'),
(9,'Pooja','Joshi','Female',23,'pooja@gmail.com','2024-06-01',104,'9876543218'),
(10,'Rakesh','Yadav','Male',30,'rakesh@gmail.com','2024-07-18',105,'9876543219');
select * from employee;
select first_name,last_name,dept_id from employee
where dept_id in (select dept_id from department where dept_name="IT");
select first_name from employee where first_name like "A%";
select dept_id,location from department where location="hyderabad";
select dept_id,first_name from employee where dept_id=106;
INSERT INTO Salary VALUES
(1,1,45000,3000,1000),
(2,2,40000,2000,500),
(3,3,55000,4000,1500),
(4,4,38000,1500,500),
(5,5,42000,2500,1000),
(6,6,47000,2000,1000),
(7,7,39000,1500,500),
(8,8,60000,5000,2000),
(9,9,36000,1000,500),
(10,10,50000,3000,1500);
select * from salary;
select * from employee;
INSERT INTO Attendance VALUES
(1,1,'2025-07-01','Present'),
(2,2,'2025-07-01','Present'),
(3,3,'2025-07-01','Absent'),
(4,4,'2025-07-01','Present'),
(5,5,'2025-07-01','Present'),
(6,6,'2025-07-01','Absent'),
(7,7,'2025-07-01','Present'),
(8,8,'2025-07-01','Present'),
(9,9,'2025-07-01','Present'),
(10,10,'2025-07-01','Absent');
select * from attendance;
INSERT INTO Leave_Record VALUES
(1,2,'Sick Leave','2025-07-05','2025-07-06','Fever'),
(2,4,'Casual Leave','2025-07-10','2025-07-11','Personal Work'),
(3,6,'Medical Leave','2025-07-12','2025-07-14','Hospital'),
(4,8,'Earned Leave','2025-07-20','2025-07-22','Vacation'),
(5,10,'Casual Leave','2025-07-25','2025-07-25','Family Function');
select * from leave_record;
select * from employee;
select first_name,email from employee;
select * from employee where age>25;
select * from employee where gender="Female";
select * from employee where dept_id in (select dept_id from department where dept_name="IT");
SELECT * FROM EMPLOYEE ORDER BY AGE DESC;
SELECT * FROM EMPLOYEE ORDER BY AGE;
SELECT * FROM EMPLOYEE WHERE EMP_ID IN (1,2,3,4,5);
SELECT * FROM EMPLOYEE LIMIT 5;
SELECT FIRST_NAME FROM EMPLOYEE LIMIT 11 ;
SELECT * FROM EMPLOYEE;
SELECT * FROM EMPLOYEE WHERE HIRE_DATE>'2024-03-01';
SELECT * FROM EMPLOYEE WHERE AGE BETWEEN 24 AND 28;
SELECT * FROM EMPLOYEE WHERE FIRST_NAME LIKE 'A%';
SELECT * FROM EMPLOYEE WHERE EMAIL LIKE'%GMAIL.COM';
SELECT COUNT(*) FROM EMPLOYEE;
SELECT MAX(BASIC_SALARY+BONUS+DEDUCTION) FROM SALARY;
SELECT BASIC_SALARY FROM SALARY;
SELECT MAX(BASIC_SALARY)as maximum_salary FROM SALARY;
select avg(basic_salary) as avg_salary from salary;
select (basic_salary+bonus+deduction) as total_salary ,salary.* from salary;
select sum(basic_salary) from salary;
select min(basic_salary) as "minimum salary" from salary;
select * from salary where basic_salary>45000;
select * from employee where dept_id in (select dept_id from department where dept_name='finance');
select count(*),dept_id from employee group by dept_id;
use payroll_database;
select avg(s.basic_salary),e.dept_id from salary s join  employee e on s.emp_id=e.emp_id group by e.dept_id;

select min(s.basic_salary),e.dept_id from salary s join employee e on s.emp_id=e.emp_id group by e.dept_id;
select dept_id,count(*) from employee group by dept_id having count(*)>1; 
select e.dept_id,avg(s.basic_salary) from salary s join employee e on s.emp_id=e.emp_id group by e.dept_id having avg(s.basic_salary)>45000;
select e.dept_id,sum(s.basic_salary) from salary s join employee e on s.emp_id=e.emp_id group by e.dept_id having sum(s.basic_salary)>80000;
select e.dept_id,max(s.basic_salary) 
from salary s 
join employee e
on e.emp_id=s.emp_id
group by e.dept_id
having max(s.basic_salary)>50000;
select e.dept_id,min(s.basic_salary) 
from salary s 
join employee e
on e.emp_id=s.emp_id
group by e.dept_id
having min(s.basic_salary)<40000;
select * from employee;

select d.dept_name,count(e.emp_id)
from employee e 
join department d
on d.dept_id=e.dept_id
group by d.dept_name;

select e.first_name,d.dept_name
from employee e
inner join department d
on e.dept_id=d.dept_id;
use payroll_database;
use payroll_database;
select e.first_name,d.dept_name,s.basic_salary
from employee e
 inner join salary s
 on s.emp_id=e.emp_id 
 inner join department d 
 on e.dept_id=d.dept_id;
 select (s.basic_salary+s.bonus-s.deduction)
 from salary s inner join employee e
 on s.emp_id=e.emp_id;
 select e.emp_id,e.first_name,a.attendance_date,a.status
 from employee e 
 inner join attendance a
 on e.emp_id=a.emp_id;
 select e.first_name,e.last_name,l.reason,l.leave_type
 from employee e
 inner join leave_record l
 on l.emp_id=e.emp_id;
 select e.first_name,e.last_name,e.emp_id,l.leave_type
 from employee e 
 left join leave_record l
 on e.emp_id=l.emp_id;
 select d.dept_id,d.dept_name,e.first_name
 from department d
 right join employee e
 on d.dept_id=e.dept_id;
 select e.first_name,s.basic_salary
 from employee e inner join salary s
 on e.emp_id=s.emp_id
 where s.basic_salary>45000;
 select e.first_name,d.dept_name,d.dept_id
 from employee e inner join department d
 on e.dept_id=d.dept_id
 where d.dept_name='it';
 select first_name from employee
 union 
 select dept_name from department;
 use payroll_database;
 select dept_name from department where exists (select dept_id from employee where employee.dept_id=department.dept_id);
 select dept_name from department where not exists (select dept_id from employee where employee.dept_id=department.dept_id);
 select basic_salary from salary s1 where (select count(distinct basic_salary) from salary s2 where s1.basic_Salary<s2.basic_Salary=1);
 show create table employee;
 select constraint_name,constraint_type
 from information_schema.table_constraints
 where table_schema='payroll_database'
 and table_name='department';
 select first_name from employee where emp_id in (select emp_id from salary where  basic_salary> (select avg(basic_salary) from salary));
 select first_name 
 from employee 
 union  all
 select dept_name
 from department;
 select emp_id,
        basic_salary,  
        case
			when basic_salary>=50000 then 'high'
			when basic_salary>30000 and basic_salary<50000 then 'medium'
			else 'low'
		end
 from salary;
 use payroll_database;
 update salary
 set basic_salary=35000
 where salary_id=3;
 select * from salary;
 commit;
 rollback;
 alter table salary
 rename column basic_salary to sal;
 select * from salary;
 CREATE VIEW employee_salary_view AS
SELECT e.emp_id,
       e.first_name,
       e.last_name,
       d.dept_name,
       s.sal,
       s.bonus,
       s.deduction
FROM Employee e
JOIN Department d
ON e.dept_id = d.dept_id
JOIN Salary s
ON e.emp_id = s.emp_id;
select * from employee_salary_view;
select * from employee_salary_view;
select * from employee where first_name='rahul';
CREATE INDEX idx_first_name
ON Employee(first_name);
select * from employee where first_name='rahul';
show index from employee;
drop index idx_first_name
on employee;
 DELIMITER $$

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employee;
END $$

DELIMITER ;
CALL GetAllEmployees();
DELIMITER $$

CREATE PROCEDURE GetITEmployees()
BEGIN
    SELECT *
    FROM Employee
    WHERE dept_id = 102;
END $$

DELIMITER ;
call getitemployees();
DELIMITER $$

CREATE PROCEDURE EmployeesByDepartment(IN dept INT)
BEGIN
    SELECT *
    FROM Employee
    WHERE dept_id = dept;
END $$

DELIMITER ;
call employeesbydepartment(103);
DELIMITER $$

CREATE FUNCTION NetSalary(
sal DECIMAL(10,2),
bonus DECIMAL(10,2),
deduction DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN sal + bonus - deduction;
END $$

DELIMITER ;
SELECT emp_id,
       NetSalary(sal, bonus, deduction) AS net_salary
FROM Salary;
desc salary;
show create function netsalary;
drop function netsalary;
DELIMITER $$

CREATE FUNCTION NetSalary(
sal DECIMAL(10,2),
bonus DECIMAL(10,2),
deduction DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN sal + bonus - deduction;
END $$

DELIMITER ;
SELECT emp_id,
       NetSalary(sal, bonus, deduction) AS net_salary
FROM Salary;
DELIMITER $$

CREATE TRIGGER check_salary
BEFORE INSERT ON Salary
FOR EACH ROW
BEGIN
    IF NEW.sal < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END $$

DELIMITER ;