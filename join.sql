select university_students.first_name, courses.course_name
from university_students
left join enrollments on university_students.student_id = enrollments.student_id
left join courses on enrollments.course_id = courses.course_id;


select university_students.first_name, courses.course_name
from university_students
INNER JOIN courses
ON university_students.student_id = enrollments.student_id;


