1. Who was the first student to enrol in a course?

SELECT DISTINCT stu_name, enr_dt_enrollment
FROM enrollment
INNER JOIN student ON stu_id = enr_stud_id
WHERE enr_dt_enrollment = (
    SELECT min(enr_dt_enrollment)
    FROM enrollment
)

2. Which course has more classes?

SELECT cour_name, count(cla_name)
FROM studyplan
INNER JOIN course ON cour_id = plan_cour_id
INNER JOIN class ON cla_id = plan_cla_id
GROUP BY cour_name
HAVING count(cla_name) = (
    SELECT max(cla_count)
    FROM (
        SELECT count(cla_name) 'cla_count'
        FROM studyplan
        INNER JOIN course ON cour_id = plan_cour_id
        INNER JOIN class ON cla_id = plan_cla_id
        GROUP BY cour_name
    ) max_classes
)

3. Display the classes with more credits

SELECT cla_name, cla_credits
FROM class
WHERE cla_credits = (
    SELECT max(cla_credits)
    FROM class
)

4. Display the course with less credits

SELECT cour_name, sum(cla_credits)
FROM studyplan
INNER JOIN course ON cour_id = plan_cour_id
INNER JOIN class ON cla_id = plan_cla_id
GROUP BY cour_name
HAVING sum(cla_credits) = (
    SELECT min(sum_cla_credits)
    FROM (
        SELECT sum(cla_credits) sum_cla_credits
        FROM studyplan
        INNER JOIN course ON cour_id = plan_cour_id
        INNER JOIN class ON cla_id = plan_cla_id
        GROUP BY cour_name
    ) sum_credits
)

5. Display the students that have already been enrolled with classes belonging to “IADE-Tech”

SELECT DISTINCT stu_name, dep_initials
FROM enrollment
INNER JOIN student ON stu_id = enr_stud_id
INNER JOIN studyplan ON plan_id = enr_plan_id
INNER JOIN class ON cla_id = plan_cla_id
INNER JOIN department ON dep_id = cla_dep_id
WHERE dep_initials LIKE 'IADE-Tech'

6. Which was the last class each student completed (grading date should be filled)?

SELECT stu_name, cla_name, enr_dt_grading
FROM enrollment
INNER JOIN studyplan ON plan_id = enr_plan_id
INNER JOIN class ON cla_id = plan_cla_id
INNER JOIN student ON stu_id = enr_stud_id
WHERE enr_dt_grading = (
    SELECT max(enr_dt_grading)
    FROM enrollment
    WHERE enr_stud_id = stu_id AND enr_dt_grading IS NOT NULL
)

7. Which were the first classes each student enrolled first?

SELECT stu_name, cla_name, enr_dt_enrollment
FROM enrollment
INNER JOIN studyplan ON plan_id = enr_plan_id
INNER JOIN class ON cla_id = plan_cla_id
INNER JOIN student ON stu_id = enr_stud_id
WHERE enr_dt_enrollment = (
    SELECT min(enr_dt_enrollment)
    FROM enrollment
    WHERE enr_stud_id = stu_id
)

8. Calculate the percentage of students per course.

SELECT cour_name, concat(round(count(stu_name) / (SELECT count(*) FROM student) * 100, 2), '%') AS 'percentage'
FROM student
INNER JOIN course ON cour_id = stu_cour_id
GROUP BY cour_name;

9. Show the student(s) with the higher number of enrolments.

SELECT stu_name, count(*) 'max_enr'
FROM enrollment
INNER JOIN student ON stu_id = enr_stud_id
GROUP BY stu_name
HAVING count(*) = (
    SELECT max(count_enr)
    FROM (
        SELECT count(*) 'count_enr'
        FROM enrollment
        GROUP BY enr_stud_id
    ) count_all_enr
)

10. Display the course (name) with the higher number of students

SELECT cour_name, count(stu_name) 'max_stu'
FROM student
INNER JOIN course ON cour_id = stu_cour_id
GROUP BY cour_name
HAVING count(stu_name) = (
    SELECT max(count_stu)
    FROM (
        SELECT count(*) 'count_stu'
        FROM student
        GROUP BY stu_cour_id
    ) cour_count_stu
)

11. Show the class in which each student obtained the best grade

SELECT stu_name, cla_name, enr_grade
FROM enrollment
INNER JOIN student ON stu_id = enr_stud_id
INNER JOIN studyplan ON plan_id = enr_plan_id
INNER JOIN class ON cla_id = plan_cla_id
WHERE enr_grade = (
    SELECT max(enr_grade)
    FROM enrollment
    WHERE enr_stud_id = stu_id
)