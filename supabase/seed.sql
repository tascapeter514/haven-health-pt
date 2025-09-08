-- =========================================
-- Seed file: seed_auth_users.sql
-- Inserts 50 sample auth users matching patients
-- =========================================

INSERT INTO auth.users (id, email, aud, role, created_at)
VALUES
-- 1
('550e8400-e29b-41d4-a716-446655440000', 'john.doe@example.com', 'authenticated', 'user', now()),
-- 2
('550e8400-e29b-41d4-a716-446655440001', 'mary.smith@example.com', 'authenticated', 'user', now()),
-- 3
('550e8400-e29b-41d4-a716-446655440002', 'michael.johnson@example.com', 'authenticated', 'user', now()),
-- 4
('550e8400-e29b-41d4-a716-446655440003', 'linda.williams@example.com', 'authenticated', 'user', now()),
-- 5
('550e8400-e29b-41d4-a716-446655440004', 'david.brown@example.com', 'authenticated', 'user', now()),
-- 6
('550e8400-e29b-41d4-a716-446655440005', 'susan.jones@example.com', 'authenticated', 'user', now()),
-- 7
('550e8400-e29b-41d4-a716-446655440006', 'robert.miller@example.com', 'authenticated', 'user', now()),
-- 8
('550e8400-e29b-41d4-a716-446655440007', 'patricia.davis@example.com', 'authenticated', 'user', now()),
-- 9
('550e8400-e29b-41d4-a716-446655440008', 'james.garcia@example.com', 'authenticated', 'user', now()),
-- 10
('550e8400-e29b-41d4-a716-446655440009', 'barbara.rodriguez@example.com', 'authenticated', 'user', now()),
-- 11
('550e8400-e29b-41d4-a716-446655440049', 'alice.taylor@example.com', 'authenticated', 'user', now());

-- =========================================
-- Seed file: seed_patients.sql
-- Inserts patients matching auth.users
-- =========================================

INSERT INTO public.patients (user_id, full_name, address, emergency_contact, date_of_birth, gender, insurance_info)
VALUES
-- 1
('550e8400-e29b-41d4-a716-446655440000',
 ROW('John', 'A', 'Doe')::full_name_type,
 ROW('123 Maple St', 'Apt 1', 'Dallas', 'TX', '75201')::address_type,
 ROW('Jane', 'Doe', '555-111-2222')::emergency_contact_type,
 '1985-03-14', 'Male', 'Acme Health Co'),
-- 2
('550e8400-e29b-41d4-a716-446655440001',
 ROW('Mary', 'B', 'Smith')::full_name_type,
 ROW('456 Oak St', NULL, 'Austin', 'TX', '78701')::address_type,
 ROW('Bob', 'Smith', '555-333-4444')::emergency_contact_type,
 '1990-07-22', 'Female', 'Wellness Partners'),
-- 3
('550e8400-e29b-41d4-a716-446655440002',
 ROW('Michael', 'C', 'Johnson')::full_name_type,
 ROW('789 Pine Ave', 'Suite 2', 'Houston', 'TX', '77002')::address_type,
 ROW('Sara', 'Johnson', '555-555-6666')::emergency_contact_type,
 '1978-11-30', 'Male', 'HealthFirst'),
-- 4
('550e8400-e29b-41d4-a716-446655440003',
 ROW('Linda', 'D', 'Williams')::full_name_type,
 ROW('321 Cedar Blvd', 'Floor 3', 'San Antonio', 'TX', '78205')::address_type,
 ROW('Tom', 'Williams', '555-777-8888')::emergency_contact_type,
 '1982-05-18', 'Female', 'PrimeCare Insurance'),
-- 5
('550e8400-e29b-41d4-a716-446655440004',
 ROW('David', 'E', 'Brown')::full_name_type,
 ROW('111 Birch St', NULL, 'Dallas', 'TX', '75206')::address_type,
 ROW('Emma', 'Brown', '555-222-3333')::emergency_contact_type,
 '1988-08-10', 'Male', 'Acme Health Co'),
-- 6
('550e8400-e29b-41d4-a716-446655440005',
 ROW('Susan', 'F', 'Jones')::full_name_type,
 ROW('222 Elm St', 'Apt 5', 'Austin', 'TX', '78702')::address_type,
 ROW('Mark', 'Jones', '555-444-5555')::emergency_contact_type,
 '1992-12-05', 'Female', 'Wellness Partners'),
-- 7
('550e8400-e29b-41d4-a716-446655440006',
 ROW('Robert', 'G', 'Miller')::full_name_type,
 ROW('333 Pine St', NULL, 'Houston', 'TX', '77003')::address_type,
 ROW('Nancy', 'Miller', '555-666-7777')::emergency_contact_type,
 '1975-06-21', 'Male', 'HealthFirst'),
