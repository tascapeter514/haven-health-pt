-- Drop all tables in reverse dependency order

-- Private schema tables
DROP TABLE IF EXISTS private.lab_tests CASCADE;
DROP TABLE IF EXISTS private.medication_history CASCADE;
DROP TABLE IF EXISTS private.family_history CASCADE;
DROP TABLE IF EXISTS private.hospitalizations CASCADE;
DROP TABLE IF EXISTS private.medical_history CASCADE;
DROP TABLE IF EXISTS private.payments CASCADE;
DROP TABLE IF EXISTS private.billing CASCADE;

-- Public schema tables
DROP TABLE IF EXISTS public.medical_visit CASCADE;
DROP TABLE IF EXISTS public.appointment_booking CASCADE;
DROP TABLE IF EXISTS public.address CASCADE;
DROP TABLE IF EXISTS public.contact CASCADE;
DROP TABLE IF EXISTS public.person CASCADE;
DROP TABLE IF EXISTS public.provider_schedules CASCADE;
DROP TABLE IF EXISTS public.medical_procedures CASCADE;
DROP TABLE IF EXISTS public.surgeries CASCADE;
DROP TABLE IF EXISTS public.referrals CASCADE;
DROP TABLE IF EXISTS public.prescriptions CASCADE;
DROP TABLE IF EXISTS public.consultations CASCADE;
DROP TABLE IF EXISTS public.medications CASCADE;
DROP TABLE IF EXISTS public.medical_records CASCADE;
DROP TABLE IF EXISTS public.appointments CASCADE;
DROP TABLE IF EXISTS public.providers CASCADE;
DROP TABLE IF EXISTS public.patient_insurance CASCADE;
DROP TABLE IF EXISTS public.insurance_providers CASCADE;
DROP TABLE IF EXISTS public.patients CASCADE;

-- Drop all types (in any order, but after tables)
DROP TYPE IF EXISTS full_name_type CASCADE;
DROP TYPE IF EXISTS address_type CASCADE;
DROP TYPE IF EXISTS emergency_contact_type CASCADE;
DROP TYPE IF EXISTS gender_type CASCADE;
DROP TYPE IF EXISTS appointment_status_type CASCADE;
DROP TYPE IF EXISTS payment_status_type CASCADE;
DROP TYPE IF EXISTS public.contact_type;
DROP TYPE IF EXISTS public.user_role;

CREATE SCHEMA IF NOT EXISTS private;

CREATE TYPE full_name_type AS (
  first_name varchar(255),
  middle_name varchar(255),
  last_name varchar(255)
);

CREATE TYPE address_type AS (
  streetA varchar(255),
  streetB varchar(255),
  city varchar(255),
  state_abbreviation char(2),
  zip_code varchar(10)
);

CREATE TYPE emergency_contact_type AS (
  first_name varchar(255),
  last_name varchar(255),
  phone varchar(15)
);

CREATE TABLE public.insurance_providers (
  id integer generated always as identity primary key,
  provider_name varchar(100) not null,
  phone_number varchar(20) not null,
  address address_type not null
  
);

CREATE TYPE gender_type AS ENUM('Male', 'Female', 'Other');

