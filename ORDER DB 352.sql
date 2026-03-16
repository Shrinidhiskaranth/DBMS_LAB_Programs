
create database Ooorder
use Ooorder

create table CCUSTOMER(
custid int,
cname char(15) not null,
city varchar(30),
primary key(custid)
)

insert into CCUSTOMER values(111,'Riya','Mangalore')
insert into CCUSTOMER values(112,'Siya','Bangalore')
insert into CCUSTOMER values(113,'Priya','Udupi')
insert into CCUSTOMER values(114,'Tiya','karkala')
insert into CCUSTOMER values(115,'Diya','Kaup')

select * from CCUSTOMER

create table C_Order(
orderid int,
odate date,
custid int,
ordmt int,
primary key(orderid),
foreign key (custid) references CCUSTOMER (custid) on delete cascade on update cascade
)

insert into C_Order values(201,'2020-08-01',111,2000)
insert into C_ORDER values(202,'2021-08-04',112,200)
insert into C_ORDER values(203,'2022-08-06',113,1000)
insert into C_ORDER values(204,'2023-08-08',114,4000)
insert into C_ORDER values(205,'2024-08-01',115,2000)
select * from C_ORDER

create table item(
itemid int,
price int,
primary key(itemid)
)
insert into item values(511,300)
insert into item values(512,400)
insert into item values(513,500)
insert into item values(514,200)
insert into item values(515,100)
select * from item


create table order_item(
orderid int,
itemid int,
qty int,
primary key (orderid,itemid),
foreign key (orderid) references C_order (orderid) on delete cascade on update cascade,foreign key (itemid) references ITEM (itemid) on delete cascade on update cascade
)

insert into order_item values(201,511,1)
insert into order_item values(202,512,2)
insert into order_item values(203,513,3)
insert into order_item values(204,514,4)
insert into order_item values(205,515,5)
select * from order_item

create table wareHouse(
warehouseid int,
city varchar(20) not null,
primary key(warehouseid)
)

insert into wareHouse values(1,'karkala')
insert into wareHouse values(2,'udupi')
insert into wareHouse values(3,'Mangalore')
insert into wareHouse values(4,'BAngalore')
insert into wareHouse values(5,'Hebri')

select * from wareHouse



CREATE TABLE SHIPMENT(
orderid int,
warehouseid int,
shipdt date,
primary key (orderid,warehouseid),
foreign key(orderid) references C_ORDER (orderid)
on delete cascade on update cascade,foreign key (warehouseid) references WAREHOUSE(warehouseid) on delete cascade on update cascade
)

		 insert into SHIPMENT values(201,1,'2026-08-01')
		 insert into SHIPMENT values(202,2,'2026-08-01')
         insert into SHIPMENT values(203,3,'2026-08-01')
insert into SHIPMENT values(204,4,'2026-08-01')
insert into SHIPMENT values(205,5,'2026-08-01')

		 select * from SHIPMENT

select C.cname,count(O.orderid),avg(O.ordmt)
from CCUSTOMER C, C_Order O
where C.custid=O.custid
group by c.cname
		

select S.orderid
from SHIPMENT S , wareHouse W
where S.warehouseid=W.warehouseid and W.city='udupi'
group by s.orderid having count(W.warehouseid)<=2


select C.custid , C.cname,I.itemid
from C_Order O ,CCUSTOMER C ,order_item I
where C.custid=O.custid and O.orderid=I.orderid
group by C.custid,C.cname,I.itemid




SELECT 
    i.itemid,
    COUNT(DISTINCT s.warehouseid) AS num_Warehouses,
    SUM(oi.qty) AS total_qty
FROM item i
JOIN order_item oi 
    ON i.itemid = oi.itemid
JOIN SHIPMENT s 
    ON oi.orderid = s.orderid 
GROUP BY i.itemid
HAVING COUNT(DISTINCT oi.orderid) > 2
   AND COUNT(DISTINCT s.warehouseid) >= 2;


  INSERT INTO C_Order VALUES (206, '2024-09-01', 111, 1500);
  INSERT INTO order_item VALUES (206, 511, 2);
  INSERT INTO SHIPMENT VALUES (206, 2, '2026-09-01'); 
  INSERT INTO C_Order VALUES (207, '2024-10-01', 112, 1800); 
  INSERT INTO order_item VALUES (207, 511, 1); 
  INSERT INTO SHIPMENT VALUES (207, 3, '2026-10-01');

  select c.custid,c.cname
  from CCUSTOMER c
  join C_Order o on c.custid=o.custid
  join order_item oi on o.orderid=oi.orderid
  group by c.custid,c.cname having count(distinct oi.itemid)=(select count(*) from Item)


  

  INSERT INTO C_Order VALUES (210, '2024-09-01', 111, 1500); 
  INSERT INTO order_item VALUES (210, 512, 1);
  INSERT INTO C_Order VALUES (211, '2024-09-02', 111, 1800);
  INSERT INTO order_item VALUES (211, 513, 1);
  INSERT INTO C_Order VALUES (212, '2024-09-03', 111, 2000);
  INSERT INTO order_item VALUES (212, 514, 1);
  INSERT INTO C_Order VALUES (213, '2024-09-04', 111, 2200);
  INSERT INTO order_item VALUES (213, 515, 1);


  select c.custid,c.cname ,count(o.orderid) as num_orders 
  from CCUSTOMER c
  join C_Order o on c.custid=o.custid
  group by c.custid,c.cname