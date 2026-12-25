
create database normalization;
use normalization;
create table students(
sid int primary key,
sname varchar (90),
sfnmae varchar(90)
);
insert into students values
(1,"ali","junaid ali"),
(2,"muhammad","masum muhammad"),
(3,"qasim","ibrahim");
create table students_phone(
pid int primary key auto_increment,
sid int,
pnumber varchar(90),
foreign key (sid) references students(sid) 
);
insert into students_phone values
(1,1,"+92 35554678"),
(2,3,"+92 35554028"),
(3,2,"+92 355544848"),
(4,3,"+92 35500678"),
(5,1,"+92 355541228");
select * from students;
select * from students_phone;