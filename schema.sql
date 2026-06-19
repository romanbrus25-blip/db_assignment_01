-- Створення структури бази даних (DDL)

CREATE TABLE Teams (
    TeamID SERIAL PRIMARY KEY,
    TeamName VARCHAR(100) NOT NULL,
    Region VARCHAR(50)
);

CREATE TABLE Players (
    PlayerID SERIAL PRIMARY KEY,
    Nickname VARCHAR(100) NOT NULL,
    RealName VARCHAR(100),
    TeamID INT,
    Role VARCHAR(50),
    FOREIGN KEY (TeamID) REFERENCES Teams(TeamID)
);

CREATE TABLE Tournaments (
    TournamentID SERIAL PRIMARY KEY,
    TournamentName VARCHAR(150) NOT NULL,
    PrizePool NUMERIC(12, 2),
    GameTitle VARCHAR(100)
);

CREATE TABLE Matches (
    MatchID SERIAL PRIMARY KEY,
    TournamentID INT,
    Team1ID INT,
    Team2ID INT,
    MatchDate TIMESTAMP,
    WinnerTeamID INT,
    FOREIGN KEY (TournamentID) REFERENCES Tournaments(TournamentID),
    FOREIGN KEY (Team1ID) REFERENCES Teams(TeamID),
    FOREIGN KEY (Team2ID) REFERENCES Teams(TeamID)
);

CREATE TABLE MatchStats (
    StatID SERIAL PRIMARY KEY,
    MatchID INT,
    PlayerID INT,
    Kills INT DEFAULT 0,
    Deaths INT DEFAULT 0,
    DamageDealt INT DEFAULT 0,
    FOREIGN KEY (MatchID) REFERENCES Matches(MatchID),
    FOREIGN KEY (PlayerID) REFERENCES Players(PlayerID)
);