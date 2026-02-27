create database stu;
use stu;
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO student VALUES
(1, 'kumar', 'banglore', 'karnataka', 'india'),
(2, 'mahesh', 'mysore', 'karnataka', 'india'),
(3, 'vishnu', 'banglore', 'karnataka', 'india'),
(4, 'paul', 'hyderabad', 'andhrapradesh', 'india'),
(5, 'baskar', 'chennai', 'tamilnadu', 'india');

use stu;
select * from student;