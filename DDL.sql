CREATE DATABASE practice_db;

USE practice_db;

show databases;

create table students (
student_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50),
email varchar(100) unique,
enrollement_date timestamp default current_timestamp);

alter table university_students
add phone_number varchar(20);

select * from students;

alter table students
modify phone_number varchar(20);

alter table students
modify last_name varchar(50) not null;

alter table students
rename to university_students;

select * from university_students;

create table courses (
course_id int auto_increment primary key,
course_name varchar(100) not null unique,
credits int check (credits between 1 and 5) );

select * from courses;

create table enrollments (
enrollment_id int auto_increment primary key,
student_id int,
course_id int,
foreign key (student_id) references university_students(student_id),
foreign key (course_id) references courses(course_id)
);

alter table university_students
drop column phone_number


INSERT into university_students (first_name, last_name, email, enrollement_date)
values ('John', 'doe', 'john.doe@example.com', '2026-05-11');

UPDATE university_students
set email = 'john.doe2@example.com'
where student_id=1;

select * from university_students;

create table archived_students (
student_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50),
email varchar(100) unique,
enrollement_date timestamp default current_timestamp
);

insert into archived_students (student_id, first_name, last_name, email, enrollement_date)
select student_id, first_name, last_name, email, enrollement_date
from university_students
where enrollement_date = '2026-05-11';

select * from archived_students;

insert into courses (course_id, course_name)
values('1','AI'),
('2', 'ML'),
('3','DL');


insert into university_students (first_name, last_name, email)
values('jane','brown','ex.32@ex.com'),
('alice','john','alice.32@ex.com'),
('raj','mani','raj.mani@ros.com');

set sql_safe_updates = 0;

insert into enrollments (enrollment_id, student_id, course_id)
values('1','1','101'),
('2','2','102'),
('3','3','103');