-- 8
('550e8400-e29b-41d4-a716-446655440007',
 ROW('Patricia', 'H', 'Davis')::full_name_type,
 ROW('444 Oak Blvd', 'Suite 10', 'San Antonio', 'TX', '78206')::address_type,
 ROW('George', 'Davis', '555-888-9999')::emergency_contact_type,
 '1983-11-11', 'Female', 'PrimeCare Insurance'),
-- 9
('550e8400-e29b-41d4-a716-446655440008',
 ROW('James', 'I', 'Garcia')::full_name_type,
 ROW('555 Cedar St', NULL, 'Dallas', 'TX', '75207')::address_type,
 ROW('Linda', 'Garcia', '555-101-2020')::emergency_contact_type,
 '1991-02-14', 'Male', 'Acme Health Co'),
-- 10
('550e8400-e29b-41d4-a716-446655440009',
 ROW('Barbara', 'J', 'Rodriguez')::full_name_type,
 ROW('666 Maple Ave', 'Apt 12', 'Austin', 'TX', '78703')::address_type,
 ROW('Carlos', 'Rodriguez', '555-303-4040')::emergency_contact_type,
 '1987-07-19', 'Female', 'Wellness Partners'),
-- 11
('550e8400-e29b-41d4-a716-446655440049',
 ROW('Alice', 'Z', 'Taylor')::full_name_type,
 ROW('999 Walnut St', NULL, 'Dallas', 'TX', '75204')::address_type,
 ROW('Bob', 'Taylor', '555-999-0000')::emergency_contact_type,
 '1995-09-12', 'Female', 'Acme Health Co');


 -- =========================================
-- Seed file: seed_auth_users_providers.sql
-- Inserts 6 new auth users for providers
-- =========================================

INSERT INTO auth.users (id, email, aud, role, created_at)
VALUES
('550e8400-e29b-41d4-a716-446655440050', 'emily.wilson@example.com', 'authenticated', 'user', now()),
('550e8400-e29b-41d4-a716-446655440051', 'daniel.martin@example.com', 'authenticated', 'user', now()),
('550e8400-e29b-41d4-a716-446655440052', 'olivia.moore@example.com', 'authenticated', 'user', now()),
('550e8400-e29b-41d4-a716-446655440053', 'james.thomas@example.com', 'authenticated', 'user', now()),
('550e8400-e29b-41d4-a716-446655440054', 'sophia.jackson@example.com', 'authenticated', 'user', now()),
('550e8400-e29b-41d4-a716-446655440055', 'matthew.white@example.com', 'authenticated', 'user', now());

-- =========================================
-- Seed file: seed_providers.sql
-- Inserts 6 providers using the new auth users
-- =========================================

INSERT INTO public.providers (user_id, full_name, specialization, schedule)
VALUES
('550e8400-e29b-41d4-a716-446655440050',
 ROW('Emily', NULL, 'Wilson')::full_name_type,
 'Pediatrics',
 'Mon-Fri 9:00-17:00'),
('550e8400-e29b-41d4-a716-446655440051',
 ROW('Daniel', NULL, 'Martin')::full_name_type,
 'Cardiology',
 'Tue-Thu 10:00-18:00'),
('550e8400-e29b-41d4-a716-446655440052',
 ROW('Olivia', NULL, 'Moore')::full_name_type,
 'Dermatology',
 'Mon-Wed 8:00-16:00'),
('550e8400-e29b-41d4-a716-446655440053',
 ROW('James', NULL, 'Thomas')::full_name_type,
 'Orthopedics',
 'Mon-Fri 7:00-15:00'),
('550e8400-e29b-41d4-a716-446655440054',
 ROW('Sophia', NULL, 'Jackson')::full_name_type,
 'Neurology',
 'Tue-Fri 9:00-17:00'),
('550e8400-e29b-41d4-a716-446655440055',
 ROW('Matthew', NULL, 'White')::full_name_type,
 'General Surgery',
 'Mon-Thu 10:00-18:00');

 -- =========================================
-- Seed file: seed_insurance_providers.sql
-- Inserts 4 sample insurance providers
-- =========================================

INSERT INTO public.insurance_providers (provider_name, phone_number, address)
VALUES
('Acme Health Co', '555-123-4567', ROW('123 Main St', 'Suite 100', 'Dallas', 'TX', '75201')::address_type),
('Wellness Partners', '555-234-5678', ROW('456 Elm St', NULL, 'Austin', 'TX', '78701')::address_type),
('HealthFirst', '555-345-6789', ROW('789 Oak Ave', 'Apt 2B', 'Houston', 'TX', '77002')::address_type),
('PrimeCare Insurance', '555-456-7890', ROW('321 Pine Blvd', 'Floor 3', 'San Antonio', 'TX', '78205')::address_type);


