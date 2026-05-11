CREATE PROCEDURE RegisterPatient
    @FName VARCHAR(50),
    @LName VARCHAR(50),
    @DOB DATE,
    @Gender CHAR(1),
    @Phone VARCHAR(15)
AS
BEGIN
    INSERT INTO Patients (FirstName, LastName, DateOfBirth, Gender, Phone)
    VALUES (@FName, @LName, @DOB, @Gender, @Phone);
    
    PRINT 'Пациентът е регистриран успешно.';
END;