--Transaction using COMMIT
/*BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 5000
WHERE EmployeeID = 1;

COMMIT TRANSACTION;

SELECT *
FROM Employees
WHERE EmployeeID = 1;


-- Transaction using ROLLBACK
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 10000
WHERE EmployeeID = 1;

ROLLBACK TRANSACTION;

SELECT *
FROM Employees
WHERE EmployeeID = 1;


--Transaction with Error Handling
BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE Employees
    SET Salary = Salary + 5000
    WHERE EmployeeID = 1;

    -- If everything is successful
    COMMIT TRANSACTION;

    PRINT 'Transaction committed successfully.';

END TRY

BEGIN CATCH

    ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back.';
    PRINT ERROR_MESSAGE();

END CATCH;
*/