EXERCICIOS LAB.2

01- Use the select command to view the current date
 

? nao sabia se era para fazer todos do print

*NOW() 

select now() 


*Today

select date_format(now(),'%W, %d %M %Y') 'Today'


*current_time

select current_time


*Todos juntos

select now(), cuurent_tima(), date Format(now(), '%W, %d, %M, %Y') 'Today'



02- Display the current date using the format ‘DD-MM-YYYY’


*Ordem diferente do print

select curdate()


*Ordem do print print

select date_format(now(),'%d-%m-%Y') 'Today'


03- Show current time in the format 'HH24:MI:SS'

select current_time()


04- Show students with their birthdate in the format ’January,12 of 1998’

select stu_name, date_format(stu_bdate,'%M ,%d of %Y')
from student


05- Display students that were born in 1994 (regardless of the date format on the server)

select stu_name, stu_bdate
from student
where stu_bdate between '1994-01-01' and '1994-12-31'

*OR

select stu_name, stu_bdate
from student
where extract(year from stu_bdate) like '1994'


06- Display students born after 1-1-1997 (regardless of the date format on the server)

select stu_name, stu_bdate
from student
where stu_bdate >= '1997-01-01'

*OR

select stu_name, stu_bdate
from student
where extract(year from stu_bdate) >= '1997'


07- Display student’s name in capital letters

select upper(stu_name) 'Upper', stu_place, stu_email
from student


08- Display student’s name in lowercase

select lower(stu_name) 'Lower', stu_place, stu_email
from student


09-  Display students whose first name is João (regardless of uppercase or lowercase letters)

*Nao coloquei a especificacao de maiuscula ou minuscula

select stu_name, stu_gender, stu_bdate,stu_place
from student
where stu_name like '%Joao%'

*Para maiuscula e minuscula

select stu_name, stu_gender, stu_bdate, stu_place
from student
where lower(stu_name) like 'joão%'


10- Display the student’s email, and if student doesn’t have email, show ‘no email available’

select stu_name, ifnull(stu_email,'no email available') email
from student


11- Display student names and their courses knowing that : 1 - GAD, 2 - GD, 3 - CT, 4 - PH
 
select stu_name,
case
when stu_cour_id = 1 then 'GAD'
when stu_cour_id = 2 then 'GD'
when stu_cour_id = 3 then 'CT'
when stu_cour_id = 4 then 'PH'
end Curso
from student


12- Replace ‘ã’ or ‘Ã’ characters to ‘A’ in student’s name

select stu_name, 
	replace(upper(stu_name), 'Ã', 'A'), 'Nome',
	replace(stu_name, 'ã', 'A') 'Nome'
from student


13- Display the first 3 letters of the student’s name

select substr(stu_name, 1, 3) 'Nome', 
       stu_name
from student


14- Calculate student’s age. (you will need age and extract functions)

select stu_name, stu_bdate,
	timestampdiff(year, stu_bdate, now()) 'Age'
from student


15- Display the students that are more than 27 years old

select stu_name, stu_bdate,
	timestampdiff(year, stu_bdate, now()) 'Age'
from student
where timestampdiff(year, stu_bdate, now()) > '27'