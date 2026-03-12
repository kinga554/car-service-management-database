-- SQL Query to make a mechanic unavailable and list services during their unavailability 
CREATE PROCEDURE make_mechanic_unavailable 
    @employee_id VARCHAR(10), 
    @start_date DATETIME, 
    @end_date DATETIME 
AS 
BEGIN 
    -- Mark mechanic as unavailable 
    INSERT INTO unavailable_mechanic (employee_id, start_date, end_date) 
    VALUES (@employee_id, @start_date, @end_date); 
 
    -- Retrieve services they may be involved in during their unavailability 
    SELECT s.service_id, s.dropoff_date, s.registration, m.emp_name 
    FROM service s 
    JOIN mechanic_service ms ON s.service_id = ms.service_id 
    JOIN mechanic m ON ms.employee_id = m.employee_id 
    WHERE m.employee_id = @employee_id 
      AND s.dropoff_date BETWEEN @start_date AND @end_date; 
END; 
