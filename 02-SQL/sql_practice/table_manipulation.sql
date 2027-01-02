CREATE TABLE students(
  student_id INT PRIMARY KEY,
  name VARCHAR(255),
  age INT,
  course VARCHAR(255),
  fees NUMERIC(10,2)
)

INSERT INTO 
  students(student_id, name, age, course, fees)
VALUES
(5, 'Emma', 22, 'Data Analytics', 90000);

SELECT *
FROM college_students

ALTER TABLE students
ADD COLUMN email VARCHAR(255);

ALTER TABLE students
RENAME COLUMN course TO department;

ALTER TABLE students
RENAME TO college_students;

ALTER TABLE college_students
DROP COLUMN email;

DROP TABLE college_students;