-- SQL query to list total time spent servicing cars per mechanic over a 24hr period 
CREATE PROCEDURE get_mechanic_time 
    @start_date DATETIME, 
    @end_date DATETIME 
AS 
BEGIN 
    SELECT m.emp_name, SUM(CAST(ms.time_spent AS DECIMAL(5,2))) AS total_time_spent 
    FROM mechanic m 
    JOIN mechanic_service ms ON m.employee_id = ms.employee_id 
    JOIN service s ON ms.service_id = s.service_id 
    WHERE s.dropoff_date BETWEEN @start_date AND @end_date 
    GROUP BY m.emp_name; 
END; 
