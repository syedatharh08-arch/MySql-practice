create database if not exists CollegeDb;
use CollegeDb;
-- 1.Student Table
create table Students(
stdid int primary key,
stdname varchar(100) not null,
stdcollegename varchar(100) not null,
stdaddress varchar(100) not null,
stdemail varchar(100) UNIQUE not null);
insert into Students values
(101,"ali","ali college","skardu","abc@gmail.com"),
(102,"alina","ali college","skardu","javid@gmail.com"),
(103,"hassan","ali college","skardu","hassan@gmail.com"),
(104,"jamshad","ali college","skardu","jamsahd@gmail.com");
-- teacher table

create table teachers(
tdid int primary key,
tname varchar(100) not null,
tcollegename varchar(100) not null,
taddress varchar(100) not null,
temail varchar(100) UNIQUE not null);
insert into teachers values
(201,"hashim","ali college","skardu","hasmi@gmail.com"),
(202,"ilyas","ali college","skardu","illi@gmail.com"),
(204,"jamshed","ali college","skardu","jamu@gmail.com");

#course id
create table courses(
cid int primary key,
cname varchar(50),
tdid int not null,
foreign key (tdid)
 references teachers(tdid));
 insert into courses values
(1,"database",201),
(2,"dAl coding",201),
(3,"programing fundamental",202),
(4,"Dsa",204);
 
 
 -- enrolment 
 create table Enrollment(
 Eid int,
 stdid int not null,
 cid int not null,
 foreign key(stdid)
 references Students(stdid),
 foreign key (cid)
 references courses (cid));
 insert into Enrollment values
 (201,101,1),
 (202,102,2),
 (203,103,3),
 (204,104,4);

create table StudentProfile(
pid int primary key,
dob date,
gender varchar(10),
stdid int,
 foreign key(stdid)
 references Students(stdid));
insert into StudentProfile values
(1,"2022-02-01","male",101),
(2,"2025-02-01","female",102),
(3,"2010-02-01","male",103);
select*from Students;
select*from teachers;
select*from courses;
select*from Enrollment;
select*from StudentProfile;



select*from Students
where stdid=101 or stdid=102;
-- one to one relations


select*from Enrollment
where stdid=101;

select*from StudentProfile
 order by dob desc;

-- one-to-one  relationship
select
Students.stdname,
StudentProfile.dob,
StudentProfile.gender,
StudentProfile.pid
from Students
inner join StudentProfile
on Students.stdid=StudentProfile.stdid;






















