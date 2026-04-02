EXERCICIOS lab.4

01. Show all the information about students
and the courses associated with them

select *
from student, course
where stu_cour_id = cour_id


02. Display only the student name and the
course name

select stu_name, cour_name
from student, course
where stu_cour_id = cour_id

03. Display the course name and the
department associated to it

select cla_name, dep_name
from department
inner join class on dep_id = cla_dep_id

04. Display the study plan for each course
(course name, class name, semester) 

select cour_name, cla_name, plan_semester
from studyplan
inner join course on plan_cour_id = cour_id
inner join class on plan_cla_id = cla_id

05. Display the Study Plan for “Creative
Technologies”, sorted by semester

select cla_name, plan_semester
from studyplan
inner join course on plan_cour_id = cour_id
inner join class on plan_cla_id = cla_id
where cour_name = 'Creative Technologies'
order by plan_semester

06. Show which courses have classes taught
by the “IADE-Tech” department

select distinct cour_name
from studyplan
inner join course on cour_id = plan_cour_id
inner join class on plan_cla_id = cla_id
inner join department on cla_dep_id = dep_id
where dep_initials = 'IADE-Tech'


07. Display the list of all classes taught in the
1st semester of the “Game Development”

select distinct cla_name
from studyplan
inner join class on cla_id = plan_cla_id
inner join course on plan_cour_id = cour_id
inner join department on cla_dep_id = dep_id
where cour_name = 'Games Development' and plan_semester = 1

08. Build groups of 2 students, and for both
students display their name and course id

select s2.stu_name, s1.stu_name, s2.stu_cour_id, s1.stu_cour_id
from student s1, student s2
order by s2.stu_id

09. Repeat the previous exercise, guaranteeing that
there are no groups with the same students

select s2.stu_name, s1.stu_name, s2.stu_cour_id, s1.stu_cour_id
from student s1, student s2
where s2.stu_id < s1.stu_id 
order by s2.stu_id

10. Build groups of two students, belonging
to the same course

select s2.stu_name, s1.stu_name, s2.stu_cour_id, s1.stu_cour_id
from student s1, student s2
where s2.stu_id < s1.stu_id and s1.stu_cour_id = s2.stu_cour_id
order by s2.stu_id, s1.stu_id desc