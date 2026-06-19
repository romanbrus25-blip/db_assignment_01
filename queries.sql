WITH PlayerPerformance AS (
    SELECT 
        p.Nickname,
        t.TeamName,
        trn.TournamentName,
        trn.GameTitle,
        ms.Kills,
        ms.Deaths,
        ms.DamageDealt,
        CASE 
            WHEN ms.Deaths = 0 THEN ms.Kills::numeric 
            ELSE ROUND((ms.Kills::numeric / ms.Deaths::numeric), 2) 
        END AS KDRatio
    FROM MatchStats ms
    JOIN Matches m ON ms.MatchID = m.MatchID
    JOIN Players p ON ms.PlayerID = p.PlayerID
    JOIN Teams t ON p.TeamID = t.TeamID
    JOIN Tournaments trn ON m.TournamentID = trn.TournamentID
)

-- Об'єднує 5 таблиць, рахує загальну статистику гравців (кіли, смерті, дамаг) 
-- та їхній середній K/D коефіцієнт у турнірах з CS2, сортуючи від топ-фрагерів.

SELECT
    Nickname,
    TeamName,
    TournamentName,
    SUM(Kills) AS TotalKills,
    SUM(Deaths) AS TotalDeaths,
    SUM(DamageDealt) AS TotalDamage,
    ROUND(AVG(KDRatio)::numeric, 2) AS AvgKDRatio
FROM PlayerPerformance
WHERE GameTitle = 'CS2'
GROUP BY Nickname, TeamName, TournamentName
HAVING SUM(Kills) >= 15
ORDER BY TotalKills DESC;

-- Вертикально об'єднує два різні списки в один звіт: 
-- спочатку виводить агресивних гравців (кілів > 28), а під ними - обережних саппортів (смертей < 8).

SELECT p.Nickname, 'Top Fragger' AS Category, ms.Kills 
FROM MatchStats ms 
JOIN Players p ON ms.PlayerID = p.PlayerID 
WHERE ms.Kills > 28
UNION ALL
SELECT p.Nickname, 'Low Death Support' AS Category, ms.Kills 
FROM MatchStats ms 
JOIN Players p ON ms.PlayerID = p.PlayerID 
WHERE ms.Deaths < 8;