-- IT Hunar Data Analyst Internship - Week 3 Assignment: 15 SQL drills on Chinook
-- Write one query under each comment.

-- 1. All albums by AC/DC
-- Join connects Album with Artist using ArtistId,
--Where filters only the artist named AC/DC
SELECT Album.Title AS AlbumTitle,Artist.Name AS ArtistName
 FROM Album 
JOIN Artist ON Album.ArtistId=Artist.ArtistId
 WHERE Artist.Name='AC/DC';

-- 2. Number of tracks per media type
-- GROUP BY makes one group per media type,
-- COUNT counts the tracks in each group.
SELECT MediaType.Name AS MediaType,count(Track.TrackId) AS TotalTracks
 FROM Track
 JOIN MediaType ON Track.MediaTypeId=MediaType.MediaTypeId 
GROUP BY MediaType.Name
 ORDER BY TotalTracks DESC;

-- 3. Longest 5 tracks in minutes (Milliseconds / 60000.0)
-- Milliseconds divided by 60000.0 converts to minutes,
-- ORDER BY DESC + LIMIT 5 gives the 5 longest.
SELECT Name AS TrackName,Milliseconds /60000.0 AS Minutes
 FROM Track
 ORDER BY Milliseconds DESC
 LIMIT 5;

-- 4. Each employee and the name of their manager (self-join on ReportsTo)
-- The Employee table is joined with itself:
-- e is the employee, m is the manager.
-- LEFT JOIN keeps the top manager too, whose manager is NULL.
SELECT e.FirstName || ' ' || e.LastName AS Employee,
m.FirstName || ' ' || m.LastName AS Manager 
FROM Employee e 
LEFT JOIN Employee m ON e.ReportsTo =m.EmployeeId;

-- 5. Invoices with Total over 15
-- WHERE filters only invoices where Total is greater than 15,
-- sorted from biggest to smallest.
SELECT InvoiceId,CustomerId,InvoiceDate,total 
FROM Invoice 
WHERE total > 15 
ORDER BY total DESC;

-- 6. Average track price per genre
-- AVG calculates the average UnitPrice for each genre group
SELECT Genre.Name AS Genre,avg(Track.UnitPrice) AS AvgPrice
 FROM Track JOIN Genre ON Track.GenreId=Genre.GenreId 
GROUP BY Genre.Name 
ORDER BY AvgPrice DESC;

-- 7. Customers with no company (Company IS NULL)
-- IS NULL checks for empty Company values.
SELECT CustomerId,FirstName,LastName,Email 
FROM Customer
 WHERE Company IS NULL;

-- 8. Tracks that appear in more than 3 playlists
-- COUNT counts playlists per track,
-- HAVING filters groups after counting .
SELECT Track.Name AS TrackName,count(PlaylistTrack.PlaylistId) AS PlaylistCount 
FROM PlaylistTrack
 JOIN Track ON PlaylistTrack.TrackId=Track.TrackId
 GROUP BY Track.TrackId,Track.Name
 HAVING count(PlaylistTrack.PlaylistId)>3 
ORDER BY PlaylistCount DESC;

-- 9. First and last invoice date
-- MIN gives the earliest date, MAX gives the latest date.
SELECT min(InvoiceDate) AS FirstInvoiceDate,max(InvoiceDate) AS LastInvoiceDate
 FROM Invoice;

-- 10. Number of invoices per year
-- strftime('%Y', ...) extracts only the year from the date,
-- then GROUP BY counts invoices for each year.
SELECT strftime('%Y',InvoiceDate) AS Year,count(*) AS TotalInvoices 
FROM Invoice
 GROUP BY Year
 ORDER BY Year;

-- 11. Number of customers per support rep
-- Customer.SupportRepId connects each customer to an employee,
-- COUNT gives total customers handled by each rep.
SELECT Employee.FirstName || ' '|| Employee.LastName AS SupportRep,count(Customer.CustomerId) AS TotalCustomers 
FROM Employee
 JOIN Customer ON Customer.SupportRepId=Employee.EmployeeId
 GROUP BY Employee.EmployeeId
 ORDER BY TotalCustomers DESC;

-- 12. Tracks with no composer
-- IS NULL finds tracks where Composer is empty.
SELECT TrackId,Name AS TrackName 
FROM Track
 WHERE Composer IS NULL;

-- 13. Artists with more than 5 albums
-- COUNT counts albums per artist,
-- HAVING keeps only artists with count greater than 5.
SELECT Artist.Name AS ArtistName,count(Album.AlbumId) AS TotalAlbums 
FROM Artist
 JOIN Album ON Album.ArtistId=Artist.ArtistId 
GROUP BY Artist.ArtistId,Artist.Name
 HAVING Count(Album.AlbumId)>5
 ORDER BY TotalAlbums DESC;

-- 14. Average invoice total by billing country
-- GROUP BY BillingCountry, AVG finds average Total per country.
SELECT BillingCountry,AVG(Total) AS AvgInvoiceTotal
 FROM Invoice
 GROUP BY BillingCountry
 ORDER BY AvgInvoiceTotal DESC;

-- 15. The 3 most common billing cities
-- COUNT invoices per city, sort descending,
-- LIMIT 3 keeps only the top 3 cities.
SELECT BillingCity,count(*) AS TotalInvoices
 FROM Invoice
 GROUP BY BillingCity
 ORDER BY TotalInvoices DESC 
LIMIT 3;
