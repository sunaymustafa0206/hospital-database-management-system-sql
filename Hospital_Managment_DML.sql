SELECT 
    p.FirstName + ' ' + p.LastName AS PatientName, 
    d.LastName AS DoctorName, 
    a.AppointmentDate, 
    dep.DeptName
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
JOIN Departments dep ON d.DeptID = dep.DepartmentID
WHERE CAST(a.AppointmentDate AS DATE) = CAST(GETDATE() AS DATE);