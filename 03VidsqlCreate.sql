Create Database PMP
go

use PMP 
go 

Create Schema PM  
go

Create table PM.Companies(
CRNNo int primary key not null,
CompanyName varchar(50) not null
)

Create table PM.Managers(
Id int primary key not null, 
Email varchar(100) not null 
)
go

Create table PM.Projects (
PrjNo int not null , 
Title varchar(50) not null ,
ManagerId int not null , 
StartDate datetime2(7) not null,
InitialCost decimal(18,2) not null,
Parked bit not null ,
CRNNo int not null,
Foreign key(CRNNo) references PM.Companies (CRNNo),
Foreign key (ManagerId) references PM.Managers (Id),
Primary key (PrjNO)
)
go
 

Create table PM.Technologies ( 
Id int primary key not null, 
Name varchar (100) not null
)
go

Create table PM.ProjectTechnologies(
PrjNo int not null ,
TechnologyId int not null,
Foreign key(PrjNo) references PM.Projects(PrjNo),
Foreign key(TechnologyId) references PM.Technologies(Id),
Primary key(PrjNo, TechnologyId)
)
go