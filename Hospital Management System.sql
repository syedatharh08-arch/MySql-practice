create database HMS;
use HMS;
create table departement(
depid int primary key,
depnmae varchar(90)
);
INSERT INTO departement VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopedics'),
(4, 'Emergency');
create table doctor(
docid int primary key,
docnmae varchar(90),
docspecialization varchar(90),
depid int not null,
foreign key (depid) references departement (depid)
);
INSERT INTO doctor VALUES
(101, 'Ali Khan', 'Heart Specialist', 1),
(102, 'Ahmed Raza', 'Brain Specialist', 2),
(103, 'Sara Noor', 'Bone Specialist', 3),
(104, 'Usman Ali', 'Emergency Doctor', 4);
create table patient(
patid int primary key,
patname varchar (90),
patage int,
patgender varchar(90),
patphone int not null
);
INSERT INTO patient VALUES
(1, 'Mohsin', 22, 'Male', '03001234567'),
(2, 'Ahmed', 25, 'Male', '03011234567'),
(3, 'Sara', 21, 'Female', '03021234567'),
(4, 'Ayesha', 30, 'Female', '03031234567'),
(5, 'Bilal', 28, 'Male', '03041234567');
create table bill(
bilid int primary key,
patid int not null,
foreign key (patid) references patient (patid),
bilamount float,
bilpayment_status varchar(90)
);
INSERT INTO bill VALUES
(201, 1, 5000, 'Paid'),
(202, 2, 8000, 'Unpaid'),
(203, 3, 6000, 'Paid'),
(204, 5, 3000, 'Paid');
create table appoinment(
appid int primary key,
patid int not null,
docid int not null,
foreign key (patid) references patient (patid),
foreign key (docid) references doctor (docid)
);
INSERT INTO appoinment VALUES
(301, 1, 101),
(302, 2, 102),
(303, 3, 103),
(304, 4, 104);
create table preception(
preid int primary key,
appid int not null,
docid int not null,
foreign key (appid) references appoinment (appid),
foreign key (docid) references doctor (docid),
premedicine varchar (90)
);
INSERT INTO preception VALUES
(401, 301, 101, 'Medicine A'),
(402, 302, 102, 'Medicine B'),
(403, 303, 103, 'Medicine C');
create table room(
rooid int primary key,
rootype varchar(90),
roocharges float
);
INSERT INTO room VALUES
(501, 'General', 2000),
(502, 'Private', 5000),
(503, 'ICU', 10000);
create table addmission(
addid int primary key,
patid int not null,
rooid int not null,
foreign key (patid) references patient (patid),
foreign key (rooid) references room (rooid),
adddate date,
adddischarge date
);
INSERT INTO addmission VALUES
(601, 1, 501, '2026-12-01', '2026-12-05'),
(602, 2, 502, '2026-12-03', '2026-12-08'),
(603, 4, 503, '2026-12-10', '2026-12-15');
select * from departement;
select * from doctor;
select * from patient;
select * from bill;
select * from appoinment;
select * from preception;
select * from addmission;
select patient.patname,bill.bilamount
from patient 
inner join bill
on patient.patid=bill.patid;