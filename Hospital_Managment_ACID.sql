BEGIN TRANSACTION;
    -- Записваме прегледа
    INSERT INTO MedicalRecords (PatientID, DoctorID, Diagnosis, Treatment)
    VALUES (1, 10, 'Хипертония', 'ACE инхибитори');

    -- Обновяваме статуса на часа
    UPDATE Appointments SET Status = 'Completed' 
    WHERE AppointmentID = 5;
COMMIT; -- Прилага промените перманентно