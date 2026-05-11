CREATE VIEW PublicSchedule AS
SELECT d.LastName, a.AppointmentDate, a.Status
FROM Doctors d
JOIN Appointments a ON d.DoctorID = a.DoctorID;