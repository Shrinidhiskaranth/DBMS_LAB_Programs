create database enroll352
use enroll352

create table STUDENT(
regno varchar(10),
fname char(15),
major char(20),
bdate date ,
primary key(regno))

insert into STUDENT values(111,'Ravi','cse','2020-11-09')
insert into STUDENT values(112,'Sudha','ise','2001-11-09')
insert into STUDENT values(113,'Kumar','mech','2002-11-09')
insert into STUDENT values(114,'Raju','EEE','2019-11-09')
insert into STUDENT values(115,'Hemanth','ENC','1990-11-09')
delete  STUDENT
select * from STUDENT

create table COURSE(course int ,cname varchar(15),
dept char(20),primary key(course))

insert into COURSE values(1,'MATH','CSE')
insert into COURSE values(2,'Data','ISE')
insert into COURSE values(3,'Circuits','EEE')
insert into COURSE values(4,'Design','Mech')
insert into COURSE values(5,'IDT','Mech')

create table TEXTBOOK(
bookISBN int ,
title varchar(50),
publisher varchar(20),
author char(20),
primary key(bookISBN))


insert into TEXTBOOK values(201,'DATA Science','Ramesh','Raju')
insert into TEXTBOOK values(202,'Science','oggy','Jack')
insert into TEXTBOOK values(203,'Daily Life','Motu','Patlu')
insert into TEXTBOOK values(204,'Good Day','Tom','Jerry')
insert into TEXTBOOK values(205,'Dark fantasy','Shinchan','Himavari')

create table BOOK_ADAPTION(
course int,
sem int,
bookISBN int,
primary key(course,sem,bookISBN),
foreign key(course) references COURSE(course) on delete cascade on update cascade,
foreign key(bookISBN) references TEXTBOOK(bookISBN) on delete cascade on update cascade)

insert into BOOK_ADAPTION values(1,5,201)
insert into BOOK_ADAPTION values(1,6,202)
insert into BOOK_ADAPTION values(2,2,203)
insert into BOOK_ADAPTION values(3,7,204)
insert into BOOK_ADAPTION values(4,3,205)


create table enrolll(
regno varchar(10),
course int,
sem int,
marks int,
primary key(regno,course,sem),
foreign key(regno) references STUDENT(regno) on delete cascade on update cascade,
foreign key(course) references COURSE(course) on delete cascade on update cascade)


delete enroll
insert into enrolll values(111,2,5,90)
insert into enrolll values(112,1,7,99)
insert into enrolll values(113,3,1,89)
insert into enrolll values(111,5,2,80)
insert into enrolll values(115,4,3,78)

select * from STUDENT
select * from enrolll
select * from BOOK_ADAPTION
select * from TEXTBOOK
select * from COURSE

select c.course , t.bookISBN,t.title
from COURSE c, BOOK_ADAPTION B,TEXTBOOK t 
where c.course=B.course and B.bookISBN=t.bookISBN 
and  c.dept='CSE'
and c.course in (select course from BOOK_ADAPTION 
where course=c.course 
group by course having 
count(distinct bookISBN) >=2) 
order by t.title


select distinct c.dept
from COURSE c
where not exists(select bookISBN 
from BOOK_ADAPTION
where course in (select course from COURSE
where dept=c.dept) and
bookISBN not in (select t.bookISBN 
from TEXTBOOK t 
where t.publisher='Motu'))


select t.bookISBN , t.title
from TEXTBOOK t, COURSE c , BOOK_ADAPTION b
where b.course=c.course and t.bookISBN=b.bookISBN
and c.dept in (select c.dept
from COURSE c, enroll e
where c.course=e.course
group by c.dept
having count(distinct e.regno)
>= ALL(select count(distinct f.regno)
from enroll f,COURSE d
where f.course=d.course group by d.dept))
