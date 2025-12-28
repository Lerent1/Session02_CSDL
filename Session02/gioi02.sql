CREATE database gioi02;
USE gioi02;

CREATE table Teacher (
	teacher_id varchar(10) primary key,
    fullname varchar(100) not null,
    email varchar(100) not null unique
);

CREATE table Subjects (
	subject_id varchar(10) primary key,
    subjectName varchar(100) not null,
    teacher_id varchar(10),
    
    foreign key (teacher_id) references Teacher(teacher_id)
);