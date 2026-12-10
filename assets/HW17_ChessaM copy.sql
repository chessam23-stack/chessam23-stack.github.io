
# Action 1 (current semester is Spring 2024

CREATE DATABASE university;
USE university;

SELECT*
FROM courses;

SELECT*
FROM enrollment;

SELECT*
FROM instructors;


CREATE TABLE students(
   Student_ID INTEGER  PRIMARY KEY 
  ,First_Name VARCHAR(7)
  ,Last_Name  VARCHAR(8)
  ,DOB        DATE 
  ,Major      VARCHAR(16)
  ,GPA        NUMERIC(3,1)
);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (1,'Alex','Smith','2000-01-01','Computer Science',3.5);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (2,'Bella','Johnson','2000-02-02','Business',3.6);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (3,'Charlie','Brown','2000-03-03','Physics',3.7);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (4,'Diana','Davis','2000-04-04','Mathematics',3.8);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (5,'Ethan','Miller','2000-05-05','Biology',3.9);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (6,'Frank','Taylor','2001-06-06','Engineering',3.2);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (7,'Grace','Lee','2001-07-07','Business',3.3);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (8,'Hannah','Walker','2001-08-08','Physics',3.4);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (9,'Isaac','Carter','2001-09-09','Mathematics',3.5);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (10,'Jack','Anderson','2001-10-10','Biology',3.6);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (11,'Katie','Moore','2001-11-11','Engineering',3.7);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (12,'Leo','Hall','2001-12-12','Computer Science',3.8);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (13,'Mia','Allen','2002-01-13','Economics',3.9);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (14,'Nathan','Scott','2002-02-14','Engineering',3.1);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (15,'Olivia','Adams','2002-03-15','Mathematics',3.2);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (16,'Paul','Baker','2002-04-16','Business',3.3);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (17,'Quinn','Martin','2002-05-17','Physics',3.4);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (18,'Rachel','White','2002-06-18','Computer Science',3.5);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (19,'Sam','Harris','2002-07-19','Biology',3.6);
INSERT INTO students(Student_ID,First_Name,Last_Name,DOB,Major,GPA) VALUES (20,'Tina','King','2002-08-20','Economics',3.7);

SELECT*
FROM students;

SELECT* 
FROM enrollment;

CREATE VIEW CourseSummary AS
	SELECT e.CourseID,c.CourseName, COUNT(e.StudentID) 
		OVER(PARTITION BY e.CourseID) AS 'Students Enrolled'
	FROM enrollment e
	RIGHT JOIN courses c ON e.CourseID = c.CourseID;
  
  SELECT * 
  FROM CourseSummary;
  
# This one took me a long time to figure out. I didn't keep all of my different trials because it was long and messy. First I thought
# through what I wanted my output table to look like. This helped me figure out what I needed in my query. I wanted to make a 
#table with the course ID, the course name, and then the total number of students in each.
#I used the left menu to review what columns were in each of the tables. I knew I needed the enrollment table.
# The first thing that was tricky was that I needed an aggregation in my select statement to show a total number of students
#within each course. That meant I needed a window function. Otherwise I couldn't get an actual table. 
# I was hoping that all the columns I visualized were in the enrollment table only. 
#Unfortunately, the course name was in the courses table. That meant I needed to join the courses and enrollment tables
#so the output could have both course ID and the course name.  So then I did my aliases, modified my column names, and wrote in the join. 
#I chose a right join because I wanted to show all the course names even if there was not anyone enrolled.
#I thought I was done, but then after getting an error code, I realized I needed to give the window function column an alias. 

#Action 2

CREATE VIEW InstructorSchedule AS
	SELECT i.InstructorName , i.InstructorID , c.CourseName ,  i.Department 
	FROM instructors i
    LEFT JOIN courses c ON i.Department = c.Department
	ORDER BY i.InstructorName;
    
SELECT*
FROM InstructorSchedule;
    
# This view required a join so that I could include the instructor's information with the course name.  
# I used the instructor table and the courses table.  I created a left join based on the instructor table bc
# I wanted to make sure I named all the professors even if they didn't have a course.
# I also wanted my output table to put the professors in order to show if they taught more than one course so I
# added the ORDER BY statement.


