CREATE VIEW View_Album_Artist AS
SELECT al.AlbumId, al.Title, ar.Name
FROM `Album` al
JOIN `Artist` ar ON ar.ArtistId = al.ArtistId;

SELECT * FROM View_Album_Artist;
DROP VIEW View_Album_Artist;

CREATE VIEW View_Customer_Spending AS 
SELECT c.CustomerId, c.FirstName, c.LastName, c.Email, i.Total 
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId;

SELECT * FROM View_Customer_Spending;
DROP VIEW IF EXISTS View_Customer_Spending;

CREATE INDEX idx_Employee_LastName ON Employee (LastName);
EXPLAIN 
SELECT * 
FROM Employee
WHERE LastName = 'King';
DROP INDEX  idx_Employee_LastName ON Employee ;

DELIMITER $$
CREATE PROCEDURE GetTracksByGenre (IN in_genreId INT, OUT o_TrackId INT, OUT o_Track_Name NVARCHAR(200), 
OUT o_Album_title NVARCHAR(160), OUT o_Artist_Name NVARCHAR(120))
BEGIN 
	SELECT tr.TrackId, tr.Name, al.Title, ar.Name INTO  o_TrackId, o_Track_Name, o_Album_title,o_Artist_Name
    FROM Track tr
    JOIN Album al ON al.AlbumId = tr.AlbumId
    JOIN Artist ar ON ar.ArtistId = al.ArtistId
    WHERE tr.GenreId = in_genreId
    GROUP BY tr.GenreId;
END $$
DELIMITER ;


CALL GetTracksByGenre(1, @TrackId, @Track_Name,@Album_Title,@Artist_Name);
SELECT @TrackId, @Track_Name,@Album_Title,@Artist_Name;

SELECT * FROM Track;

DELIMITER $$
CREATE PROCEDURE GetTrackCountByAlbum (IN p_AlbumId INT, OUT total_tracks INT)
BEGIN 
    SELECT COUNT(TrackId) INTO total_tracks
    FROM Track 
    GROUP BY AlbumId HAVING AlbumId = p_AlbumId;
END $$
DELIMITER ;

CALL GetTrackCountByAlbum(1, @Total_Tracks);
SELECT @Total_Tracks;
DROP PROCEDURE GetTrackCountByAlbum;