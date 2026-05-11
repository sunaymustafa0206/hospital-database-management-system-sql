-- Търсене на потенциално дублирани пациенти по име и телефон
SELECT FirstName, LastName, Phone, COUNT(*)
FROM Patients
GROUP BY FirstName, LastName, Phone
HAVING COUNT(*) > 1;