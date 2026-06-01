/*CREATE DATABASE CourseManagementSystem
USE CourseManagementSystem
CREATE TABLE Users (user_id INT PRIMARY KEY,username VARCHAR(50),password VARCHAR(50),role VARCHAR(20))
INSERT INTO Users VALUES(1, 'admin1', 'admin123', 'Admin'),(2, 'student1', 'stud123', 'Student'),(3, 'student2', 'stud123', 'Student'),(4, 'teacher1', 'teach123', 'Teacher'),(5, 'teacher2', 'teach123', 'Teacher')
CREATE TABLE Students (student_id INT PRIMARY KEY,user_id INT,student_name VARCHAR(100),department VARCHAR(50),semester INT,FOREIGN KEY (user_id) REFERENCES Users(user_id))
INSERT INTO Students VALUES(101, 2, 'Ali Khan', 'Computer Science', 5),(102, 3, 'Sara Ahmed', 'Computer Science', 5),(103, 2, 'Ahmed Raza', 'Information Technology', 4),(104, 3,'Ayesha Noor', 'Software Engineering', 6),(105, 2, 'Usman Ali', 'Computer Science', 3);
CREATE TABLE Teachers (teacher_id INT PRIMARY KEY,user_id INT,teacher_name VARCHAR(100),qualification VARCHAR(50),department VARCHAR(50),FOREIGN KEY (user_id) REFERENCES Users(user_id))
INSERT INTO Teachers VALUES(201, 4, 'Sir Junaid Khan', 'MS CS', 'Computer Science'),(202, 5, 'Sir Imran Ali', 'MS IT', 'Information Technology'),(203, 4, 'Sir Kamran', 'PhD CS', 'Computer Science'),(204, 5, 'Sir Bilal', 'MS SE', 'Software Engineering'),(205, 4, 'Sir Asad', 'MS CS', 'Computer Science');
CREATE TABLE Courses (course_id INT PRIMARY KEY,course_name VARCHAR(100),credit_hours INT,department VARCHAR(50))
INSERT INTO Courses VALUES(301, 'Database Systems', 3, 'Computer Science'),(302, 'Operating Systems', 3, 'Computer Science'),(303, 'Software Engineering', 3, 'Software Engineering'),(304, 'Web Development', 3, 'Information Technology'),(305, 'Data Structures', 3, 'Computer Science')
CREATE TABLE Enrollments (enrollment_id INT PRIMARY KEY,student_id INT,course_id INT,enrollment_date DATE,FOREIGN KEY (student_id) REFERENCES Students(student_id),FOREIGN KEY (course_id) REFERENCES Courses(course_id))
INSERT INTO Enrollments VALUES(501, 101, 301, '2024-02-01'),(502, 102, 301, '2024-02-01'),(503, 103, 302, '2024-02-02'),(504, 104, 303, '2024-02-03'),(505, 105, 305, '2024-02-04')
CREATE TABLE Classes (class_id INT PRIMARY KEY,course_id INT,class_date DATE,topic VARCHAR(100),FOREIGN KEY (course_id) REFERENCES Courses(course_id))
INSERT INTO Classes VALUES(601, 301, '2024-03-01', 'Introduction to Databases'),(602, 302, '2024-03-02', 'Process Management'),(603, 303, '2024-03-03', 'SDLC Models'),(604, 304, '2024-03-04', 'HTML Basics'),(605, 305, '2024-03-05', 'Arrays and Lists')
CREATE TABLE Attendance (attendance_id INT PRIMARY KEY,student_id INT,class_id INT,status VARCHAR(10),FOREIGN KEY (student_id) REFERENCES Students(student_id),FOREIGN KEY (class_id) REFERENCES Classes(class_id))
INSERT INTO Attendance VALUES(701, 101, 601, 'Present'),(702, 102, 601, 'Absent'),(703, 103, 602, 'Present'),(704, 104, 603, 'Present'),(705, 105, 605, 'Absent')
CREATE TABLE Assignments (assignment_id INT PRIMARY KEY,course_id INT,title VARCHAR(100),due_date DATE,FOREIGN KEY (course_id) REFERENCES Courses(course_id))
INSERT INTO Assignments VALUES(801, 301, 'ER Diagram', '2024-03-10'),(802, 302, 'Process Report', '2024-03-11'),(803, 303, 'SDLC Assignment', '2024-03-12'),(804, 304, 'HTML Project', '2024-03-13'),(805, 305, 'DS Quiz', '2024-03-14')
CREATE TABLE Results (result_id INT PRIMARY KEY,student_id INT,course_id INT,marks INT,grade VARCHAR(2),FOREIGN KEY (student_id) REFERENCES Students(student_id),FOREIGN KEY (course_id) REFERENCES Courses(course_id))
UPDATE Courses SET credit_hours = 4 WHERE course_id = 301
UPDATE Courses SET credit_hours = 2 WHERE course_id = 304
DELETE FROM Attendance WHERE attendance_id = 702
DELETE FROM Attendance WHERE attendance_id = 705
TRUNCATE TABLE Attendance
TRUNCATE TABLE ENROLLMENTS
ALTER TABLE Teachers ADD phone VARCHAR(20);
ALTER TABLE Students ADD email VARCHAR(100)
drop table Assignments
SELECT s.student_name, c.course_nameFROM Students sINNER JOIN Enrollments e ON s.student_id = e.student_id
SELECT s.student_name, c.course_name FROM Students s INNER JOIN Courses c ON e.course_id = c.course_id
SELECT s.student_name, e.enrollment_date FROM Students s right OUTER JOIN Enrollments e ON s.student_id = e.student_id
SELECT s.student_name, e.enrollment_date FROM Students s LEFT OUTER JOIN Enrollments e ON s.student_id = e.student_id
SELECT s.student_name, e.enrollment_date FROM Students s right OUTER JOIN Enrollments e ON s.student_id = e.student_id
union
SELECT s.student_name, e.enrollment_date FROM Students s LEFT OUTER JOIN Enrollments e ON s.student_id = e.student_id
SELECT department, COUNT(student_id) FROM Students GROUP BY department HAVING COUNT(student_id) > 1
SELECT department, COUNT(course_id) FROM Courses GROUP BY department HAVING COUNT(course_id) >= 1
CREATE INDEX idx_student_name ON Students(student_name)
CREATE INDEX idx_course_name ON Courses(course_name)
CREATE TABLE Feedback (feedback_id INT PRIMARY KEY, student_id INT, comments VARCHAR(200), FOREIGN KEY (student_id) REFERENCES Students(student_id)
DROP TABLE Feedback
CREATE USER 'cms_user1' IDENTIFIED BY 'pass123'
CREATE USER 'cms_user2' IDENTIFIED BY 'pass456'
GRANT SELECT, INSERT ON CourseManagementSystem.* TO 'cms_user1'
GRANT SELECT ON CourseManagementSystem.Students TO 'cms_user2'
REVOKE INSERT ON CourseManagementSystem.* FROM 'cms_user1'
REVOKE SELECT ON CourseManagementSystem.Students FROM 'cms_user2'
*/
REVOKE SELECT ON CourseManagementSystem.Students FROM 'cms_user2'

  



 