-- =========================================
-- Seed file: seed_provider_schedules.sql
-- Inserts provider schedules based on existing providers
-- =========================================

INSERT INTO public.provider_schedules (provider_id, day_of_week, start_time, end_time)
VALUES
-- Emily Wilson (Mon-Fri 9:00-17:00)
(1, 'Monday', '09:00', '17:00'),
(1, 'Tuesday', '09:00', '17:00'),
(1, 'Wednesday', '09:00', '17:00'),
(1, 'Thursday', '09:00', '17:00'),
(1, 'Friday', '09:00', '17:00'),

-- Daniel Martin (Tue-Thu 10:00-18:00)
(2, 'Tuesday', '10:00', '18:00'),
(2, 'Wednesday', '10:00', '18:00'),
(2, 'Thursday', '10:00', '18:00'),

-- Olivia Moore (Mon-Wed 8:00-16:00)
(3, 'Monday', '08:00', '16:00'),
(3, 'Tuesday', '08:00', '16:00'),
(3, 'Wednesday', '08:00', '16:00'),

-- James Thomas (Mon-Fri 7:00-15:00)
(4, 'Monday', '07:00', '15:00'),
(4, 'Tuesday', '07:00', '15:00'),
(4, 'Wednesday', '07:00', '15:00'),
(4, 'Thursday', '07:00', '15:00'),
(4, 'Friday', '07:00', '15:00'),

-- Sophia Jackson (Tue-Fri 9:00-17:00)
(5, 'Tuesday', '09:00', '17:00'),
(5, 'Wednesday', '09:00', '17:00'),
(5, 'Thursday', '09:00', '17:00'),
(5, 'Friday', '09:00', '17:00'),

-- Matthew White (Mon-Thu 10:00-18:00)
(6, 'Monday', '10:00', '18:00'),
(6, 'Tuesday', '10:00', '18:00'),
(6, 'Wednesday', '10:00', '18:00'),
(6, 'Thursday', '10:00', '18:00');

-- =========================================
-- Seed file: seed_appointments.sql
-- Inserts sample appointments for patients and providers
-- =========================================

INSERT INTO public.appointments (patient_id, provider_id, appointment_date, appointment_status, reason_for_visit, start_time, end_time)
VALUES
-- Appointment 1
(1, 1, '2025-09-05 10:00:00+00', 'Scheduled', 'Annual physical checkup', '2025-09-05 10:00:00+00', '2025-09-05 10:30:00+00'),
-- Appointment 2
(2, 2, '2025-09-06 11:00:00+00', 'Scheduled', 'Cardiology consultation', '2025-09-06 11:00:00+00', '2025-09-06 11:45:00+00'),
-- Appointment 3
(3, 3, '2025-09-07 09:30:00+00', 'Scheduled', 'Skin rash evaluation', '2025-09-07 09:30:00+00', '2025-09-07 10:00:00+00'),
-- Appointment 4
(4, 4, '2025-09-08 14:00:00+00', 'Scheduled', 'Knee pain follow-up', '2025-09-08 14:00:00+00', '2025-09-08 14:30:00+00'),
-- Appointment 5
(5, 5, '2025-09-09 13:00:00+00', 'Scheduled', 'Neurology assessment', '2025-09-09 13:00:00+00', '2025-09-09 13:45:00+00'),
-- Appointment 6
(6, 6, '2025-09-10 15:30:00+00', 'Scheduled', 'Post-surgery follow-up', '2025-09-10 15:30:00+00', '2025-09-10 16:00:00+00'),
-- Appointment 7
(7, 1, '2025-09-11 10:15:00+00', 'Scheduled', 'Pediatric consultation', '2025-09-11 10:15:00+00', '2025-09-11 10:45:00+00'),
-- Appointment 8
(8, 2, '2025-09-12 11:30:00+00', 'Scheduled', 'Heart checkup', '2025-09-12 11:30:00+00', '2025-09-12 12:00:00+00'),
-- Appointment 9
(9, 3, '2025-09-13 09:00:00+00', 'Scheduled', 'Dermatology follow-up', '2025-09-13 09:00:00+00', '2025-09-13 09:30:00+00'),
-- Appointment 10
(10, 4, '2025-09-14 14:45:00+00', 'Scheduled', 'Orthopedic consultation', '2025-09-14 14:45:00+00', '2025-09-14 15:15:00+00'),
-- Appointment 11
(11, 5, '2025-09-15 13:15:00+00', 'Scheduled', 'Neurology follow-up', '2025-09-15 13:15:00+00', '2025-09-15 13:45:00+00');


