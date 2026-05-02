select 
    t.teacher_name,
    count(distinct c.course_id) as total_courses,
    c.course_id,
    c.course_name,
    count(e.student_id) * c.price as revenue,
    avg(e.exam_point) as avg_score,
    case 
        when avg(e.exam_point) < 5 then 'poor'
        when avg(e.exam_point) < 8 then 'average'
        else 'good'
    end as course_quality
from teachers t
left join courses c 
    on t.teacher_id = c.teacher_id
left join enrollments e 
    on c.course_id = e.course_id
group by t.teacher_name, c.course_id, c.course_name, c.price;


select 
    s.student_name,
    e.semester,
    count(e.course_id) as total_courses
from students s
join enrollments e 
    on s.student_id = e.student_id
group by s.student_name, e.semester
having count(e.course_id) >= 3;