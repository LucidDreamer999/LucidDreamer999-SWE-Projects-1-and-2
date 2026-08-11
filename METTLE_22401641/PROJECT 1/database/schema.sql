CREATE DATABASE cpen208_db;
\c cpen208_db;

CREATE SCHEMA IF NOT EXISTS cpen_dept;

-- 1. Student Personal Information
CREATE TABLE cpen_dept.students (
    student_id SERIAL PRIMARY KEY,
    index_number VARCHAR(15) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    year_level INT NOT NULL CHECK (year_level BETWEEN 1 AND 4),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Fee Structure Base Table
CREATE TABLE cpen_dept.fee_structures (
    fee_structure_id SERIAL PRIMARY KEY,
    year_level INT UNIQUE NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL
);

-- 2. Student Fees Payments
CREATE TABLE cpen_dept.fee_payments (
    payment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES cpen_dept.students(student_id) ON DELETE CASCADE,
    amount_paid NUMERIC(10, 2) NOT NULL,
    payment_date DATE DEFAULT CURRENT_DATE,
    receipt_number VARCHAR(50) UNIQUE NOT NULL
);

-- Courses Base Table
CREATE TABLE cpen_dept.courses (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(10) UNIQUE NOT NULL,
    course_title VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

-- 3. Course Enrollment
CREATE TABLE cpen_dept.enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES cpen_dept.students(student_id) ON DELETE CASCADE,
    course_id INT REFERENCES cpen_dept.courses(course_id) ON DELETE CASCADE,
    academic_year VARCHAR(10) NOT NULL,
    semester INT NOT NULL CHECK (semester IN (1, 2)),
    UNIQUE(student_id, course_id, academic_year, semester)
);

-- Lecturers Base Table
CREATE TABLE cpen_dept.lecturers (
    lecturer_id SERIAL PRIMARY KEY,
    staff_id VARCHAR(15) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 4. Lecturers to Course Assignment
CREATE TABLE cpen_dept.lecturer_courses (
    assignment_id SERIAL PRIMARY KEY,
    lecturer_id INT REFERENCES cpen_dept.lecturers(lecturer_id) ON DELETE CASCADE,
    course_id INT REFERENCES cpen_dept.courses(course_id) ON DELETE CASCADE,
    academic_year VARCHAR(10) NOT NULL,
    semester INT NOT NULL CHECK (semester IN (1, 2))
);

-- Teaching Assistants Base Table
CREATE TABLE cpen_dept.teaching_assistants (
    ta_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES cpen_dept.students(student_id) ON DELETE CASCADE,
    ta_staff_id VARCHAR(15) UNIQUE NOT NULL
);

-- 5. Lecturers to TA Assignment
CREATE TABLE cpen_dept.ta_assignments (
    ta_assignment_id SERIAL PRIMARY KEY,
    lecturer_id INT REFERENCES cpen_dept.lecturers(lecturer_id) ON DELETE CASCADE,
    ta_id INT REFERENCES cpen_dept.teaching_assistants(ta_id) ON DELETE CASCADE,
    course_id INT REFERENCES cpen_dept.courses(course_id) ON DELETE CASCADE,
    academic_year VARCHAR(10) NOT NULL
);