-- =========================================
-- Seed file: seed_medical_records.sql
-- Inserts sample medical records for patients and appointments
-- =========================================

INSERT INTO public.medical_records (patient_id, appointment_id, diagnosis, treatment, notes)
VALUES
-- Record 1
(1, 1, 'Hypertension', 'Prescribed medication and lifestyle changes', 'Patient advised to monitor blood pressure daily.'),
-- Record 2
(2, 2, 'Mild arrhythmia', 'Follow-up ECG and medication adjustment', 'Patient to return in 3 months for re-evaluation.'),
-- Record 3
(3, 3, 'Eczema flare-up', 'Topical corticosteroids and moisturizers', 'Patient instructed to avoid known irritants.'),
-- Record 4
(4, 4, 'Knee osteoarthritis', 'Physical therapy and anti-inflammatory medication', 'Patient advised on exercises to strengthen muscles around knee.'),
-- Record 5
(5, 5, 'Migraine headaches', 'Prescribed triptans and advised lifestyle modifications', 'Patient asked to maintain headache diary.'),
-- Record 6
(6, 6, 'Post-surgical check', 'Wound care instructions and pain management', 'Healing progressing well, no signs of infection.'),
-- Record 7
(7, 7, 'Pediatric asthma', 'Inhaler prescribed and triggers reviewed', 'Parents advised on emergency action plan.'),
-- Record 8
(8, 8, 'Hypertensive heart disease', 'Medication adjustment and diet counseling', 'Patient to monitor weight and blood pressure weekly.'),
-- Record 9
(9, 9, 'Acne', 'Topical treatment and oral antibiotics', 'Patient instructed on skincare routine.'),
-- Record 10
(10, 10, 'Shoulder impingement', 'Physical therapy sessions and anti-inflammatory medication', 'Follow-up in 6 weeks recommended.'),
-- Record 11
(11, 11, 'Neurological assessment', 'Prescribed medications and scheduled follow-up', 'Patient symptoms stable but monitored closely.');

-- =========================================
-- Seed file: seed_medical_history.sql
-- Inserts sample medical history for patients
-- =========================================

INSERT INTO private.medical_history (patient_id, record_id, condition, starting_date, end_date)
VALUES
-- Patient 1
(1, 1, 'Hypertension', '2018-05-10', '2025-08-01'),
-- Patient 2
(2, 2, 'Arrhythmia', '2019-03-22', '2025-08-01'),
-- Patient 3
(3, 3, 'Chronic eczema', '2015-07-15', '2025-08-01'),
-- Patient 4
(4, 4, 'Knee osteoarthritis', '2020-01-10', '2025-08-01'),
-- Patient 5
(5, 5, 'Migraine headaches', '2017-09-05', '2025-08-01'),
-- Patient 6
(6, 6, 'Post-surgical recovery', '2025-02-15', '2025-05-01'),
-- Patient 7
(7, 7, 'Pediatric asthma', '2010-04-01', '2025-08-01'),
-- Patient 8
(8, 8, 'Hypertensive heart disease', '2016-06-10', '2025-08-01'),
-- Patient 9
(9, 9, 'Acne', '2018-08-01', '2025-08-01'),
-- Patient 10
(10, 10, 'Shoulder impingement', '2021-09-15', '2025-08-01'),
-- Patient 11
(11, 11, 'Neurological assessment', '2022-01-20', '2025-08-01');

-- =========================================
-- Seed file: seed_lab_tests.sql
-- Inserts sample lab tests linked to medical history
-- =========================================

INSERT INTO private.lab_tests (medical_history_id, test_name, test_date, results)
VALUES
-- Patient 1: Hypertension
(1, 'Blood Pressure Monitoring', '2025-07-01', 'Average BP: 135/85 mmHg'),
(1, 'Cholesterol Panel', '2025-06-15', 'Total cholesterol: 210 mg/dL'),

-- Patient 2: Arrhythmia
(2, 'ECG', '2025-07-05', 'Mild arrhythmia detected, follow-up recommended'),
(2, 'Echocardiogram', '2025-06-20', 'Normal heart structure'),

-- Patient 3: Chronic eczema
(3, 'Skin Biopsy', '2025-06-10', 'Confirmed eczema, no malignancy'),
(3, 'Allergy Panel', '2025-05-25', 'Positive for dust mites'),