CREATE TABLE public.patients (
  id integer generated always as identity primary key,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name full_name_type not null,
  address address_type not null,
  emergency_contact emergency_contact_type not null,
  date_of_birth date not null,
  age integer,
  gender gender_type not null,
  insurance_info text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Trigger function to calculate age

CREATE OR REPLACE FUNCTION public.update_age()
RETURNS trigger AS
$$
BEGIN
  NEW.age := DATE_PART('year', AGE(NEW.date_of_birth));
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger that runs before insert or update on patients
CREATE TRIGGER set_age
BEFORE INSERT OR UPDATE OF date_of_birth
ON public.patients
FOR EACH ROW
EXECUTE FUNCTION public.update_age();


CREATE TABLE public.patient_insurance (
  id integer generated always as identity primary key,
  patient_id integer not null,
  provider_id integer not null,
  policy_number varchar(50),
  effective_date date not null,
  expiration_date date not null,
  CONSTRAINT patient_insurance_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT patient_insurance_provider_key FOREIGN KEY(provider_id) REFERENCES insurance_providers(id) ON DELETE CASCADE
);

CREATE TABLE public.providers (
  id integer generated always as identity primary key,
  user_id uuid,
  full_name full_name_type not null,
  specialization varchar(255) not null,
  schedule text,
  CONSTRAINT providers_user_key FOREIGN KEY(user_id) REFERENCES auth.users(id) ON DELETE CASCADE
);

CREATE TYPE appointment_status_type as enum (
  'active',
  'cancelled',
  'rescheduled',
  'completed'
);


CREATE TABLE public.appointments (
  id integer generated always as identity primary key,
  patient_id integer not null,
  provider_id integer not null,
  appointment_date timestamptz not null,
  appointment_status appointment_status_type not null,
  reason_for_visit text not null,
  start_time timestamptz default now(),
  end_time timestamptz default now(),
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  CONSTRAINT appointments_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT appointments_provider_key FOREIGN KEY(provider_id) REFERENCES providers(id) ON DELETE CASCADE
);

CREATE INDEX appointments_patient_index ON public.appointments(patient_id);
CREATE INDEX appointments_provider_index on public.appointments(provider_id);

CREATE TABLE public.medical_records (
  id integer generated always as identity primary key,
  patient_id integer not null,
  appointment_id integer not null,
  diagnosis varchar(255) not null,
  treatment varchar(255) not null,
  notes text not null,
  CONSTRAINT records_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT records_appointment_key FOREIGN KEY (appointment_id) REFERENCES appointments(id) ON DELETE CASCADE
);

CREATE INDEX records_patient_index ON public.medical_records(patient_id);
CREATE INDEX records_appointment_index on public.medical_records(appointment_id);


CREATE TYPE payment_status_type as enum (
  'pending',
  'fulfilled',
  'unfulfilled'
);

CREATE TABLE private.billing (
  id integer generated always as identity primary key,
  patient_id integer not null,
  appointment_id integer not null,
  payment_status payment_status_type not null,
  amount decimal(10, 2) not null,
  billing_date date not null,
  CONSTRAINT billing_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT billing_appointment_key FOREIGN KEY(appointment_id) REFERENCES appointments(id) ON DELETE CASCADE
);

CREATE INDEX billing_patient_index ON private.billing(patient_id);
CREATE INDEX billing_appointment_index on private.billing(appointment_id);

CREATE TABLE private.payments (
  id integer generated always as identity primary key,
  billing_id integer not null,
  payment_date date not null,
  amount decimal(10, 2) not null,
  method varchar(50) not null,
  CONSTRAINT payments_billing_key FOREIGN KEY(billing_id) references private.billing(id) ON DELETE CASCADE
);

CREATE INDEX payments_billing_index ON private.payments(billing_id);


CREATE TABLE private.medical_history (
  id integer generated always as identity primary key,
  patient_id integer not null,
  record_id integer not null,
  condition varchar(255) not null,
  starting_date date not null,
  end_date date not null,
  CONSTRAINT med_history_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT med_history_record_key FOREIGN KEY(record_id) REFERENCES medical_records(id) ON DELETE CASCADE
);

CREATE TABLE private.lab_tests (
  id integer generated always as identity primary key,
  medical_history_id integer not null,
  test_name varchar(255) not null,
  test_date date not null,
  results text not null,
  CONSTRAINT lab_medical_history_key FOREIGN KEY(medical_history_id) REFERENCES private.medical_history(id) ON DELETE CASCADE
);

CREATE TABLE public.medications (
  id integer generated always as identity primary key,
  medication_name varchar(255) unique not null,
  medication_type varchar(100) not null
);

CREATE TABLE private.medication_history (
  id integer generated always as identity primary key,
  patient_id integer not null,
  medication_id integer not null,
  prescription_date date not null,
  dosage varchar(100) not null,
  duration varchar(50) not null,
  CONSTRAINT medication_history_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT medication_history_medication_key FOREIGN KEY(medication_id) REFERENCES medications(id) ON DELETE CASCADE
);

CREATE TABLE public.consultations (
  id integer generated always as identity primary key,
  patient_id integer not null,
  provider_id integer not null,
  date_of_consultation timestamptz not null,
  reason text not null,
  CONSTRAINT consultations_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT consultations_provider_key FOREIGN KEY(provider_id) REFERENCES providers(id) ON DELETE CASCADE
);

CREATE TABLE private.hospitalizations (
  id integer generated always as identity primary key,
  patient_id integer not null,
  admission_date date not null,
  discharge_date date not null,
  reason text not null,
  CONSTRAINT hospitalizations_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE
);



CREATE TABLE public.prescriptions (
  id integer generated always as identity primary key,
  patient_id integer not null,
  record_id integer not null,
  medication_id integer not null,
  dosage varchar(100) not null,
  duration interval not null,
  CONSTRAINT prescriptions_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT prescriptions_record_key FOREIGN KEY(record_id) REFERENCES medical_records(id) ON DELETE CASCADE,
  CONSTRAINT prescriptions_medication_key FOREIGN KEY(medication_id) REFERENCES medications(id) ON DELETE CASCADE
);

CREATE INDEX prescriptions_patient_index ON public.prescriptions(patient_id);
CREATE INDEX prescriptions_record_index ON public.prescriptions(record_id);
CREATE INDEX prescriptions_medication_index ON public.prescriptions(medication_id);

CREATE TABLE public.referrals (
  id integer generated always as identity primary key,
  patient_id integer not null,
  referring_provider_id integer not null,
  referred_provider_id integer not null,
  referral_date date not null,
  reason text not null,
  CONSTRAINT referrals_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT referrals_referring_provider_key FOREIGN KEY(referring_provider_id) REFERENCES providers(id) ON DELETE CASCADE,
  CONSTRAINT referrals_referred_provider_key FOREIGN KEY(referred_provider_id) REFERENCES providers(id) ON DELETE CASCADE
);

CREATE INDEX referrals_patient_index ON public.referrals(patient_id);
CREATE INDEX referrals_referring_provider_index ON public.referrals(referring_provider_id);
CREATE INDEX referrals_referred_provider_index ON public.referrals(referred_provider_id);

CREATE TABLE public.surgeries (
  id integer generated always as identity primary key,
  patient_id integer not null,
  record_id integer not null,
  provider_id integer not null,
  surgery_type varchar(255) not null,
  surgery_date date not null,
  notes text not null,
  CONSTRAINT surgeries_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT surgeries_record_key FOREIGN KEY(record_id) REFERENCES medical_records(id) ON DELETE CASCADE,
  CONSTRAINT surgeries_provider_key FOREIGN KEY(provider_id) REFERENCES providers(id) ON DELETE CASCADE
);

CREATE TABLE private.family_history (
  id integer generated always as identity primary key,
  patient_id integer not null,
  record_id integer not null,
  condition text not null,
  relationship varchar(50) not null,
  CONSTRAINT fam_history_patient_key FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  CONSTRAINT fam_history_record_key FOREIGN KEY(record_id) REFERENCES medical_records(id) ON DELETE CASCADE
);

CREATE TABLE public.provider_schedules (
  id integer generated always as identity primary key,
  provider_id integer not null,
  day_of_week varchar(10) not null,
  start_time time not null,
  end_time time not null,
  CONSTRAINT schedules_provider_key FOREIGN KEY(provider_id) REFERENCES providers(id) ON DELETE CASCADE
);

CREATE TABLE public.medical_procedures (
  id integer generated always as identity primary key,
  record_id integer not null,
  procedure_name varchar(255) not null,
  procedure_date date not null,
  CONSTRAINT procedure_record_key FOREIGN KEY(record_id) REFERENCES medical_records(id) ON DELETE CASCADE
);

