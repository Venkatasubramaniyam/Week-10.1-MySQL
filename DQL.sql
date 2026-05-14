select university_students.first_name, university_students.last_name,courses.course_name,courses.course_id,university_students.student_id
from university_students
inner join enrollments on university_students.student_id=enrollments.student_id
inner join courses on enrollments.course_id=courses.course_id;

select * from courses;

select * from university_students;

select * from enrollments;


create table enrollments (
enrollment_id int auto_increment primary key,
student_id int,
course_id int
);

alter table courses
rename column course_id TO course_new_id;




insert into enrollments (enrollment_id, student_id, course_id)
values('1','1','101'),
('2','2','102'),
('3','3','103');

drop table courses;

insert into courses (course_id, course_name, credits)
values('101','AI','2'),
('102','ML','3'),
('103','DL','4');

