-- Create a stored procedure 'insert_car' to insert new car records
CREATE PROCEDURE insert_car
-- Declare input parameters
    @registration VARCHAR(10),
    @make VARCHAR(50),
	@model VARCHAR(50),
    @date_of_manufacture DATE,
    @customer_id VARCHAR(10)
AS
BEGIN
    INSERT INTO car (registration, make, model, date_of_manufacture, customer_id)
    VALUES (@registration, @make, @model, @date_of_manufacture, @customer_id);
	-- Insert statement inserts a new record into the 'car' table using the parameters provided
END;
