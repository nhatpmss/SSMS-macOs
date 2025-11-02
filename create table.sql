use master;

if not exists (select name
               from sys.databases
               where name = 'sample')
    begin
        create database sample;
    end

use master;
create database projects
    on (name =projects_dat,
    filename = 'C:\projects.mdf',
    size = 10,
    maxsize = 100,
    filegrowth = 5)
    log on
    (name =projects_log,
        filename = 'C:\projects.ldf',
        size = 40,
        maxsize = 100,
        filegrowth = 10);

use master;
create database adventurworks_snapshot
    on (name = 'AdventureWorks_Data' ,
    filename = 'C:\temp\snapshot_DB.mdf')
    as snapshot of adventureworks;


use sample;
create table employee
(
    emp_no    integer  not null,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null
);

use sample;
create table employee
(
    emp_no    integer  not null,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null
);
create table department
(
    dept_no   char(4)  not null,
    dept_name char(25) not null,
    location  char(30) null
);
create table projects
(
    project_no   char(4)  not null,
    project_name char(15) not null,
    budget       float    null
);
create table works_on
(
    emp_no     integer  not null,
    project_no char(4)  not null,
    job        char(15) null,
    enter_date date     null
);

use sample;
create table item_attributes
(
    item_id   int          not null,
    attribute nvarchar(30) not null,
    value     sql_variant  not null,
    primary key (item_id, attribute)
);

use sample;
create table projects
(
    project_no   char(4) default 'p1',
    project_name char(15) not null,
    budget       float    null
        constraint unique_no unique (project_no)
);

use sample;
create table employee
(
    emp_no    integer  not null,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null,
    constraint prim_empl primary key (emp_no)
);

use sample;
create table employee
(
    emp_no    integer  not null
        constraint prim_empl primary key,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null
);

use sample;
create table customer
(
    cust_no    integer not null,
    cust_group char(3) null,
    check (cust_group in ('c1', 'c2', 'c10'))
);

use sample;
create table works_on
(
    emp_no     integer  not null,
    project_no char(4)  not null,
    job        char(15) null,
    enter_date date     null,
    constraint prim_works primary key (emp_no, project_no),
    constraint foreign_works foreign key (emp_no)
        references employee (emp_no)
);

use sample;
create table department
(
    dept_no   char(4)  not null,
    dept_name char(25) not null,
    location  char(30) null,
    constraint prim_dept primary key (dept_no)
);

create table employee
(
    emp_no    integer  not null,
    emp_fname char(20) not null,
    emp_lname char(20) not null,
    dept_no   char(4)  null,
    constraint prim_emp primary key (emp_no),
    constraint foreign_emp foreign key (dept_no) references department (dept_no)
);
create table project
(
    project_no   char(4)  not null,
    project_name char(15) not null,
    budget       float    null,
    constraint prim_proj primary key (project_no)
);
create table works_on
(
    emp_no     integer  not null,
    project_no char(4)  not null,
    job        char(15) null,
    enter_date date     null,
    constraint prim_works primary key (emp_no, project_no),
    constraint foreign1_works foreign key (emp_no) references employee (emp_no),
    constraint foreign2_works foreign key (project_no) references project (project_no)
);

use sample;
create table works_on1
(
    emp_no     integer  not null,
    project_no char(4)  not null,
    job        char(15) null,
    enter_date date     null,
    constraint prim_works1 primary key (emp_no, project_no),
    constraint foreign1_works1 foreign key (emp_no)
        references employee (emp_no) on delete cascade,
    constraint foreign2_works1 foreign key (project_no)
        references project (project_no) on update cascade
);

use sample;
alter table employee
    add telephone_no char(12) null;

use sample;
alter table employee
    drop column telephone_no;

use sample;
alter table department
    alter column location char(25) not null;

use sample;
create table sales
(
    order_no   integer not null,
    order_date date    not null,
    ship_date  date    not null
);
go
alter table sales
    add constraint order_check check (order_date <= ship_date);

use sample;
alter table sales
    add constraint primaryk_sales primary key (order_no)

use sample;
alter table sales
    drop constraint order_check;

use sample;
alter table sales
    nocheck constraint all;

use sample;
exec sp_rename @objname = department, @newname = subdivision