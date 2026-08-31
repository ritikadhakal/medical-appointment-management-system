use medicalappointment;

-- all about patients 
SELECT * FROM patient;


-- patient grouped by address or city

SELECT Address, COUNT(*) AS residents
FROM Patient
GROUP BY Address;


-- recent appointments 
SELECT p.Fullname, MAX(a.Appointment_time) AS LastAppointment
FROM Patient p
JOIN Patient_has_Appointment pa ON pa.Patient_idPatient = p.idPatient
JOIN Appointment a ON pa.Appointment_idAppointment = a.idAppointment
GROUP BY p.idPatient;


-- patients with age group 
SELECT
    CASE
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 40 THEN '18-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS Age_Group,
    COUNT(*) AS Count
FROM Patient
GROUP BY Age_Group;


-- patient how showed up in their appointment 
SELECT p.Fullname, a.Appointment_time
FROM Patient p
JOIN Patient_has_Appointment pa ON p.idPatient = pa.Patient_idPatient
JOIN Appointment a ON pa.Appointment_idAppointment = a.idAppointment
WHERE a.Showed_up = 1;

-- all about doctors
SELECT *FROM DOCTOR;

-- doctors by departments 
SELECT d.Fullname, dept.Department_name
FROM Doctor d
JOIN Department dept ON d.Department_idDepartment = dept.idDepartment;

-- number of appointments each docter have 
SELECT d.Fullname, COUNT(*) AS total_appointments
FROM Appointment a
JOIN Doctor d ON a.Doctor_idDoctor = d.idDoctor
GROUP BY d.idDoctor;


-- all about departments
SELECT * FROM department;

-- all departments 
SELECT idDepartment, Department_name
FROM Department;

-- number of doctors in each department
SELECT dept.Department_name, COUNT(d.idDoctor) AS total_doctors
FROM Department dept
LEFT JOIN Doctor d ON dept.idDepartment = d.Department_idDepartment
GROUP BY dept.idDepartment;

