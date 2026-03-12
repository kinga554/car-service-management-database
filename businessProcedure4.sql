-- SQL Query to list customers with cars requiring a service in a given date range 
CREATE PROCEDURE get_customers_with_service_in_range 
    @start_date DATE, 
    @end_date DATE 
AS 
BEGIN 
    SELECT c.cust_name, c.cust_email, car.make, car.registration, s.next_service 
    FROM customer c 
    JOIN car car ON c.customer_id = car.customer_id 
    JOIN service s ON car.registration = s.registration 
    WHERE s.next_service BETWEEN @start_date AND @end_date; 
END; 
