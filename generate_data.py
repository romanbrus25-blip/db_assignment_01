# Python-скрипт для генерації великого обсягу даних
import random
from faker import Faker

fake = Faker()

# Кількість записів
NUM_TEAMS = 500
NUM_PLAYERS = 2500  
NUM_TOURNAMENTS = 1000
NUM_MATCHES = 5000
NUM_STATS = 10000

regions = ['Europe', 'North America', 'Asia', 'South America', 'CIS']
roles = ['AWPer', 'Rifler', 'IGL', 'Entry', 'Support']
games = ['CS2', 'Valorant', 'Dota 2', 'League of Legends']

with open('populate_esports.sql', 'w', encoding='utf-8') as f:
    # Очищення таблиць перед кожним запуском та скидання лічильників ID
    f.write("TRUNCATE TABLE MatchStats, Matches, Tournaments, Players, Teams RESTART IDENTITY CASCADE;\n\n")

    # 1. Генерація Teams
    f.write("-- Inserting Teams\n")
    for _ in range(NUM_TEAMS):
        team_name = fake.unique.company().replace("'", "''") + " Esports"
        region = random.choice(regions)
        f.write(f"INSERT INTO Teams (TeamName, Region) VALUES ('{team_name}', '{region}');\n")
    f.write("\n")

    # 2. Генерація Players
    f.write("-- Inserting Players\n")
    for _ in range(NUM_PLAYERS):
        nickname = fake.unique.user_name().replace("'", "''")
        real_name = fake.name().replace("'", "''")
        team_id = random.randint(1, NUM_TEAMS)
        role = random.choice(roles)
        f.write(f"INSERT INTO Players (Nickname, RealName, TeamID, Role) VALUES ('{nickname}', '{real_name}', {team_id}, '{role}');\n")
    f.write("\n")

    # 3. Генерація Tournaments
    f.write("-- Inserting Tournaments\n")
    for _ in range(NUM_TOURNAMENTS):
        t_name = f"{fake.city()} Major 2026".replace("'", "''")
        prize = round(random.uniform(50000, 1500000), 2)
        game = random.choice(games)
        f.write(f"INSERT INTO Tournaments (TournamentName, PrizePool, GameTitle) VALUES ('{t_name}', {prize}, '{game}');\n")
    f.write("\n")

    # 4. Ґенерація Matches
    f.write("-- Inserting Matches\n")
    for _ in range(NUM_MATCHES):
        t_id = random.randint(1, NUM_TOURNAMENTS)
        t1_id = random.randint(1, NUM_TEAMS)
        t2_id = random.randint(1, NUM_TEAMS)
        while t1_id == t2_id:
            t2_id = random.randint(1, NUM_TEAMS)
        
        match_date = fake.date_time_between(start_date='-2y', end_date='now').strftime('%Y-%m-%d %H:%M:%S')
        winner_id = random.choice([t1_id, t2_id])
        f.write(f"INSERT INTO Matches (TournamentID, Team1ID, Team2ID, MatchDate, WinnerTeamID) VALUES ({t_id}, {t1_id}, {t2_id}, '{match_date}', {winner_id});\n")
    f.write("\n")

    # 5. Генерація MatchStats
    f.write("-- Inserting MatchStats\n")
    for _ in range(NUM_STATS):
        m_id = random.randint(1, NUM_MATCHES)
        p_id = random.randint(1, NUM_PLAYERS)
        kills = random.randint(5, 35)
        deaths = random.randint(5, 30)
        damage = random.randint(800, 4000)
        f.write(f"INSERT INTO MatchStats (MatchID, PlayerID, Kills, Deaths, DamageDealt) VALUES ({m_id}, {p_id}, {kills}, {deaths}, {damage});\n")

print("File populate_esports.sql has been generated.")
