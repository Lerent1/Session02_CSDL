DROP database xuatsac02;
create database xuatsac02;
USE xuatsac02;

CREATE table Teacher (
	teacher_id varchar(10) primary key,
    fullname varchar(100) not null,
    email varchar(100) not null unique
);

CREATE TABLE Classs (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100),
    school_year INT
);

CREATE table Students (
	student_id varchar(10) primary key,
    fullname varchar(100) not null,
    class_id VARCHAR(10) NOT NULL,

    FOREIGN KEY (class_id) REFERENCES Classs(class_id)
);

CREATE table monHoc (
	monHoc_id varchar(10) primary key,
    tenMonHoc varchar(100) not null,
    teacher_id VARCHAR(10) NOT NULL,

    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE table Enrollment (
	student_id varchar(10),
    monHoc_id varchar(10),
	erollment_date date,
    
    primary key (student_id, monHoc_id),
    foreign key (student_id) references Students(student_id),
    foreign key (monHoc_id) references monHoc(monHoc_id)
);

Create table Score (
	student_id varchar(10),
    monHoc_id varchar(10),
    diemQuaTrinh decimal(4,2) not null,
    diemCuoiKy decimal(4,2) not null,
    
    check (diemQuaTrinh between 0 and 10),
    check (diemCuoiKy between 0 and 10),
    
    primary key (student_id, monHoc_id),
    foreign key (student_id) references Students(student_id),
    foreign key (monHoc_id) references monHoc(monHoc_id)
);

