SELECT * FROM customers;
--select only the first name and customer ID from the TABLE
SELECT FirstName, CustomerId from customers;
-- try this
select customerid, firstname from customers;
--find albumID and title from albums
SELECT AlbumId, Title from albums;
--find name and genreid from genres
select name, GenreId from genres;
--find name and composer from tracks
SELECT name, Composer from tracks;
-- find customers from canada
select FirstName, Country from customers WHERE Country = "Canada";
--find customerid, country, SupportRepId for customers (in canada) and (supportrepid is 3)
--multiple conditions
SELECT CustomerId, Country, SupportRepId FROM customers WHERE (Country = "Canada") AND (SupportRepId = 3);
--exercise 1; * is for all information
SELECT * FROM tracks WHERE (MediaTypeId = 5) AND (GenreId = 2);
-- the OR logic
SELECT CustomerId,SupportRepId FROM customers WHERE (SupportRepId=3) or	(SupportRepId=4);
--another way of doing the same thing
SELECT CustomerId, SupportRepId FROM customers WHERE SupportRepId in (3,4,5);
-- graded excersie
SELECT DISTINCT BillingCountry from invoices;

SELECT InvoiceId, CustomerId,  total FROM invoices where BillingCountry = "Chile" or BillingCountry = "Brazil" or BillingCountry = "Argentina";
