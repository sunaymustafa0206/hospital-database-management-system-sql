CREATE PROCEDURE ScheduleAppointment
    @PID INT,
    @DID INT,
    @Date DATETIME
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Appointments WHERE DoctorID = @DID AND AppointmentDate = @Date)
    BEGIN
        RAISERROR('Лекарят вече има час в този интервал.', 16, 1);
    END
    ELSE
    BEGIN
        INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status)
        VALUES (@PID, @DID, @Date, 'Scheduled');
    END
END;