CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

insert into Course value
('C00001','Toán',10),
('C00002','Toán',20),
('C00003','Văn',0),
('C00004','Database Systems',10)
;
-- Câu 1: Tạo View ViewStudentBasic hiển thị: StudentID, FullName, và DeptName. Sau đó viết lệnh truy vấn toàn bộ dữ liệu từ View này. 

create view ViewStudentBasic as
select 
	s.StudentID,
    s.FullName,
    d.DeptName
from Student s
join Department d on d.DeptID=s.DeptID;

select * from ViewStudentBasic;

-- câu 2
create index idxFullName on Student(Fullname);

-- Câu 3

DELIMITER \\
create procedure GetStudentsIT()

begin
	select *
    from Student s
    join Department d on s.DeptID = d.DeptID
    where d.DeptName='Information Technology';

end \\
DELIMITER ;

call GetStudentsIT();




-- Câu 4
-- a)Tạo View ViewStudentCountByDept hiển thị: DeptName, TotalStudents (số lượng sinh viên của mỗi khoa).
 create view ViewStudentCountByDept as
 select 
	DeptName,
    count(s.StudentID) as TotalStudents
from Student s
join Department d on s.DeptID = d.DeptID
group by d.DeptName;

select * from ViewStudentCountByDept;

-- b) Từ View trên, viết truy vấn hiển thị khoa có nhiều sinh viên nhất.
select max(TotalStudents)
from ViewStudentCountByDept;
-- Câu 5

DELIMITER \\
CREATE PROCEDURE GetTopScoreStudent(
    IN p_CourseID VARCHAR(6) 
)
BEGIN
    SELECT s.Fullname, s.StudentID, s.Gender, s.BirthDate, c.CourseName, e.Score
    FROM Student s 
    JOIN Enrollment e ON s.StudentID = e.StudentID
    JOIN Course c ON c.CourseID = e.CourseID
    WHERE c.CourseID = p_CourseID 
    AND e.Score = (SELECT MAX(Score) FROM Enrollment WHERE CourseID = p_CourseID);
END \\
DELIMITER ;

-- b)
call GetTopScoreStudent('C00001');

-- PHẦN C 



