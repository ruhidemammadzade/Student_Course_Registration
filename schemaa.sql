-- schema.sql

CREATE DATABASE IF NOT EXISTS student_course_registration;
USE student_course_registration;

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Student_Phones;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(100) NOT NULL
);

CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_first_name VARCHAR(50) NOT NULL,
    instructor_last_name VARCHAR(50) NOT NULL,
    department_id INT NOT NULL,

    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_code VARCHAR(10) NOT NULL UNIQUE,
    student_first_name VARCHAR(50) NOT NULL,
    student_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Student_Phones (
    phone_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,

    CONSTRAINT fk_phone_student
        FOREIGN KEY (student_id)
        REFERENCES Students(student_id)
        ON DELETE CASCADE
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_title VARCHAR(150) NOT NULL,
    credits INT NOT NULL,
    department_id INT NOT NULL,
    instructor_id INT NOT NULL,

    CONSTRAINT chk_course_credits
        CHECK (credits BETWEEN 1 AND 6),

    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester VARCHAR(30) NOT NULL,
    grade DECIMAL(5,2) NOT NULL,

    PRIMARY KEY (student_id, course_id, semester),

    CONSTRAINT chk_enrollment_grade
        CHECK (grade BETWEEN 0 AND 100),

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
);
