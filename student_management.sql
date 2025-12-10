CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Age INT,
    Grade VARCHAR(10),
    MathScore INT,
    ScienceScore INT,
    EnglishScore INT
);

INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore) VALUES
('Amit Sharma', 'Male', 16, 'A', 85, 88, 90),
('Neha Verma', 'Female', 15, 'A', 92, 91, 95),
('Rohit Kumar', 'Male', 16, 'B', 78, 74, 80),
('Sneha Reddy', 'Female', 15, 'A', 89, 90, 92),
('Arjun Mehta', 'Male', 17, 'C', 65, 68, 70),
('Pooja Singh', 'Female', 16, 'B', 75, 77, 79),
('Vikas Patel', 'Male', 15, 'A', 90, 86, 88),
('Anjali Gupta', 'Female', 17, 'B', 82, 80, 84),
('Rahul Das', 'Male', 16, 'C', 60, 62, 64),
('Kavya Nair', 'Female', 15, 'A', 95, 94, 96);

-- Analysis Queries
SELECT * FROM Students;

SELECT AVG(MathScore), AVG(ScienceScore), AVG(EnglishScore) FROM Students;

SELECT Name, (MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students ORDER BY TotalScore DESC LIMIT 1;

SELECT Grade, COUNT(*) FROM Students GROUP BY Grade;

SELECT Gender, AVG(MathScore), AVG(ScienceScore), AVG(EnglishScore)
FROM Students GROUP BY Gender;

SELECT Name, MathScore FROM Students WHERE MathScore > 80;

UPDATE Students SET Grade = 'A' WHERE StudentID = 5;