#ACTION 3
# First I needed to see which table had semester in it. I used the left window to look at table columns.  
#I found that enrollment had that category, and then I had to see what the data type looked like.
#This was important because I knew I wanted to filter by that string 'Spring 2024'.ALTER
#I had to look up how to change stuff in a view, and found that you use CREATE OR REPLACE VEIW.
# I knew I couldn't create a new one because one already existed. I knew this because
#when I make mistakes I just drop the view or table, and then fix my query, and try again.
# My filtering statement was using WHERE, which I added after my join.
#I copied and pasted my previous query's select statement and added the where.

SELECT*
FROM Enrollment;

CREATE OR REPLACE VIEW coursesummary AS
	SELECT e.CourseID,c.CourseName, e.Semester, COUNT(e.StudentID) 
		OVER(PARTITION BY e.CourseID) AS 'Students Enrolled'
	FROM enrollment e
	RIGHT JOIN courses c ON e.CourseID = c.CourseID
	WHERE e.Semester = 'Spring 2024';
    

SELECT *
FROM CourseSummary;

# Action 4

# I knew I needed info from three tables here. First I tried a subquery where I just selected semester and created a join between course id 
# in courses table and course id in enrollment table. I also added the where statement in the subquery. This did not work.
# I then looked up if you can put two joins in one query, and I could on the Stack Overflow message boards. WOW! I didn't know
#that. Next I set up the first join between instructors and courses tables that let me link the instructors and the course name
#Then I set up the join that would let me link the enrollment table with the course data, allowing me to see the Semester
#on the output table. I tried it, and realized it had all of the semesters, so I 
#needed to add the filter as a WHERE statement.  First I put it after the order by statement
#which gave me an error, so I switched it above the order by, and it worked.


CREATE OR REPLACE VIEW InstructorSchedule AS
	SELECT i.InstructorName , i.InstructorID , c.CourseName ,  
		i.Department, e.Semester 
    FROM instructors i
    LEFT JOIN courses c ON i.Department = c.Department
	LEFT JOIN enrollment e ON e.CourseID = c.CourseID
    WHERE e.Semester = 'Spring 2024'
    ORDER BY i.InstructorName;
    
SELECT * 
FROM InstructorSchedule;

# Action 5

# Upon examining the students table, I found that I could gather all information from this one table.
#I selected the columns I wanted--identifiers for the students and their GPA
#Then I added a filter using a WHERE statement to only return the students with 
# >= 3.7 value.

CREATE VIEW EligibleGraduates AS
	SELECT First_Name, Last_Name, Student_ID, GPA
    FROM students
    WHERE GPA >= 3.7;


SELECT *
FROM EligibleGraduates;

# Action 6
# I already did this in action 5. If I wanted to alter the view I would use
# CREATE OR REPLACE VIEW

CREATE VIEW EligibleGraduates AS
	SELECT First_Name, Last_Name, Student_ID, GPA
    FROM students
    WHERE GPA >= 3.7;
    

#Action 7
# Had to look up how to do this. Interesting that the command uses TABLE instead of VIEW.
RENAME TABLE coursesummary 
TO CourseEnrollmentSummary;

# Action 8

DROP VIEW eligiblegraduates;


# Action 9
# Here I used the CTE form of WITH...AS(
#Then I wrote my select statement to find the courses.
# by looking at the courses columns, I noted that the semesters are not
#listed so I needed a Join.  The semester column is in the enrollment
#table so I did a left join to encorporate the courses columns, and then
#find the common column--which was course ID in both tables.
#I went back and denoted my aliases
#Then finally filtered by Spring 2024 using a where statment.
#I tried to run this, and then had to look up CTES to realize
#That I needed another query after it in order for it to run, so I added a SELECT* statement.

WITH SemesterCourses AS(
	SELECT c.CourseName , c.CourseID, e.Semester
	FROM courses c
    LEFT JOIN enrollment e ON c.CourseID = e.CourseID
    WHERE e.Semester = 'Spring 2024'
)
SELECT *
FROM SemesterCourses;


