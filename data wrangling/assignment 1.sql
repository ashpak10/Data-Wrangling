--Write an SQLite query which returns a table containing PatentId and Title from the ‘patents’ table of which Date is “2023-12-26”.
SELECT PatentId, Title FROM patents WHERE date = "2023-12-26";

-- Write an SQLite query which returns all columns of the ‘patents’ and sorts the ‘patents’ table by Title in descending order and returns the first 5 rows.
SELECT * FROM patents ORDER BY Title DESC LIMIT 5;

-- Write an SQLite query which returns all columns of the ‘patents’ table for the patents of which PatentId is between 8,000,000 and 8,500,000.
SELECT * FROM patents WHERE PatentId BETWEEN 8000000 AND 8500000;

-- Write an SQLite query which returns AssigneeId of the assignees whose OrganizationName is null.
SELECT AssigneeId FROM assignees WHERE OrganizationName is NULL;

-- Write an SQLite query which returns a table containing PatentId and Title of the patents of which title contains “speech recognition”.
SELECT PatentId, Title FROM Patents WHERE Title LIKE '%speech recognition%';

-- Write an SQLite query which returns a table containing PatentId and Title of the patents of which AI category is “Vision”.
SELECT p.PatentId, p.Title FROM patents p INNER JOIN patents_ai pa ON p.PatentId = pa.PatentId INNER JOIN ai_categories ac ON pa.AiCategoryId = ac.AiCategoryId 
WHERE ac.AiCategoryName = 'Vision';