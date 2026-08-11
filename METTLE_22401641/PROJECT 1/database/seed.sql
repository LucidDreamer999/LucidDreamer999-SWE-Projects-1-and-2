INSERT INTO cpen_dept.fee_structures (year_level, total_amount) VALUES
(1, 4500.00), (2, 4200.00), (3, 4000.00), (4, 3800.00);

INSERT INTO cpen_dept.students (index_number, first_name, last_name, email, year_level) VALUES
('10982341', 'Mettle', 'Kwaku', 'kmettle@st.ug.edu.gh', 2),
('10982342', 'Ama', 'Osei', 'aosei@st.ug.edu.gh', 2),
('10982343', 'Kofi', 'Mensah', 'kmensah@st.ug.edu.gh', 2);

INSERT INTO cpen_dept.fee_payments (student_id, amount_paid, receipt_number) VALUES
(1, 2500.00, 'REC-2026-001'), (2, 4200.00, 'REC-2026-002'), (3, 1000.00, 'REC-2026-003');

INSERT INTO cpen_dept.courses (course_code, course_title, credits) VALUES
('CPEN 208', 'Software Engineering', 3),
('CPEN 206', 'Linear Circuits', 3);

INSERT INTO cpen_dept.lecturers (staff_id, first_name, last_name, email) VALUES
('LEC-001', 'Dr. Godfrey', 'Mills', 'gmills@ug.edu.gh');

INSERT INTO cpen_dept.lecturer_courses (lecturer_id, course_id, academic_year, semester) VALUES
(1, 1, '2025/2026', 1);

INSERT INTO cpen_dept.teaching_assistants (student_id, ta_staff_id) VALUES (3, 'TA-2026-01');
INSERT INTO cpen_dept.ta_assignments (lecturer_id, ta_id, course_id, academic_year) VALUES (1, 1, 1, '2025/2026');