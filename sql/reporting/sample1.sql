-- ============================================
-- Author: Andrew Chaphiv
-- Purpose: Pull the patient data for a specialized population
-- Description: This is code that was used to generate a report in production. It is a sample of some of the work that I have done in SQL. 
-- It is not meant to be functional, but rather a sample of some of the code that I have written. I have anonymized any filters and tables but the
-- structure and comments are the same. Dialect of SQL is T-SQL.
-- ============================================

-- 1. Pull initial patient data for patients; 
SELECT 
    pt.patient_id,
    pt.first_name,
    pt.last_name,
    pt.date_of_birth
FROM [dbo].[patient_table] pt
INNER JOIN [dbo].[location_table] lt ON pt.location_id = lt.location_id AND lt.location_name 
WHERE 