-- 1. Convert all patient names to uppercase.
use hospital;
select upper(name) as name_upper from patients;
-- 2. Find the length of each staff member's name.
select staff_name, length(staff_name) as name_length
from staff;
-- 3. Concatenate staff_id and staff_name with a hyphen separator.
SELECT
    CONCAT(staff_id, '-', staff_name) AS FullStaffInfo
FROM
    Staff;

-- ### Daily Challenge:

-- **Question:** Create a patient summary that shows patient_id,
--  full name in uppercase, service in lowercase, age category (if age >= 65 then 'Senior', 
--  if age >= 18 then 'Adult', else 'Minor'), and name length. Only show patients whose name 
--  length is greater than 10 characters.
SELECT
     name,
    UPPER(name) AS full_name_upper,
    LOWER(service) AS service_lower,
    CASE
        WHEN age >= 65 THEN 'Senior'
        WHEN age >= 18 THEN 'Adult'
        ELSE 'Minor'
    END AS age_category,
    LENGTH(name) AS name_length
FROM
    Patients 
HAVING
    name_length > 10;