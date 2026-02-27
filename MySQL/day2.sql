create database day2;
use day2;
CREATE TABLE patient (
    pid INT,
    fname VARCHAR(50),
    lname VARCHAR(50),
    age INT,
    bg VARCHAR(10)
);

INSERT INTO patient (pid, fname, lname, age, bg) VALUES
(1, 'madhava', 'reddy', 45, 'o+ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(4, 'hari', 'kiran', 60, 'b-ve'),
(3, 'madhava', 'kiran', 52, 'o+ve'),
(5, 'veena', 'kumari', 42, NULL),
(6, 'k_iran', 'kumar', 39, 'b-ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(7, 'mahes%h', 'nambootri', 36, 'b+ve'),
(8, 'rahul', 'kumar', 46, 'b-ve'),
(9, 'bharat', 'kumar', 56, 'b-ve'),
(3, 'madhava', 'kiran', 52, 'o+ve');


select * from patient;
select distinct * from patient;
select concat(fname,' ',lname) as "full name",age from patient;
select concat(fname,' ',lname) as "full name",age  from patient order by age desc;
select concat(fname,' ',lname) as "full name",age  from patient order by fname asc;
select concat(fname,' ',lname) as "full name",age from patient limit 3;
select concat(fname,' ',lname) as "full name",age from patient limit 3,5;
select concat(fname,' ',lname,"'s id is",pid,"and age is",age,"blood group",bg) as "emp details" from patient;
select avg(age) as "avarege " from patient;
select max(age) as "maximum " from patient;
select min(age) as "minimum age" from patient;
select pid,fname,age from patient where age in (36,45,46);
select pid,fname,age from patient where age between (36 and 46);
select age,bg from patient group by age,bg;
select age,bg,avg(age) from patient group by age,bg;
select age from patient group by age having avg(age)>45;
select bg, count(*) as‘count’ from patient group by bg;
select distinct p1.* from patient p1 where 1=(select count(p2.pid) from patient p2 where (p1.age>p2.age));



select age,count(*) as count from patient group by age;
select max(age) as "max age",bg from patient group by bg;
select fname,min(age) as age from patient group by bg,fname;
select bg,max(age) as "max age" from patient group by bg having max(age)>45;

write a query for displaying all patient details 
whose age is greater the age of third 
patient(pid=3)
select distinct * from patient having  age<(select distinct age from patient where pid=3 ) order by pid;


write a query for displaying all patient details 
whose bg is same as 6th patient’s bg.
select * from patient having bg=(select bg from patient where pid=6);

write a query for displaying all patient details 
whose age is not same as 1st patients age and 3rd 
patients age and 9th patient’s age
select * from patient having age<>(select age from patient where pid=1 and 3 and 9);