-- Patient 4: Knee osteoarthritis
(4, 'X-Ray Knee', '2025-07-12', 'Moderate joint space narrowing'),
(4, 'MRI Knee', '2025-07-15', 'Mild meniscus degeneration'),

-- Patient 5: Migraine headaches
(5, 'Neurological Exam', '2025-07-08', 'Normal'),
(5, 'MRI Brain', '2025-06-30', 'No abnormalities'),

-- Patient 6: Post-surgical recovery
(6, 'Wound Culture', '2025-03-01', 'No infection detected'),
(6, 'CBC', '2025-03-05', 'All values within normal range'),

-- Patient 7: Pediatric asthma
(7, 'Pulmonary Function Test', '2025-07-02', 'FEV1 82%, mild obstruction'),
(7, 'Allergy Test', '2025-06-15', 'Positive for pollen'),

-- Patient 8: Hypertensive heart disease
(8, 'ECG', '2025-07-03', 'Left ventricular hypertrophy noted'),
(8, 'Blood Pressure Monitoring', '2025-07-01', 'Average BP: 145/90 mmHg'),

-- Patient 9: Acne
(9, 'Hormone Panel', '2025-06-20', 'Elevated androgens'),
(9, 'Skin Swab', '2025-06-25', 'Propionibacterium acnes detected'),

-- Patient 10: Shoulder impingement
(10, 'X-Ray Shoulder', '2025-07-10', 'Mild acromioclavicular joint narrowing'),
(10, 'MRI Shoulder', '2025-07-12', 'Rotator cuff tendinopathy'),

-- Patient 11: Neurological assessment
(11, 'EEG', '2025-07-01', 'Normal brain activity'),
(11, 'MRI Brain', '2025-07-03', 'No abnormalities detected');

-- =========================================
-- Seed file: seed_medications.sql
-- Inserts sample medications
-- =========================================

INSERT INTO public.medications (medication_name, medication_type)
VALUES
('Lisinopril', 'Antihypertensive'),
('Metformin', 'Antidiabetic'),
('Albuterol', 'Bronchodilator'),
('Hydrocortisone Cream', 'Topical corticosteroid'),
('Ibuprofen', 'NSAID'),
('Triptans', 'Antimigraine'),
('Amoxicillin', 'Antibiotic'),
('Omeprazole', 'Proton Pump Inhibitor'),
('Atorvastatin', 'Statin'),
('Prednisone', 'Corticosteroid');

-- =========================================
-- Seed file: seed_medication_history.sql
-- Inserts patient medication history
-- =========================================

INSERT INTO private.medication_history (patient_id, medication_id, prescription_date, dosage, duration)
VALUES
-- Patient 1: Hypertension
(1, 1, '2025-01-10', '10 mg once daily', 'Ongoing'),
-- Patient 2: Mild arrhythmia
(2, 1, '2025-02-15', '5 mg once daily', '6 months'),
-- Patient 3: Eczema flare-up
(3, 4, '2025-03-01', 'Apply thin layer twice daily', '2 weeks'),
-- Patient 4: Knee osteoarthritis
(4, 5, '2025-04-05', '400 mg as needed', 'Ongoing'),
-- Patient 5: Migraine headaches
(5, 6, '2025-05-12', '50 mg as needed', 'Ongoing'),
-- Patient 6: Post-surgical check
(6, 7, '2025-03-10', '500 mg every 8 hours', '7 days'),
-- Patient 7: Pediatric asthma
(7, 3, '2025-06-01', '2 puffs every 4 hours as needed', 'Ongoing'),
-- Patient 8: Hypertensive heart disease
(8, 1, '2025-01-20', '20 mg once daily', 'Ongoing'),
-- Patient 9: Acne
(9, 7, '2025-06-15', '500 mg twice daily', '10 days'),
-- Patient 10: Shoulder impingement
(10, 5, '2025-07-01', '400 mg every 6 hours as needed', 'Ongoing'),
-- Patient 11: Neurological assessment
(11, 8, '2025-07-03', '20 mg once daily', 'Ongoing');

-- =========================================
-- Seed file: seed_prescriptions.sql
-- Inserts sample prescriptions for patients based on medical records
-- =========================================

