-- Create a trigger named 'trg_preventMechanicDeletion' to ensure that a mechanic can't be deleted if they have assigned services
CREATE TRIGGER trg_preventMechanicDeletion
ON mechanic -- Trigger works on the 'mechanic' table
INSTEAD OF DELETE -- Trigger fires instead of DELETE operation
AS
BEGIN-
-- Check if the mechanic being deleted has any assigned services
    IF EXISTS (SELECT 1 FROM mechanic_service WHERE employee_id IN (SELECT employee_id FROM deleted))
    BEGIN
        PRINT 'Cannot delete mechanic. They have assigned services.'; -- If the mechanic has assigned services, print an error message
    END
    ELSE
    BEGIN
-- If the mechanic does not have any services assigned, proceed with the deletion
        DELETE FROM mechanic
        WHERE employee_id IN (SELECT employee_id FROM deleted);
    END
END;
