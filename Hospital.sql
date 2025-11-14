create database Hospital
on primary
(
    name = 'Hospital',
    filename = '/home/askora/upskalling_course/Tasks/Databases/Hospital.mdf'
)
log on
(
    name = 'Hospital_log',
    filename = '/home/askora/upskalling_course/Tasks/Databases/Hospital.ldf'
);

use Hospital

create table Consultant
(
    [Name] nvarchar(50) not null,
    ID int not null primary key identity (1,1)
)

create table Patient
(
    [Name] nvarchar(50) not null,
    ID int not null primary key identity (1,1),
    Birthdate date,
    ConsultantID int not null foreign key references Consultant(ID),
    WardID int not null,
)

create table Ward
(
    [Name] nvarchar(50) not null,
    ID int not null primary key identity (1,1),
    NurseID int not null,
)

alter table Patient
add constraint FK_WardPat
foreign key (WardID) references Ward(ID)

create table Nurse
(
    [Name] nvarchar(50) not null,
    ID int not null primary key identity (1,1),
    Address nvarchar(100),
    WardID int not null foreign key references Ward(ID)
)

alter table Ward
add constraint FK_NurseWard
foreign key (NurseID) references Nurse(ID)

create table Drug
(
    CodeNumber int not null primary key,
    Dosage varchar(100)
)

create table PatientConsultant
(
    PatientID int not null foreign key references Patient(ID),
    ConsultantID int not null foreign key references Consultant(ID),
    primary key (PatientID,ConsultantID)
)

create table PatientNurseDrug
(
    PatientID int not null foreign key references Patient(ID),
    NurseID int not null foreign key references Nurse(ID),
    DrugCodeNumber int not null foreign key references Drug(CodeNumber),
    primary key (PatientID,NurseID,DrugCodeNumber)
)

create table DrugBrandName
(
    DrugCodeNumber int not null foreign key references Drug(CodeNumber),
    BrandName nvarchar(50) not null,
    primary key (DrugCodeNumber,BrandName)
)