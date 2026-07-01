create database Task_9
use Task_9

create table Employees
(
	id int identity primary key,
	first_name varchar(20),
	last_name varchar(20),
	salary decimal
)

                                              ----- PART 1 -----

-- select * from Employees SP
go

create procedure GetAllEmployees
as
begin
	select * from Employees
end

exec GetAllEmployees

-- select MinSalary from Employees SP
go

create procedure GetHighSalaryEmployees (@MinSalary decimal)
as
begin
	select * from Employees where salary > @MinSalary
end

exec GetHighSalaryEmployees 11000

-- AddEmployee SP
go

create procedure AddEmployee (@FirstName varchar(20), @LastName varchar(20), @Salary decimal)
as
begin
	insert into Employees (first_name , last_name , salary)
	values (@FirstName, @LastName, @Salary)
end

exec AddEmployee 'Omar' , 'Rayhan' , 3500



                                              ----- PART 2 -----

create table EmployeeLog
(
	id int identity primary key,
	employee_id int foreign key references Employees(id),
	action varchar(20),
	actiondate datetime2
)

go

create trigger trg_employee_insert
on Employees
after insert
as
begin
	insert into EmployeeLog (employee_id , action , actiondate)
	select id , 'Employed' , getdate()
	from inserted 
end

exec AddEmployee 'Ahmed' , 'Khaled' , 5700



