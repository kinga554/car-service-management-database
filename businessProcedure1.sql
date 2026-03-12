-- SQL query to insert a new service booking without specifying mechanics 
CREATE PROCEDURE insert_service_booking 
    @service_id VARCHAR(10), 
    @registration VARCHAR(10), 
    @dropoff_date DATE, 
    @dropoff_time TIME, 
    @work_required VARCHAR(MAX), 
    @mileage INT, 
    @next_service DATE 
AS 
BEGIN 
    INSERT INTO service (service_id, dropoff_date, dropoff_time, work_required, mileage, next_service, registration) 
    VALUES (@service_id, @dropoff_date, @dropoff_time, @work_required, @mileage, @next_service, @registration); 
END; 
