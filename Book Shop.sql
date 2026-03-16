create database bkk_shop
use bkk_shop

create table Author (
authorid int primary key,
aname varchar(20),
city varchar(20),
country varchar(20))

insert into Author values(101,'Anaya','karkala','India')
insert into Author values(102,'Ann','Parkala','Africa')
insert into Author values(103,'Manaya','Ring','Europe')
insert into Author values(104,'sanaya','RainRoad','America')
insert into Author values(105,'naya','Epex','Asia')


create table publisher(
pubid int primary key,
pname varchar(20),
city varchar(20),
country varchar(20))

insert into publisher values(201,'Oggy','epic','china')
insert into publisher values(202,'jack','Dense','England')
insert into publisher values(203,'Kira','karla','India')
insert into publisher values(204,'Jira','perara','America')
insert into publisher values(205,'gagan','gurugam','europe')


create table category(
catid int primary key,
descript varchar(20))

insert into category values(1,'Science')
insert into category values(2,'Fiction')
insert into category values(3,'politics')
insert into category values(4,'Geography')
insert into category values(5,'Tales')

create table catalogue(
bookid int primary key,
title varchar(20),
pubid int,
authorid int,
catid int,
yr int,
price int,
foreign key(pubid) references publisher(pubid) on delete cascade on update cascade,
foreign key (authorid) references author(authorid) on delete cascade on update cascade,
foreign key(catid) references category(catid) on delete cascade on update cascade)

insert into catalogue values(301,'Dark Fantasy',202,101,2,23,1000)
insert into catalogue values(302,'Daily bearing ',204,103,1,13,500)
insert into catalogue values(303,'Death note',203,104,1,21,230)
insert into catalogue values(304,'Fantasy earsed',201,105,5,56,1000)
insert into catalogue values(305,'Missing',205,102,4,23,700)

create table order_det(
ordno int ,
bookid int ,
qty int,
primary key(ordno,bookid),
foreign key(bookid) references catalogue(bookid) on delete cascade on update cascade)

insert into order_det values(401,302,3)
insert into order_det values(402,305,1)
insert into order_det values(403,303,5)
insert into order_det values(404,301,6)
insert into order_det values(405,304,10)


select A.authorid,A.aname,A.city,C.bookid,sum(qty) as QTY_SUM
into tb_auth from Author A, catalogue C , order_det O
where A.authorid=C.authorid and C.bookid=O.bookid group by 
A.authorid,A.aname,A.city,C.bookid

select * from tb_auth where QTY_SUM in (select max(QTY_SUM) from tb_auth)


update catalogue set price=price*1.1 where 
pubid in (select pubid from publisher where pname='Jira')
select count(*) as no_of_orders from order_det where bookid in (
select bookid from order_det group by bookid having sum(qty)>=all(select sum(qty) from order_det group by bookid))
group by bookid

SELECT bookid, SUM(qty) AS Total_Sales
FROM order_det
GROUP BY bookid
HAVING SUM(qty) = (
    SELECT MIN(Total_Qty)
    FROM (
        SELECT SUM(qty) AS Total_Qty
        FROM order_det
        GROUP BY bookid
    ) AS Sales_Summary
);