INSERT INTO public.prescriptions (patient_id, record_id, medication_id, dosage, duration)
VALUES
-- Patient 1 → Hypertension → Medication 1
(1, 1, 1, '10 mg daily', '365 days'),
-- Patient 2 → Mild arrhythmia → Medication 2
(2, 2, 2, '5 mg twice daily', '180 days'),
-- Patient 3 → Eczema flare-up → Medication 3
(3, 3, 3, 'Apply twice daily', '30 days'),
-- Patient 4 → Knee osteoarthritis → Medication 4
(4, 4, 4, '200 mg daily', '90 days'),
-- Patient 5 → Migraine headaches → Medication 5
(5, 5, 5, '50 mg as needed', '60 days'),
-- Patient 6 → Post-surgical check → Medication 6
(6, 6, 6, '500 mg every 8 hours', '14 days'),
-- Patient 7 → Pediatric asthma → Medication 7
(7, 7, 7, '2 puffs every 6 hours', '90 days'),
-- Patient 8 → Hypertensive heart disease → Medication 1
(8, 8, 1, '20 mg daily', '365 days'),
-- Patient 9 → Acne → Medication 8
(9, 9, 8, 'Apply twice daily', '60 days'),
-- Patient 10 → Shoulder impingement → Medication 4
(10, 10, 4, '200 mg daily', '60 days'),
-- Patient 11 → Neurological assessment → Medication 9
(11, 11, 9, '25 mg daily', '120 days');

-- =========================================
-- Seed file: seed_referrals.sql
-- Inserts sample referrals for patients
-- =========================================

INSERT INTO public.referrals (patient_id, referring_provider_id, referred_provider_id, referral_date, reason)
VALUES
-- Patient 1 referred from provider 1 to provider 2
(1, 1, 2, '2024-01-15', 'Specialist cardiology consultation for hypertension management'),
-- Patient 2 referred from provider 2 to provider 3
(2, 2, 3, '2024-02-10', 'Dermatology evaluation for skin rash'),
-- Patient 3 referred from provider 3 to provider 4
(3, 3, 4, '2024-03-05', 'Orthopedic consultation for joint pain'),
-- Patient 4 referred from provider 4 to provider 5
(4, 4, 5, '2024-03-20', 'Neurology assessment for chronic headaches'),
-- Patient 5 referred from provider 5 to provider 6
(5, 5, 6, '2024-04-01', 'General surgery pre-op evaluation'),
-- Patient 6 referred from provider 1 to provider 3
(6, 1, 3, '2024-04-15', 'Dermatology follow-up for post-surgical scar care'),
-- Patient 7 referred from provider 2 to provider 4
(7, 2, 4, '2024-05-02', 'Orthopedic evaluation for pediatric asthma-related complications'),
-- Patient 8 referred from provider 3 to provider 5
(8, 3, 5, '2024-05-18', 'Neurology consultation for hypertension-related symptoms'),
-- Patient 9 referred from provider 4 to provider 6
(9, 4, 6, '2024-06-01', 'General surgery review for acne-related scarring'),
-- Patient 10 referred from provider 5 to provider 1
(10, 5, 1, '2024-06-12', 'Pediatrics referral for shoulder impingement management'),
-- Patient 11 referred from provider 6 to provider 2
(11, 6, 2, '2024-06-25', 'Cardiology follow-up for neurological assessment');

-- =========================================
-- Seed file: seed_surgeries.sql
-- Inserts sample surgeries linking patients, medical records, and Matthew White as the provider
-- =========================================

INSERT INTO public.surgeries (patient_id, record_id, provider_id, surgery_type, surgery_date, notes)
VALUES
-- Patient 5 had a migraine-related procedure
(5, 5, 6, 'Cranial nerve decompression', '2024-03-10', 'Procedure successful, patient to follow up in 2 weeks.'),
-- Patient 6 had post-surgical check recorded, surgery already done
(6, 6, 6, 'Appendectomy', '2024-01-25', 'No complications, patient discharged with standard care instructions.'),
-- Patient 10 had shoulder impingement
(10, 10, 6, 'Arthroscopic shoulder surgery', '2024-02-15', 'Patient tolerated procedure well, physical therapy recommended.'),
-- Patient 9 had acne-related scarring surgery
(9, 9, 6, 'Scar revision surgery', '2024-04-05', 'Healing progressing well, patient advised on skincare regimen.'),
-- Patient 11 neurological assessment required minor procedure
(11, 11, 6, 'Biopsy for neurological lesion', '2024-05-12', 'Sample sent for pathology, no immediate complications.');

-- =========================================
-- Seed file: seed_family_history.sql
-- Inserts sample family history linking patients and medical records
-- =========================================

