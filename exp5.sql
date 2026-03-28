create database bank3333
use bank3333
create table BRANCH(
bname varchar(15) primary key,
bcity varchar(15),
assets real)
insert into BRANCH values('synd_bank','Mangalore','200000')
insert into BRANCH values('corp_bank','Udupi','300000')
insert into BRANCH values('sbi_bank','Manipal','400000')
insert into BRANCH values('hdfc_bank','Puttur','100000')
create table ACCOUNT(
accno int,
bname varchar(15),
balance real,
primary key(accno),
foreign key(bname) references BRANCH (bname) on delete cascade on update cascade)

insert into ACCOUNT values(123,'synd_bank',23000)
insert into ACCOUNT values(345,'synd_bank',24000)
insert into ACCOUNT values(678,'corp_bank',50000)
insert into ACCOUNT values(910,'hdfc_bank',60000)
INSERT INTO ACCOUNT VALUES(111, 'corp_bank', 5000);
INSERT INTO ACCOUNT VALUES(222, 'sbi_bank', 7000);

create table CUSTOMER(
cname varchar(20) primary key,
cstreet varchar(25),
ccity varchar(20))
insert into CUSTOMER values('Ravi','bolwar','Puttur')
insert into CUSTOMER values('Savi','jyothi','Mangalore')
insert into CUSTOMER values('Navi','shirva','Udupi')
insert into CUSTOMER values('Bavi','parkala','Manipal')

create table DEPOSITOR(
cname varchar(20),
accno int,
primary key(cname,accno),
foreign key(cname) references CUSTOMER(cname) on delete cascade on update cascade,
foreign key(accno) references ACCOUNT(accno) on delete cascade on update cascade,
unique(accno))
insert into DEPOSITOR values('Ravi',123)
insert into DEPOSITOR values('Savi',345)
insert into DEPOSITOR values('Navi',678)
insert into DEPOSITOR values('Bavi',910)
INSERT INTO DEPOSITOR VALUES('Ravi', 111);
INSERT INTO DEPOSITOR VALUES('Ravi', 222);
select * from DEPOSITOR
INSERT INTO BRANCH VALUES('canara_bank', 'Mangalore', 500000);
INSERT INTO ACCOUNT VALUES(333, 'canara_bank', 15000);
INSERT INTO DEPOSITOR VALUES('Savi', 333);
INSERT INTO ACCOUNT VALUES(555, 'hdfc_bank', 10000);
INSERT INTO DEPOSITOR VALUES('Ravi', 555);

create table LOAN(
loanno int,
bname varchar(15),
amount real,
primary key(loanno),
foreign key(bname) references BRANCH(bname) on delete cascade on update cascade)
insert into LOAN values(12,'synd_bank',25000)
insert into LOAN values(13,'corp_bank',50000)
insert into LOAN values(14,'hdfc_bank',30000)
insert into LOAN values(15,'sbi_bank',40000)

create table BORROWER(
cname varchar(20),
loanno int,
primary key(cname) ,
foreign key(cname) references CUSTOMER(cname) on delete cascade on update cascade,
foreign key(loanno) references LOAN(loanno) on delete cascade on update cascade,unique(loanno)
)
insert into BORROWER values('Ravi',12)
insert into BORROWER values('Savi',13)
insert into BORROWER values('Navi',14)
insert into BORROWER values('Bavi',15)

SELECT C.cname
FROM CUSTOMER C
WHERE NOT EXISTS (
    SELECT B.bname
    FROM BRANCH B
    WHERE B.bcity = 'Udupi'
    AND NOT EXISTS (
        SELECT 1
        FROM ACCOUNT A
        JOIN DEPOSITOR D ON A.accno = D.accno
        WHERE A.bname = B.bname
        AND D.cname = C.cname
    )
);

-- Query 2
SELECT C.cname
FROM CUSTOMER C
WHERE NOT EXISTS (
    SELECT DISTINCT B.bcity
    FROM BRANCH B
    WHERE NOT EXISTS (
        SELECT 1
        FROM ACCOUNT A
        JOIN DEPOSITOR D ON A.accno = D.accno
        WHERE D.cname = C.cname
          AND A.bname IN (
              SELECT bname FROM BRANCH WHERE bcity = B.bcity
          )
    )
);

-- Query 3
SELECT C.cname
FROM CUSTOMER C
WHERE EXISTS (
    SELECT 1
    FROM ACCOUNT A
    JOIN DEPOSITOR D ON A.accno = D.accno
    JOIN BRANCH B ON A.bname = B.bname
    WHERE B.bcity = 'Mangalore'
      AND D.cname = C.cname
    GROUP BY D.cname
    HAVING COUNT(DISTINCT B.bname) >= 2
);
