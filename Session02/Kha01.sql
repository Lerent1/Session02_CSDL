CREATE database Session02;
USE Session02;

CREATE TABLE Classs (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100),
    school_year INT
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    birth_date DATE,
    class_id VARCHAR(10),
    FOREIGN KEY (class_id) REFERENCES Classs(class_id)
);