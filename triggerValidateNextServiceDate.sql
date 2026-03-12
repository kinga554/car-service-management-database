-- Create a trigger named 'trg_validateNextServiceDate' to ensure that a 'next-service' date cannot be set in the past
CREATE TRIGGER trg_validateNextServiceDate
ON service -- Trigger works on the 'service' table
AFTER INSERT, UPDATE -- Trigger fires after INSERT or UPDATE queries are executed
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE next_service < GETDATE()) -- Check if any inserted rows contain a 'next_service' date that is less than the current date
    BEGIN
        PRINT 'Next service date cannot be set to a past date.'; -- If a row has a 'next_service' date set in the past, an error message is printed
        ROLLBACK TRANSACTION; -- Rollback the transaction to prevent the insertion or update from being committed
    END
-- The trigger ensures that no service record can have a 'next_service' date set to a past date.
-- If such a date is detected, the transaction will be rolled back, and the operation is cancelled.
END;
