CREATE database Ss02;
USE Ss02;

CREATE table Student (
	student_id varchar(10) primary key,
    fullname varchar(100) not null
);

CREATE table monHoc (
	monHoc_id varchar(10) primary key,
    tenMonHoc varchar(100) not null,
    score int not null check(score > 0)
);