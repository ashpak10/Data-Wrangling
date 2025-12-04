-- Start with subquery first 
SELECT * FROM  tracks  WHERE name like "%ab%";

--Finish the complete query; nested SQL statement
SELECT * FROM invoice_items WHERE TrackId in (SELECT TrackId FROM  tracks  WHERE name like "%ab%"); 

-- Subquery first 
SELECT * FROM playlists WHERE name like "%music%";
-- finish the complete query 
SELECT * FROM playlist_track WHERE PlaylistId in (SELECT PlaylistId FROM playlists WHERE name like "%music%");

-- upper and lower functions
SELECT name, upper (name) as Allcaps_name, lower (name) as Lowercase_name FROM tracks order by Allcaps_name DESC; 

--length 
SELECT name, length(name) FROM tracks order by length(name) DESC;
select name, length(name) as Length_name from tracks order by Length_name desc;

--strftime function
SELECT InvoiceDate, strftime("%Y",InvoiceDate) as invoice_year FROM invoices where invoice_year = "2012";
-- for month, capital M - minute,  lowercase m - month
SELECT InvoiceDate, strftime("%m",InvoiceDate) as invoice_month FROM invoices;

SELECT strftime("%m/%d/%Y", InvoiceDate) as Short_Date FROM invoices;

SELECT * FROM invoices WHERE (strftime("%m", InvoiceDate) = "06") order by total DESC;  

-- group by and having 
SELECT TrackId, AlbumId FROM tracks;
SELECT count(TrackId) as num_tracks, AlbumId FROM tracks group by AlbumId HAVING num_tracks > 5 order by num_tracks DESC LIMIT 5 OFFSET 10;
