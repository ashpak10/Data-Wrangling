-- Template
--SELECT ? FROM ? WHERE ? group by? HAVING ? order by ? LIMIT ? OFFSET
-- add or in is NULL
-- case when then END

-- solve the problem by applying correct template
SELECT ArtistId FROM albums group by ArtistId HAVING count(albumid)>4;

-- second problem 
SELECT ArtistId, name FROM artists WHERE ArtistId in (SELECT ArtistId FROM albums group by ArtistId HAVING count (AlbumId) > 4);

SELECT * FROM albums INNER JOIN artists on albums.ArtistId = artists.ArtistId LIMIT 5;

--inner join template look at database structure and each table to connect the two keys (foriegn and primary)
select c.CustomerId, c.FirstName, c.LastName, e.EmployeeId, e.FirstName, e.LastName from customers as c inner join employees as e on c.SupportRepId=e.EmployeeId;

SELECT playlists.name, playlist_track.PlaylistId
FROM playlists
INNER JOIN playlist_track ON playlists.PlaylistId = playlist_track.PlaylistId
GROUP BY playlist_track.PlaylistId
HAVING COUNT(TrackId) < 50;