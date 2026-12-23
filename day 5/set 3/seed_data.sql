
USE hospital_records;

-- Insert departments
INSERT INTO departments (department_name, location) VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block C'),
('Pediatrics', 'Block D'),
('Dermatology', 'Block E');

-- Insert patients
INSERT INTO patients
(patient_name, date_of_birth, gender, phone, address) VALUES
('Arun Kumar', '1990-05-12', 'Male', '9876500001', 'Coimbatore'),
('Priya Sharma', '1985-08-20', 'Female', '9876500002', 'Chennai'),
('Rahul Das', '2000-01-15', 'Male', '9876500003', 'Madurai'),
('Meena Devi', '1995-11-25', 'Female', '9876500004', 'Salem'),
('Karthik Raj', '1978-03-10', 'Male', '9876500005', 'Erode'),
('Divya Nair', '1992-07-18', 'Female', '9876500006', 'Trichy'),
('Vijay Kumar', '1988-09-05', 'Male', '9876500007', 'Coimbatore'),
('Anitha Roy', '2002-12-30', 'Female', '9876500008', 'Chennai'),
('Suresh Babu', '1965-04-22', 'Male', '9876500009', 'Tiruppur'),
('Lakshmi Priya', '1998-06-14', 'Female', '9876500010', 'Pollachi');

-- Insert doctors
INSERT INTO doctors
(doctor_name, specialization, department_id, phone) VALUES
('Dr. Ravi', 'Heart Specialist', 1, '9000000001'),
('Dr. Kumar', 'Neurologist', 2, '9000000002'),
('Dr. Priya', 'Bone Specialist', 3, '9000000003'),
('Dr. Meena', 'Child Specialist', 4, '9000000004'),
('Dr. Anand', 'Skin Specialist', 5, '9000000005'),
('Dr. Siva', 'Cardiologist', 1, '9000000006'),
('Dr. Nisha', 'Neurologist', 2, '9000000007'),
('Dr. Raj', 'Orthopedic Surgeon', 3, '9000000008'),
('Dr. Geetha', 'Pediatrician', 4, '9000000009'),
('Dr. Arjun', 'Dermatologist', 5, '9000000010');

-- Insert visits
INSERT INTO visits
(patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-10-05', 'High blood pressure', 'Blood pressure medication'),
(2, 2, '2026-10-10', 'Migraine', 'Pain relief medication'),
(3, 3, '2026-10-15', 'Knee pain', 'Rest and physiotherapy'),
(4, 4, '2026-11-02', 'Common cold', 'Cough syrup'),
(5, 5, '2026-11-08', 'Skin allergy', 'Antihistamine cream'),
(6, 6, '2026-11-15', 'Chest discomfort', 'Cardiac evaluation'),
(7, 7, '2026-12-01', 'Headache', 'Medication and rest'),
(8, 8, '2026-12-05', 'Back pain', 'Physiotherapy'),
(9, 9, '2026-12-10', 'Fever', 'Fever medication'),
(10, 10, '2026-12-15', 'Skin irritation', 'Topical cream');

-- Insert billing records
INSERT INTO billing
(visit_id, bill_amount, bill_status, billing_date) VALUES
(1, 1500.00, 'PAID', '2026-10-05'),
(2, 1200.00, 'OPEN', '2026-10-10'),
(3, 2000.00, 'PAID', '2026-10-15'),
(4, 800.00, 'OPEN', '2026-11-02'),
(5, 1000.00, 'PAID', '2026-11-08'),
(6, 2500.00, 'OPEN', '2026-11-15'),
(7, 900.00, 'PAID', '2026-12-01'),
(8, 1800.00, 'OPEN', '2026-12-05'),
(9, 700.00, 'PAID', '2026-12-10'),
(10, 1100.00, 'OPEN', '2026-12-15');
