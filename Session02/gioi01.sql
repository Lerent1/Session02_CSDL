DROP database gioi01;
CREATE database gioi01;
USE gioi01;

CREATE table Student (
	student_id varchar(10) primary key,
    fullname varchar(100) not null
);

CREATE table monHoc (
	monHoc_id varchar(10) primary key,
    tenMonHoc varchar(100) not null,
    score int not null check(score > 0)
);

CREATE table Enrollment (
	student_id varchar(10),
    monHoc_id varchar(10),
	erollment_date date,
    
    primary key (student_id, monHoc_id),
    
    foreign key (student_id) references Student(student_id),
    foreign key (monHoc_id) references monHoc(monHoc_id)
);