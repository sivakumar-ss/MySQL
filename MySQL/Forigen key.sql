create database lab2;
use lab2;

CREATE TABLE country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50)
);

INSERT INTO country VALUES
(1, 'india'),
(2, 'united states');

CREATE TABLE state (
    sid INT PRIMARY KEY,
    statename VARCHAR(50),
    country_id INT,
    FOREIGN KEY (country_id) REFERENCES country(country_id)
);

INSERT INTO state VALUES
(1, 'karnataka', 1),
(2, 'tamilnadu', 1),
(3, 'andhrapradesh', 1),
(4, 'california', 2),
(5, 'kerala', 1);

CREATE TABLE city (
    cid INT PRIMARY KEY,
    c_name VARCHAR(50),
    state_id INT,
    FOREIGN KEY (state_id) REFERENCES state(sid)
);

INSERT INTO city VALUES
(1, 'banglore', 1),
(2, 'chennai', 2),
(3, 'mysore', 1),
(4, 'hyderabad', 3),
(5, 'san francisco', 4);

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES city(cid)
);

INSERT INTO student VALUES
(1, 'kumar', 1),
(2, 'mahesh', 3),
(3, 'vishnu', 1),
(4, 'paul', 4),
(5, 'baskar', 2);


select s.id, s.name, c.c_name, st.statename, co.country_name 
from student s JOIN city c on s.city_id = c.cid join state st on c.state_id = st.sid
 join country co on st.country_id = co.country_id;