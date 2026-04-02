EXERCICIOS LAB.1

01- View student’s email, name and gender (by this order)

select stu_email, stu_name, stu_gender
from student

02- Repeat the previous query change the stu_name header to “Full Name”

select stu_email, stu_name 'Full Name', stu_gender
from student

03- Get all student numbers and apply the formula: stu_id*1000+stu_cour_id

select stu_id*1000+stu_cour_id 'Number', stu_name 'Full Name'
from student

04- Build this sentence for all the students: “The student stu_name is enrolled in the course stu_cour_id”

select concat('The student ',stu_name, 'is enrolled in the course ',stu_cour_id) 'Sentence'
from student

05- Display student’s location and gender (without duplicates)

select distinct stu_place, stu_gender
from student


06- View all the students ordered by: date of birth (descending)

select *
from student
order by stu_bdate desc

07- View all the students ordered by: gender (ascending) and name (descending)

select *
from student
order by stu_gender asc, stu_name desc

08- View only the student name and email but ordered by date of birth

select stu_name, stu_email
from student
order by stu_bdate

09- Using the same formula as in question 3 show name and number, ordered by that formula

select stu_id*1000+stu_cour_id 'Number', stu_name
from student
order by Number desc

10- Show only female students (gender = ‘F’)

select  *
from student
where stu_gender = 'F'

11- Show all the students born between 1996 and 1998

(PODERIA USAR O BETWEEN, MAS SEGUI A ORDEM DE EXPLICACAO DOS SLIDES)

select *
from student
where stu_bdate >= '1996-01-01' and stu_bdate <= '1998-12-31'

12- Show all the students born before 1996 or that are enrolled in course 2

select *
from student
where stu_bdate < '1996-01-01' or stu_cour_id = 2

13- View male students from course 1 and female students from course 2

select *
from student
where stu_gender = 'M' and stu_cour_id = 1 or stu_gender = 'F' and stu_cour_id = 2

14- Show students born between 1996 and 1998 that are from courses 1, 2 or 4

select *
from student
where stu_bdate between '1996-01-01' and '1998-12-31' and stu_cour_id in (1,2,4)

15- Show students that were not born between 1996 and 1998

select *
from student
where NOT stu_bdate between '1996-01-01' and '1998-12-31'

16- Show students whose name starts by letter J

select *
from student
where stu_name like ('J%')

17- Show students whose last name contains 5 letters

select *
from student
where stu_name like '% % _____'

18- Show students with an email account from sapo

select *
from student
where stu_email like '%sapo%'

19- Show students with the address atribute not filled

select *
from student
where stu_place is null

