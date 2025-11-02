use master;
create database sample;
go

use sample;
go

create table employee
(
    emp_no    integer  not null,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null
);
go

create table department
(
    dept_no   char(4)  not null,
    dept_name char(25) not null,
    location  char(30) null
);
go

create table project
(
    project_no   char(4)  not null,
    project_name char(15) not null,
    budget       float    null
);
go
create table works_on
(
    emp_no     integer  not null,
    project_no char(4)  not null,
    job        char(15) null,
    enter_date date     null
);
go
insert into employee
values (25348, 'Matthew', 'Smith', 'd3');
insert into employee
values (10102, 'Ann', 'Jones', 'd3');
insert into employee
values (18316, 'John', 'Barrimore', 'd1');
insert into employee
values (29346, 'James', 'James', 'd2');
insert into employee
values (9031, 'Elke', 'Hansel', 'd2');
insert into employee
values (2581, 'Elsa', 'Bertoni', 'd2');
insert into employee
values (28559, 'Sybill', 'Moser', 'd1');

insert into department
values ('d1', 'Research', 'Dallas');
insert into department
values ('d2', 'Accounting', 'Seattle');
insert into department
values ('d3', 'Marketing', 'Dallas');

insert into project
values ('p1', 'Apollo', 120000.00);
insert into project
values ('p2', 'Gemini', 95000.00);
insert into project
values ('p3', 'Mercury', 186500.00);

insert into works_on
values (10102, 'p1', 'Analyst', '2016.10.1');
insert into works_on
values (10102, 'p3', 'Manager', '2018.1.1');
insert into works_on
values (25348, 'p2', 'Clerk', '2017.2.15');
insert into works_on
values (18316, 'p2', null, '2017.6.1');
insert into works_on
values (29346, 'p2', null, '2016.12.15');
insert into works_on
values (2581, 'p3', 'Analyst', '2017.10.15');
insert into works_on
values (9031, 'p1', 'Manager', '2017.4.15');
insert into works_on
values (28559, 'p1', null, '2017.8.1');
insert into works_on
values (28559, 'p2', 'Clerk', '2018.2.1')
insert into works_on
values (9031, 'p3', 'Clerk', '2016.11.15');
insert into works_on
values (29346, 'p1', 'Clerk', '2017.1.4');