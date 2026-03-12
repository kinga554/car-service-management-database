-- Create a stored procedure 'insert_customer' to insert new customer records
CREATE PROCEDURE insert_customer
-- Declare input parameters
	@customer_id VARCHAR(10),
	@cust_name VARCHAR(100),
	@cust_email VARCHAR(150),
	@cust_phoneno VARCHAR(15)
AS
BEGIN
	INSERT INTO customer (customer_id, cust_name, cust_email, cust_phoneno)
	VALUES (@customer_id, @cust_name, @cust_email, @cust_phoneno);
-- Insert statement inserts a new record into the 'customer' table using the parameters provided
END;