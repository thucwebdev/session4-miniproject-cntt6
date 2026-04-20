CREATE DATABASE onlineclass;
USE onlineclass;

-- Thứ tự tạo bảng Student -> Instructor  -> Course -> Enrollment -> Result

CREATE TABLE  Student(
	student_id INT auto_increment PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
	instructor_id INT auto_increment PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course(
	course_id INT auto_increment PRIMARY KEY ,
    name_course VARCHAR(100) NOT NULL,
    des TEXT ,
    total_session INT ,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment(
	enrollment_id INT auto_increment PRIMARY KEY ,
    course_id INT,
    student_id INT,
    enroll_date DATE,
    UNIQUE(student_id,course_id),
    FOREIGN KEY (course_id) REFERENCES  Course(course_id),
	FOREIGN KEY (student_id) REFERENCES  Student(student_id)
);

CREATE TABLE Result(
	result_id INT auto_increment PRIMARY KEY,
    middle_score DECIMAL(4,2) CHECK (middle_score >= 0 AND middle_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    course_id INT,
	student_id INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES  Course(course_id),
    UNIQUE(student_id,course_id)
);
--  thêm dữ liệu vào bảng Student
INSERT INTO Student(full_name,birth_date,email) VALUES 
('Ngọ VĂn QUý', '1998-07-22','quynv@gmail.com');

-- Sửa email của sinh viên có id là 1 
UPDATE Student
SET email = 'test@gmail.com'
WHERE student_id = 1 ;

-- lấy tất cả thông tin của bảng Student 
SELECT * FROM Student;

-- xóa dữ liệu sinh viên có id là 1 ra khỏi bảng Student 
DELETE FROM Student 
WHERE student_id = 1;


