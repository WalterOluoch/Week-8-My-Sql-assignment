-- Use the database
USE clinic_system;

-- Insert Patients
INSERT INTO patients (first_name, last_name, dob, gender, email) VALUES
('Mary', 'Achieng', '1992-05-12', 'Female', 'mary@example.com'),
('John', 'Otieno', '1988-08-20', 'Male', 'john@example.com'),
('Grace', 'Wambui', '1995-03-17', 'Female', 'grace@example.com');

-- Insert Doctors
INSERT INTO doctors (first_name, last_name, specialty, email) VALUES
('Jane', 'Mwangi', 'Obstetrics', 'drjane@clinic.com'),
('Peter', 'Kamau', 'General Medicine', 'drpeter@clinic.com');

-- Insert Medical Records (One-to-One with Patients)
INSERT INTO medical_records (patient_id, blood_group, allergies) VALUES
(1, 'O+', 'None'),
(2, 'A-', 'Penicillin'),
(3, 'B+', 'Peanuts');

-- Insert Services
INSERT INTO services (service_name, price) VALUES
('Antenatal Checkup', 2000.00),
('Delivery (Normal)', 15000.00),
('Postnatal Care', 2500.00);

-- Insert Appointments (One-to-Many: patient ↔ doctor)
INSERT INTO appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2025-10-01 09:00:00', 'Scheduled'),
(2, 2, '2025-10-02 10:30:00', 'Completed'),
(3, 1, '2025-10-03 11:00:00', 'Scheduled');

-- Insert Appointment Services (Many-to-Many: appointment ↔ services)
INSERT INTO appointment_services (appointment_id, service_id) VALUES
(1, 1), -- Mary booked Antenatal Checkup
(2, 2), -- John had Delivery (Normal)
(3, 1), -- Grace booked Antenatal Checkup
(3, 3); -- Grace also booked Postnatal Care
