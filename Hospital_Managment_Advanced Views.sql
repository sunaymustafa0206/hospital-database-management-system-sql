CREATE VIEW PatientMedicalHistory AS
SELECT 
    p.FirstName + ' ' + p.LastName AS PatientName,
    d.LastName AS TreatingDoctor,
    mr.Diagnosis,
    mr.Treatment,
    mr.RecordDate
FROM Patients p
JOIN MedicalRecords mr ON p.PatientID = mr.PatientID
JOIN Doctors d ON mr.DoctorID = d.DoctorID;