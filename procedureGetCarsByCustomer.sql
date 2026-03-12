-- Create a stored procedure 'get_all_cars_by_customer' to see a list of all cars belonging to a certain custoemr
CREATE PROCEDURE get_all_cars_by_customer
-- Declare input parameter
    @customer_id VARCHAR(10)
AS
BEGIN
    SELECT registration, make, model, date_of_manufacture
    FROM car
    WHERE customer_id = @customer_id;
-- Select statement retrieves all car details belonging to a certain customer
END;
