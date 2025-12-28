CREATE database xuatsac01;
USE xuatsac01;

CREATE table Student (
	student_id varchar(10) primary key,
    fullname varchar(100) not null
);

CREATE table monHoc (
	monHoc_id varchar(10) primary key,
    tenMonHoc varchar(100) not null
);

Create table Score (
	student_id varchar(10),
    monHoc_id varchar(10),
    diemQuaTrinh decimal(4,2) not null,
    diemCuoiKy decimal(4,2) not null,
    
    check (diemQuaTrinh between 0 and 10),
    check (diemCuoiKy between 0 and 10),
    
    primary key (student_id, monHoc_id),
    foreign key (student_id) references Student(student_id),
    foreign key (monHoc_id) references monHoc(monHoc_id)
);