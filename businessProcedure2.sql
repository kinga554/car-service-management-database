-- SQL Query to find mechanics who have worked on the same car previously, and count jobs on drop-off day 
CREATE PROCEDURE get_mechanics_for_car 
    @registration VARCHAR(10), 
    @dropoff_date DATE 
AS 
BEGIN 
    SELECT m.emp_name, COUNT(ms.service_id) AS jobs_today 
    FROM mechanic m 
    JOIN mechanic_service ms ON m.employee_id = ms.employee_id 
    JOIN service s ON ms.service_id = s.service_id 
    WHERE s.registration = @registration 
      AND s.dropoff_date = @dropoff_date 
    GROUP BY m.emp_name 
    HAVING COUNT(ms.service_id) > 0; 
END; 
