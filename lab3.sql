01. How many students exist ?

select count(*) 'nstudents'
from student

02. How many students exist, using the email ?
(and why do we have this difference ?)

select count(stu_email)
from student
where stu_email is not null

03. How many different places exist ?

select count(distinct stu_place) 'distinct places'
from student

04. How many courses, with students, exist ?

select count(distinct stu_cour_id) 'Courses with Students'
from student

05. What is the higher student ID (stud_id) ?

select max(stu_id) 'Highet Student Id'
from student

06. What is the age of the youngest student ?
(regardless of the date format on the server)

select min(timestampdiff(year, stu_bdate, now())) 'Age of youngest'
from student

07. What is the average age of the students ?

select avg(timestampdiff(year, stu_bdate, now())) 'Average Age'
from student

08. How many students have no email ?

select count(*)
from student
where stu_email is null

09. How many male students are from Lisboa
(don’t forget we have also lisboa)

select count(*)
from student
where stu_place = 'Lisboa' and stu_gender = 'M'

10. How many students do we have,
by gender ?

select stu_gender, count(*)
from student
group by stu_gender


11. How many students do we have,
by location (place) ? (lisboa ...)

select distinct lower(stu_place), count(*)
from student
where stu_place is not null
group by stu_place

12. How many students do we have,
by course ?

select distinct (stu_cour_id), count(*)
from student
group by stu_cour_id

13. How many students do we have,
by year of birth ?

select extract(year from stu_bdate), count(*)
from student
group by extract(year from stu_bdate)

14. The highest number of students we have
in one single course ? (only the number )


select max(n)
from (select stu_cour_id, count(*) 'n'
	from student
    group by stu_cour_id) tt

15. How many male and female students
exist in each course ?

select stu_cour_id, stu_gender, count(*)
from student
group by stu_cour_id, stu_gender

16. How many students do we have by
gender, in each location (place) ?  terminar (so primeira letra maiscula)

select upper(stu_place), stu_gender, count(*)
from student
where stu_place is not null
group by stu_place, stu_gender

17. Which courses have more than two
students ?

select stu_cour_id, count(*) 'stu_n'
from student
group by stu_cour_id
having count(*) > 2

18. Which places have two students of the
same gender ?

select stu_place, stu_gender, count(*) 'nstu'
from student
group by stu_place, stu_gender
having count(*) >= 2

19. Which courses have more than one
female student ?

select stu_cour_id, count(*) 'nstu'
from student
where stu_gender = 'F'
group by stu_cour_id
having count(*) > 1

















*duas tabelas

select *
from student, course
where stu_cour_id = cour_id

*ou

select *
from student
inner join course on stu_cour_id = cour_id
