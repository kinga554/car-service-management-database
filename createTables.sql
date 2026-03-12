-- Ensure that tables are being created within the 'cw2' database
USE cw2;
GO

-- Create the 'customer' table which stores customer details
CREATE TABLE customer
(
    customer_id VARCHAR(10) PRIMARY KEY, -- 'customer_id' uniquely identifies each record and is defined as a string of up to 10 characters
    cust_name VARCHAR(100) NOT NULL, 
    cust_email VARCHAR(150),
    cust_phoneno VARCHAR(15) 
);

-- Create the 'car' table which stores car details
CREATE TABLE car 
( 
    registration VARCHAR(10) PRIMARY KEY, -- 'registration' uniquely identifies each record and must be a string of up to 10 characters
    make VARCHAR(50),
    model VARCHAR(50),
    date_of_manufacture DATE, 
    customer_id VARCHAR(10), -- foreign key linking the car to the customer who owns it
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE -- constraint: if the customer is deleted, their car is also deleted
);

-- Create the 'service' table which stores service details
CREATE TABLE service 
(  
    service_id VARCHAR(10) PRIMARY KEY, -- 'service_id' uniquely identifies each record and must be a string of up to 10 characters
    dropoff_date DATE NOT NULL DEFAULT CONVERT(DATE, GETDATE()), -- default value is set to the current date
	dropoff_time TIME NOT NULL DEFAULT CONVERT(TIME, GETDATE()), -- default value is set to the current time
    work_required VARCHAR(MAX) NOT NULL, 
    mileage INT NOT NULL, 
    next_service DATE,  
    registration VARCHAR(10), -- foreign key linking the service to the car that will be serviced
    FOREIGN KEY (registration) REFERENCES car(registration) ON DELETE CASCADE  -- constraint: if the car is deleted, the service is also deleted
);

-- Create the 'mechanic' table which stores mechanic details
CREATE TABLE mechanic 
( 
    employee_id VARCHAR(10) PRIMARY KEY,  -- 'employee_id' uniquely identifies each record and must be a string of up to 10 characters
    emp_name VARCHAR(100) NOT NULL,  
    emp_phone VARCHAR(15),  
    grade VARCHAR(20)  
);

-- Create the 'mechanic_service' table which stores details about which mechanic(s) worked on a service
CREATE TABLE mechanic_service 
( 
    employee_id VARCHAR(10), --foreign key linking to the mechanic
    service_id VARCHAR(10), -- foreign key linking to the service 
    time_spent VARCHAR(10),  
    PRIMARY KEY (employee_id, service_id),
    FOREIGN KEY (employee_id) REFERENCES mechanic(employee_id), -- foreign key constraint ensures valid references to the mechanic table
    FOREIGN KEY (service_id) REFERENCES service(service_id) -- foreign key constraint ensures valid references to the service table
);

-- Create the 'unavailable_mechanic' table which stores details about the mechanics' unavailability
CREATE TABLE unavailable_mechanic 
( 
    employee_id VARCHAR(10) NOT NULL,  -- foreign key linking to the mechanic
    start_date DATETIME NOT NULL,  -- start date and time when the mechanic becomes unavailable
    end_date DATETIME NOT NULL,  --end time and date of the mechanic's unavailability
    FOREIGN KEY (employee_id) REFERENCES mechanic(employee_id) -- foreign key constraint ensures valid references to the mechanic table
);




