create database library_demo;
show databases;
use library_demo;

CREATE TABLE readers
   (
       reader_id VARCHAR(6),
       fname VARCHAR(30),
       mname VARCHAR(30),
       ltname VARCHAR(30),
       city VARCHAR(15),
       mobileno VARCHAR(10),
       occupation VARCHAR(10),
       dob DATE,
       CONSTRAINT readers_pk PRIMARY KEY(reader_id)
);

INSERT INTO readers VALUES('C00001','Ramesh','Aeri','Sharma','Delhi','9253846429','Service','1976-12-06');
INSERT INTO readers VALUES('C00002','Suresh','Kumar','Minsha','Delhi','8380485967','Service','1978-11-06');
INSERT INTO readers VALUES('C00003','Veeresh',null,'Reddy','Delhi','8502759704','Student','1976-12-05');
INSERT INTO readers VALUES('C00004','Swati',null,'Gowda','Mubai','8502959602','house wife','1976-9-05');
INSERT INTO readers VALUES('C00005','Gopal','Sheeram','Gadwal','Hyderabad','9292792943','Student','1977-03-06');
INSERT INTO readers VALUES('C00006','Krishna',null,'Sakre','chennai','9582940672','Service','1946-12-25');
INSERT INTO readers VALUES('C00007','Karthik','chawan','Lokre','Delhi','9571796284','Student','1976-06-06');
INSERT INTO readers VALUES('C00008','Sampath',null,'Badiger','Hyderabad','8274866284','Service','1976-02-06');
INSERT INTO readers VALUES('C00009','Sudeep',null,'Valmiki','Pune','8562849562','Service','1954-12-06');
INSERT INTO readers VALUES('C00010','Shashank',null,'Dothre','Kolakata','5285936748','Student','1976-03-06');

drop table readers;
select * from readers;

CREATE TABLE Book
(
bid VARCHAR(6),
bname VARCHAR(40),
bdomain VARCHAR(30),
CONSTRAINT book_bid_pk PRIMARY KEY(bid)
);

INSERT INTO book VALUES('B00001','The Cat in the Hat','Story');
INSERT INTO book VALUES('B00002','Charlie and the chocolate Factory','Story');
INSERT INTO book VALUES('B00003','The very hungry Caterpillar','Story');

CREATE TABLE active_readers
   (
       account_id VARCHAR(6),
       reader_id VARCHAR(6),
       bid VARCHAR(6),
       atype VARCHAR(10),
       astatus VARCHAR(10),
       CONSTRAINT activereaders_acnumber_pk PRIMARY KEY(account_id),
       CONSTRAINT account_readerid_fk FOREIGN KEY(reader_id) references READERS(reader_id),
       CONSTRAINT account_bid_fk FOREIGN KEY(bid) REFERENCES book(bid)
	);
   
INSERT INTO active_readers VALUES('A00001','C00001','B00001','Premium','Active');
INSERT INTO active_readers VALUES('A00002','C00002','B00002','Regular','Active');
INSERT INTO active_readers VALUES('A00003','C00003','B00002','Premium','Active');
INSERT INTO active_readers VALUES('A00004','C00002','B00003','Premium','Active');
INSERT INTO active_readers VALUES('A00005','C00006','B00002','Regular','Active');
INSERT INTO active_readers VALUES('A00006','C00007','B00001','Premium','Suspended');
INSERT INTO active_readers VALUES('A00007','C00007','B00001','Premium','Active');
INSERT INTO active_readers VALUES('A00008','C00001','B00003','Regular','Terminated');
INSERT INTO active_readers VALUES('A00009','C00003','B00002','Premium','Terminated');
INSERT INTO active_readers VALUES('A00010','C00004','B00002','Regular','Active');

    
select * from active_readers;

CREATE TABLE bookissue_details
(
issuenumber  VARCHAR(6),
account_id VARCHAR(6),
bid VARCHAR(20),
bookname VARCHAR(50),
numbers_of_book_issued INT(7),
CONSTRAINT trandetails_tnumber_pk PRIMARY KEY(issuenumber),
CONSTRAINT trandetails_acnumber_fk FOREIGN KEY(account_id) REFERENCES active_readers(account_id)
);

INSERT INTO bookissue_details VALUES('T00001','A00001','B00001','The Cat in the Hat','3');
INSERT INTO bookissue_details VALUES('T00002','A00001','B00002','Charlie and the chocolate Factory','2');
INSERT INTO bookissue_details VALUES('T00003','A00002','B00001','The Cat in the Hat','4');
INSERT INTO bookissue_details VALUES('T00004','A00002','B00003','How to talk to Anyone','6');

select * from active_readers;

select * from active_readers where astatus='Terminated';

select * from active_readers where astatus='Active';

select count(account_id) from active_readers where atype="Premium";


