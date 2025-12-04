--Write an SQL query which extracts the year and month of each patent in the format "2003-06" (i.e., Year-Month) 
--and returns the formatted values of all patents as a column named "Year-Month".
SELECT strftime ("%Y-%m", date) as "Year-Month" FROM patents;

-- By using CASE with other associated expressions such as WHEN, THEN, ELSE, and END, assign one of the three values below for each organization name and create a new
--column named "Category" having all assigned values. a. b. "Individual": If organization name is NULL "University": If organization name contains "university" c. "Others": Otherwise
SELECT OrganizationName, CASE WHEN OrganizationName is NULL THEN "Individual" WHEN lower(OrganizationName) like "%university%" THEN "university" ELSE "Others" END as Category FROM assignees;

-- Write an SQL query which counts the number of patent IDs by AI Category ID. Return a table containing AI Category ID and its associated number of patent IDs.
SELECT pa.AiCategoryId, COUNT(pa.PatentId) AS PatentCount FROM patents_ai pa JOIN patents p ON pa.PatentId = p.PatentId GROUP BY pa.AiCategoryId;

--Write an SQL query which returns the number of patent IDs by AI Category ID for patents of which assignee’s organization name is "Microsoft Corporation".
SELECT pa.AiCategoryId, COUNT(p.PatentId) AS PatentCount FROM patents p JOIN patents_ai pa ON p.PatentId = pa.PatentId JOIN patents_assignees pas 
ON p.PatentId = pas.PatentId JOIN assignees a ON pas.AssigneeId = a.AssigneeId WHERE a.OrganizationName = "Microsoft Corporation" GROUP BY pa.AiCategoryId;

--Write an SQL query which returns a table containing AssigneeId, OrganizationName, and the number of patents for the assignees having more than 50 patents.
SELECT a.AssigneeId, a.OrganizationName, COUNT(p.PatentId) AS PatentCount FROM assignees a JOIN patents_assignees pa ON a.AssigneeId = pa.AssigneeId 
JOIN patents p ON pa.PatentId = p.PatentId GROUP BY a.AssigneeId, a.OrganizationName HAVING COUNT(p.PatentID) > 50;