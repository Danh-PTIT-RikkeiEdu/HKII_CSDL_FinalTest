-- YEU CAU 1: THIET KE CSDL
-- Bang sinh vien
create table students (
	student_id int primary key auto_increment,
    full_name varchar(100) not null,
    gender varchar(10) not null,
    age int check(age > 0) not null
);

-- Bang khoa hoc
create table courses (
	course_id int primary key auto_increment,
    course_name varchar(100) not null,
    tuition_fee decimal(12, 0) check(tuition_fee > 0) not null
);

-- Bang dang ky hoc, 1 sinh vien hoc nhieu khoa, 1 khoa co nhieu sinh vien
create table enrollments (
	enrollment_id int primary key auto_increment,
    student_id int,
    course_id int,
    enroll_date date not null,
    score decimal(4, 2) check(score >= 0 and score <= 10),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);


-- YEU CAU 2 + 3: THEM DU LIEU
-- Them du lieu bang sinh vien
insert into students (full_name, gender, age)
values
	('Nguyen Van An', 'Male', 20),
    ('Tran Thi Binh', 'Female', 21),
    ('Le Van Cuong', 'Male', 22),
    ('Pham Thi Dung', 'Female', 20),
    ('Hoang Van Em', 'Male', 23),
    ('Nguyen Thi Giang', 'Female', 21),
    ('Do Van Hung', 'Male', 22),
    ('Le Thi Hoa', 'Female', 20),
    ('Tran Van Khoa', 'Male', 24),
    ('Pham Thi Lan', 'Female', 21);

-- Them du lieu bang khoa hoc
insert into courses (course_name, tuition_fee)
values
	('Java', 5000000),
    ('Python', 4500000),
    ('MySQL', 3000000),
    ('ReactJS', 4000000),
    ('Testing', 3500000);

-- Them du lieu bang dang ky hoc
insert into enrollments (student_id, course_id, enroll_date, score)
values
	(1, 1, '2024-01-10', 8.5),
    (1, 3, '2024-01-15', 7.0),
    (2, 2, '2024-02-01', 9.0),
    (3, 1, '2024-01-12', 6.5),
    (3, 4, '2024-02-10', 7.5),
    (4, 2, '2024-01-20', 8.0),
    (5, 1, '2024-01-10', 5.5),
    (5, 5, '2024-03-01', 9.5),
    (6, 3, '2024-02-15', 7.0),
    (6, 4, '2024-02-20', 8.5),
    (7, 2, '2024-01-25', 6.0),
    (8, 1, '2024-01-10', 9.0),
    (9, 5, '2024-03-05', 7.5),
    (9, 3, '2024-02-18', 8.0),
    (10, 4, '2024-02-22', 6.5);


-- Cau 1: hien thi toan bo sinh vien
select * from students;

-- Cau 2: hien thi ten va tuoi, dung alias
select full_name as student_name, age as student_age
from students;

-- Cau 3: cap nhat tuoi sinh vien theo ma sinh vien
set SQL_SAFE_UPDATES = 0;
update students
set age = 23
where student_id = 1;
set SQL_SAFE_UPDATES = 1;

-- Cau 4: xoa 1 ban ghi dang ky hoc
set SQL_SAFE_UPDATES = 0;
delete from enrollments
where enrollment_id = 15;
set SQL_SAFE_UPDATES = 1;

-- Cau 5: dem so luong sinh vien
select count(*) as total_student
from students;

-- Cau 6: tinh diem cao nhat, thap nhat, trung binh
select 
	max(score) as max_score,
    min(score) as min_score,
    avg(score) as avg_score
from enrollments;

-- Cau 7: tinh tong hoc phi tat ca khoa hoc
select sum(tuition_fee) as total_tuition
from courses;

-- Cau 8: dem so sinh vien theo tung khoa hoc
select c.course_name, count(e.student_id) as total_student
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name;

-- Cau 9: tinh diem trung binh tung khoa hoc
select c.course_name, avg(e.score) as avg_score
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name;

-- Cau 10: tim khoa hoc co tren 2 sinh vien
select c.course_name, count(e.student_id) as total_student
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name
having count(e.student_id) > 2;

-- Cau 11: tim sinh vien co diem cao nhat
select s.full_name, e.score
from students s
inner join enrollments e on e.student_id = s.student_id
where e.score = (
	select max(score) from enrollments);

-- Cau 12: tim sinh vien co diem thap nhat
select s.full_name, e.score
from students s
inner join enrollments e on e.student_id = s.student_id
where e.score = (
	select min(score) from enrollments);

-- Cau 13: tim sinh vien co diem cao hon diem trung binh
select s.full_name, e.score
from students s
inner join enrollments e on e.student_id = s.student_id
where e.score > (
	select avg(score) from enrollments);

-- Cau 14: tim khoa hoc co hoc phi cao nhat
select * from courses
where tuition_fee = (
	select max(tuition_fee) from courses);

-- Cau 15: hien thi ten sinh vien, ten khoa hoc, diem
select s.full_name, c.course_name, e.score
from enrollments e
inner join students s on s.student_id = e.student_id
inner join courses c on c.course_id = e.course_id;

-- Cau 16: hien thi ten sinh vien, ten khoa hoc, ngay dang ky
select s.full_name, c.course_name, e.enroll_date
from enrollments e
inner join students s on s.student_id = e.student_id
inner join courses c on c.course_id = e.course_id;

-- Cau 17: dem so luong sinh vien theo tung khoa hoc
select c.course_name, count(e.student_id) as total_student
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name;

-- Cau 18: tinh diem trung binh tung khoa hoc
select c.course_name, avg(e.score) as avg_score
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name;

-- Cau 19: tim khoa hoc co nhieu sinh vien nhat
select c.course_name, count(e.student_id) as total_student
from courses c
inner join enrollments e on e.course_id = c.course_id
group by c.course_name
order by total_student desc
limit 1;

-- Cau 20: tim sinh vien hoc nhieu khoa hoc nhat
select s.full_name, count(e.course_id) as total_course
from students s
inner join enrollments e on e.student_id = s.student_id
group by s.full_name
order by total_course desc
limit 1;

-- Cau 21: danh sach sinh vien co diem cao hon diem trung binh cua khoa hoc dang hoc
select s.full_name, c.course_name, e.score
from enrollments e
inner join students s on s.student_id = e.student_id
inner join courses c on c.course_id = e.course_id
where e.score > (
	select avg(score) from enrollments e2
    where e2.course_id = e.course_id);
