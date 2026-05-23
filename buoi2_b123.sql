-- b1
-- CREATE TABLE Class (
--     ClassID INT PRIMARY KEY,
--     ClassName VARCHAR(100) NOT NULL,
--     SchoolYear VARCHAR(20) NOT NULL
-- );

-- CREATE TABLE Student (
--     StudentID INT PRIMARY KEY,
--     FullName VARCHAR(100) NOT NULL,
--     BirthDate DATE,
--     ClassID INT,
--     
--     FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
-- );

-- # b2

-- CREATE TABLE Student (
--     StudentID INT PRIMARY KEY,
--     FullName VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE Subject (
--     SubjectID INT PRIMARY KEY,
--     SubjectName VARCHAR(100) NOT NULL,
--     Credits INT CHECK (Credits > 0)
-- );

-- B3
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollment (
    StudentID INT,
    SubjectID INT,
    EnrollDate DATE,

    PRIMARY KEY (StudentID, SubjectID),

    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),

    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);