INSERT INTO private.family_history (patient_id, record_id, condition, relationship)
VALUES
-- Patient 1
(1, 1, 'Hypertension', 'Father'),
-- Patient 2
(2, 2, 'Arrhythmia', 'Mother'),
-- Patient 3
(3, 3, 'Eczema', 'Sibling'),
-- Patient 4
(4, 4, 'Osteoarthritis', 'Grandparent'),
-- Patient 5
(5, 5, 'Migraines', 'Mother'),
-- Patient 6
(6, 6, 'Appendicitis', 'Father'),
-- Patient 7
(7, 7, 'Asthma', 'Sibling'),
-- Patient 8
(8, 8, 'Heart Disease', 'Grandparent'),
-- Patient 9
(9, 9, 'Acne', 'Sibling'),
-- Patient 10
(10, 10, 'Shoulder Injuries', 'Parent'),
-- Patient 11
(11, 11, 'Neurological Disorders', 'Grandparent');

-- =========================================
-- Seed file: seed_patient_insurance.sql
-- Inserts patient insurance records matching patients
-- =========================================

INSERT INTO public.patient_insurance (patient_id, provider_id, policy_number, effective_date, expiration_date)
VALUES
-- Patient 1 → Provider 2
(1, 2, 'POL-1001', '2022-01-01', '2027-01-01'),
-- Patient 2 → Provider 1
(2, 1, 'POL-1002', '2021-06-15', '2026-06-15'),
-- Patient 3 → Provider 3
(3, 3, 'POL-1003', '2019-03-20', '2024-03-20'),
-- Patient 4 → Provider 4
(4, 4, 'POL-1004', '2020-09-10', '2025-09-10'),
-- Patient 5 → Provider 2
(5, 2, 'POL-1005', '2021-09-12', '2026-09-12'),
-- Patient 6 → Provider 1
(6, 1, 'POL-1006', '2023-02-01', '2028-02-01'),
-- Patient 7 → Provider 4
(7, 4, 'POL-1007', '2020-05-20', '2025-05-20'),
-- Patient 8 → Provider 3
(8, 3, 'POL-1008', '2022-11-11', '2027-11-11'),
-- Patient 9 → Provider 1
(9, 1, 'POL-1009', '2021-08-08', '2026-08-08'),
-- Patient 10 → Provider 2
(10, 2, 'POL-1010', '2019-12-15', '2024-12-15'),
-- Patient 11 → Provider 4
(11, 4, 'POL-1011', '2023-03-03', '2028-03-03');

-- =========================================
-- Seed file: seed_billing.sql
-- Inserts sample billing records for patients and appointments
-- =========================================

INSERT INTO private.billing (patient_id, appointment_id, payment_status, amount, billing_date)
VALUES
-- Billing 1
(1, 1, 'fulfilled', 150.00, '2025-08-01'),
-- Billing 2
(2, 2, 'pending', 200.00, '2025-08-02'),
-- Billing 3
(3, 3, 'fulfilled', 120.50, '2025-08-03'),
-- Billing 4
(4, 4, 'unfulfilled', 180.00, '2025-08-04'),
-- Billing 5
(5, 5, 'fulfilled', 95.00, '2025-08-05'),
-- Billing 6
(6, 6, 'pending', 250.00, '2025-08-06'),
-- Billing 7
(7, 7, 'fulfilled', 130.75, '2025-08-07'),
-- Billing 8
(8, 8, 'unfulfilled', 210.00, '2025-08-08'),
-- Billing 9
(9, 9, 'fulfilled', 110.00, '2025-08-09'),
-- Billing 10
(10, 10, 'pending', 145.50, '2025-08-10'),
-- Billing 11
(11, 11, 'fulfilled', 300.00, '2025-08-11');

-- =========================================
-- Seed file: seed_payments.sql
-- Inserts sample payments linked to billing records
-- =========================================

INSERT INTO private.payments (billing_id, payment_date, amount, method)
VALUES
-- Payment 1 → billing_id 1
(1, '2025-08-02', 150.00, 'Credit Card'),
-- Payment 2 → billing_id 2
(2, '2025-08-03', 200.00, 'Cash'),
-- Payment 3 → billing_id 3
(3, '2025-08-04', 120.50, 'Credit Card'),
-- Payment 4 → billing_id 4
(4, '2025-08-05', 180.00, 'Insurance'),
-- Payment 5 → billing_id 5
(5, '2025-08-06', 95.00, 'Credit Card'),
-- Payment 6 → billing_id 6
(6, '2025-08-07', 250.00, 'Cash'),
-- Payment 7 → billing_id 7
(7, '2025-08-08', 130.75, 'Credit Card'),
-- Payment 8 → billing_id 8
(8, '2025-08-09', 210.00, 'Insurance'),
-- Payment 9 → billing_id 9
(9, '2025-08-10', 110.00, 'Credit Card'),
-- Payment 10 → billing_id 10
(10, '2025-08-11', 145.50, 'Cash'),
-- Payment 11 → billing_id 11
(11, '2025-08-12', 300.00, 'Credit Card');

