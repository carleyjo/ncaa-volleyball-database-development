-- 1) SELECT with JOIN 
SELECT per.FirstName || ' ' || per.LastName AS PlayerName,
       SUM(s.Kills) AS TotalKills,
       COUNT(DISTINCT m.MatchID) AS MatchesPlayed,
       ROUND(1.0 * SUM(s.Kills) / COUNT(DISTINCT m.MatchID), 2) AS AvgKillsPerMatch
FROM   StatLine s
JOIN   Person per ON s.PersonID = per.PersonID
JOIN   Match m ON s.MatchID = m.MatchID
GROUP BY per.FirstName, per.LastName
ORDER BY TotalKills DESC;

-- 2) DELETE/UPDATE prevented or cascaded by FK
-- Prevented: this fails because Match references Team 1
DELETE FROM Team WHERE TeamID = 1;

-- 3) CREATE VIEW 
CREATE OR REPLACE VIEW vw_PlayerTotals AS
SELECT p.PersonID, p.JerseyNumber,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(NVL(s.Kills,0)) AS Kills,
       SUM(NVL(s.Assists,0)) AS Assists,
       SUM(NVL(s.Blocks,0)) AS Blocks,
       SUM(NVL(s.Digs,0)) AS Digs,
       SUM(NVL(s.Aces,0)) AS Aces
FROM Person p
LEFT JOIN StatLine s ON p.PersonID = s.PersonID
GROUP BY p.PersonID, p.JerseyNumber, p.FirstName, p.LastName;

SELECT * FROM vw_PlayerTotals ORDER BY JerseyNumber ASC;

-- 4) ALTER TABLE 
ALTER TABLE Person ADD (Email VARCHAR2(200));
UPDATE Person SET Email = LOWER(FirstName || '.' || LastName || '@uwsuper.edu');
COMMIT;

-- 5) UPDATE Statements (Based on the main position(s) each person played this 
-- season instead of what it says on the roster - using my background knowledge)
UPDATE Person
SET Position = 'MH'
WHERE PersonID = 110;

UPDATE Person
SET Position = 'OH/DS'
WHERE PersonID = 102;

UPDATE Person
SET Position = 'MH/OH'
WHERE PersonID = 106;

UPDATE Person
SET Position = 'RSH'
WHERE PersonID = 109;

UPDATE Person
SET Position = 'RSH'
WHERE PersonID = 111;

UPDATE Person
SET Position = 'OH/RSH'
WHERE PersonID = 118;

-- 6) More Advanced SELECT Queries
-- Top Performers by Position
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Kills) AS TotalKills
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY p.Position, TotalKills DESC;

-- Top MH by Kills
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Kills) AS TotalKills
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
WHERE p.Position LIKE '%MH%'
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY TotalKills DESC;

-- Top OH by Kills
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Kills) AS TotalKills
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
WHERE p.Position LIKE '%OH%'
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY TotalKills DESC;

-- Top RSH by Kills
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Kills) AS TotalKills
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
WHERE p.Position LIKE '%RSH%'
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY TotalKills DESC;

-- Top Passers by Digs
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Digs) AS TotalDigs
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
WHERE p.Position LIKE '%DS%'
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY TotalDigs DESC;

-- Top Setters by Assists
SELECT p.Position,
       p.FirstName || ' ' || p.LastName AS PlayerName,
       SUM(s.Assists) AS TotalAssists
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
WHERE p.Position LIKE 'S%'
GROUP BY p.Position, p.FirstName, p.LastName
ORDER BY TotalAssists DESC;

-- Grade-Level Contribution
SELECT p.Grade,
       SUM(s.Kills) AS TotalKills,
       SUM(s.Assists) AS TotalAssists,
       SUM(s.Blocks) AS TotalBlocks,
       SUM(s.Digs) AS TotalDigs,
       SUM(s.Aces) AS TotalAces
FROM StatLine s
JOIN Person p ON s.PersonID = p.PersonID
GROUP BY p.Grade
ORDER BY TotalKills DESC;

--Per match stats against the #1 team in the UMAC (Northwestern Eagles)
SELECT 
    m.MatchID,
    m.MatchDate,
    ht.Name  AS HomeTeam,
    ht.HomeVenue AS HomeVenue,
    at.Name  AS AwayTeam,
    p.FirstName || ' ' || p.LastName AS PlayerName,
    SUM(NVL(s.Kills,0))   AS Kills,
    SUM(NVL(s.Assists,0)) AS Assists,
    SUM(NVL(s.Blocks,0))  AS Blocks,
    SUM(NVL(s.Digs,0))    AS Digs,
    SUM(NVL(s.Aces,0))    AS Aces
FROM Match m
JOIN Team ht ON m.HomeTeamID = ht.TeamID
JOIN Team at ON m.AwayTeamID = at.TeamID
JOIN StatLine s ON m.MatchID = s.MatchID
JOIN Person p   ON s.PersonID = p.PersonID
WHERE m.HomeTeamID = 3 OR m.AwayTeamID = 3
GROUP BY m.MatchID, m.MatchDate, ht.Name, ht.HomeVenue, at.Name, p.FirstName, p.LastName
ORDER BY m.MatchDate, PlayerName;