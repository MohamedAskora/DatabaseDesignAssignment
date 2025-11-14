create database Company

use Company
create table Department
(
    Name        nvarchar(50) not null,
    Number      int          not null
        primary key,
    EmployeeSSN varchar(20)  not null
)
go

create table DepartmentLocation
(
    DepartmentNumber int not null
        primary key
        references Department,
    Location         nvarchar(100)
)
go

create table Employee
(
    Name             nvarchar(50)   not null,
    SSN              varchar(20)    not null
        primary key,
    Address          nvarchar(100),
    Gender           char(6)        not null,
    Salary           decimal(10, 2) not null,
    Birthdate        date,
    DepartmentNumber int            not null
        references Department
)
go

alter table Department
    add constraint FK_DepartmentEmp
        foreign key (EmployeeSSN) references Employee
go

create table Dependents
(
    FirstName    nvarchar(50) not null,
    Gender       char(6)      not null,
    Birthdate    date,
    Relationship nvarchar(20),
    EmployeeSSN  varchar(20)  not null
        references Employee,
    primary key (FirstName, EmployeeSSN)
)
go

create table EmployeeSuperviser
(
    EmployeeSSN   varchar(20) not null
        primary key
        references Employee,
    SuperviserSSN varchar(20) not null
        references Employee
)
go

create table Project
(
    Name             nvarchar(50) not null,
    Number           int          not null
        primary key,
    Location         nvarchar(100),
    DepartmentNumber int          not null
        references Department
)
go

create table EmployeeProject
(
    EmployeeSSN   varchar(20) not null
        references Employee,
    ProjectNumber int         not null
        references Project,
    primary key (EmployeeSSN, ProjectNumber)
)
go