-- =========================================
-- Seed file: seed_consultations_hospitalizations.sql
-- Inserts sample consultations and hospitalizations
-- =========================================

-- Consultations
INSERT INTO public.consultations (patient_id, provider_id, date_of_consultation, reason)
VALUES
-- Patient 1 with provider 2 (Cardiology)
(1, 2, '2025-08-01 10:00:00', 'Routine check-up for blood pressure'),
-- Patient 2 with provider 1 (Pediatrics)
(2, 1, '2025-08-02 11:30:00', 'Follow-up consultation for mild arrhythmia'),
-- Patient 3 with provider 3 (Dermatology)
(3, 3, '2025-08-03 09:00:00', 'Eczema flare-up assessment'),
-- Patient 4 with provider 4 (Orthopedics)
(4, 4, '2025-08-04 14:00:00', 'Knee pain evaluation'),
-- Patient 5 with provider 5 (Neurology)
(5, 5, '2025-08-05 13:00:00', 'Migraine management'),
-- Patient 6 with provider 1 (Pediatrics)
(6, 1, '2025-08-06 10:30:00', 'Post-surgical follow-up'),
-- Patient 7 with provider 2 (Cardiology)
(7, 2, '2025-08-07 15:00:00', 'Asthma review and check-up'),
-- Patient 8 with provider 5 (Neurology)
(8, 5, '2025-08-08 09:30:00', 'Hypertension management consultation'),
-- Patient 9 with provider 3 (Dermatology)
(9, 3, '2025-08-09 11:00:00', 'Acne treatment follow-up'),
-- Patient 10 with provider 4 (Orthopedics)
(10, 4, '2025-08-10 10:00:00', 'Shoulder impingement assessment'),
-- Patient 11 with provider 6 (General Surgery)
(11, 6, '2025-08-11 14:30:00', 'Neurological assessment review');

-- Hospitalizations
INSERT INTO private.hospitalizations (patient_id, admission_date, discharge_date, reason)
VALUES
-- Patient 1
(1, '2024-12-01', '2024-12-05', 'Observation for hypertension complications'),
-- Patient 2
(2, '2025-01-10', '2025-01-12', 'Short-term monitoring for arrhythmia'),
-- Patient 3
(3, '2025-02-15', '2025-02-16', 'Severe eczema flare requiring inpatient care'),
-- Patient 4
(4, '2025-03-20', '2025-03-25', 'Knee arthroscopy procedure'),
-- Patient 5
(5, '2025-04-05', '2025-04-06', 'Migraine evaluation and treatment'),
-- Patient 6
(6, '2025-05-01', '2025-05-03', 'Post-surgical recovery'),
-- Patient 7
(7, '2025-06-10', '2025-06-12', 'Asthma exacerbation monitoring'),
-- Patient 8
(8, '2025-07-05', '2025-07-07', 'Hypertension-related observation'),
-- Patient 9
(9, '2025-07-15', '2025-07-16', 'Acne treatment and skin biopsy'),
-- Patient 10
(10, '2025-08-01', '2025-08-03', 'Shoulder surgery and rehabilitation'),
-- Patient 11
(11, '2025-08-10', '2025-08-12', 'Neurological diagnostic observation');

-- =========================================
-- Seed file: seed_medical_procedures.sql
-- Inserts sample medical procedures linked to medical records
-- =========================================

INSERT INTO public.medical_procedures (record_id, procedure_name, procedure_date)
VALUES
-- Record 1: Hypertension
(1, 'Blood Pressure Monitoring', '2025-08-01'),

-- Record 2: Mild arrhythmia
(2, 'Electrocardiogram (ECG)', '2025-08-02'),

-- Record 3: Eczema flare-up
(3, 'Skin Allergy Test', '2025-08-03'),

-- Record 4: Knee osteoarthritis
(4, 'Knee X-Ray', '2025-08-04'),

-- Record 5: Migraine headaches
(5, 'Neurological Examination', '2025-08-05'),

-- Record 6: Post-surgical check
(6, 'Post-Operative Wound Inspection', '2025-08-06'),

-- Record 7: Pediatric asthma
(7, 'Pulmonary Function Test', '2025-08-07'),

-- Record 8: Hypertensive heart disease
(8, 'Cardiac Stress Test', '2025-08-08'),

-- Record 9: Acne
(9, 'Dermatology Skin Evaluation', '2025-08-09'),

-- Record 10: Shoulder impingement
(10, 'Shoulder MRI Scan', '2025-08-10'),

-- Record 11: Neurological assessment
(11, 'EEG (Electroencephalogram)', '2025-08-11');
