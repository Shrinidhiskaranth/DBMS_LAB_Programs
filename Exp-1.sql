create database ins1
use ins1

create table pperson(
driverId varchar(10),
fName char(15) not null,
address varchar(30),
primary key(driverId))

insert into pperson values('101','Ravi Rao','Mangalore')
insert into pperson values('109','Priya Singh','Delhi')
insert into pperson values('110','Rahul Sharma','Udupi')
insert into pperson values('103','Riya Rai','Kerala')

select * from pperson;

create table ccar(
regno varchar(10),
model varchar(10) not null,
cyear int,
primary key(regno)
)

insert into ccar values('KA-12','Swift',1989)
insert into ccar values('DL-05','Toyota',1989)
insert into ccar values('KA-20','Maruti',1990)
insert into ccar values('KL-11','i-20',2000)

create table aaccident(
reportNo int,
accDate datetime,
location varchar(20),
primary key(reportNo)
)

insert into aaccident values(2,'14-11-2005','Street EH')
insert into aaccident values(5,'10-06-2005','Chruch Street')
insert into aaccident values(7,'4-01-2005','Krishna Nagar')
insert into aaccident values(1,'1-04-2005','Kerala')

select *from aaccident

create table oown(driverId varchar(10),
regNo varchar(10),
primary key(driverId,regNo),
foreign key(driverId) references pperson(driverId) on delete cascade on update cascade,
foreign key(regNo) references ccar(regNo) on delete cascade on update cascade,
unique(regNo)
)
insert into oown values('101','KA-12')
insert into oown values('109','DL-05')
insert into oown values('110','KA-20')
insert into oown values('103','KL-11')

create table participated(
driverId varchar(10),
regNo varchar(10),
reportNo int,
damt int,
primary key(driverId,regNo,reportNo),
foreign key(driverId) references  pperson(driverId) on delete cascade on update cascade,
foreign key(regNo) references  ccar(regNo) on delete cascade on update cascade,
foreign key(reportNo) references aaccident(reportNo) on delete cascade on update cascade,
foreign key(driverId,regNo) references oown(driverId,regNo),
unique(reportNo))

insert into participated values('101','KA-12',2,2000)


select * from participated