CREATE DATABASE IF NOT EXISTS PUL080BCT018;
USE PUL080BCT018;

DROP TABLE Department;
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(15)
);
desc Department;

Drop table student;
CREATE TABLE Student (
    Roll INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Address VARCHAR(50) NOT NULL,
    Batch VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptId)
    );
    desc student;
    
    drop table instructor;
    CREATE TABLE instructor(
    InstId INT PRIMARY KEY,
    NAME VARCHAR(50),
    DeptId INT,
    Salary float,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptId)
    );
    desc instructor;
    
    drop table course;
    create table course(
    code INT PRIMARY KEY,
    Name varchar(50) not null,
    InstId int,
    FOREIGN KEY (InstId) REFERENCES instructor(InstId)
    );
    desc course
    