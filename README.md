# 🏏 IPL SQL Analysis

SQL-based analysis of 17 seasons of IPL data using SQLite and Python!

## 📌 Queries Covered
- 🏆 Most wins by each team
- 🏏 Top 10 run scorers of all time
- 🎳 Top 10 wicket takers
- 🏟️ Highest team totals ever
- 🎯 Toss decision win analysis
- 6️⃣ Season with most sixes

## 🔍 Key Findings
- Mumbai Indians lead with 144 wins
- V Kohli is all time top scorer with 8014 runs
- YS Chahal leads wickets with 205
- Fielding first wins more matches (377 vs 177)
- 2024 had the most sixes (1261)

## 🛠️ Tools Used
- Python 3.12
- Pandas
- SQLite3
- DB Browser for SQLite

## 🚀 How to Run
1. Clone the repository
2. Add `matches.csv` and `deliveries.csv` in the same folder
3. Run: `python import_data.py`
4. Open `ipl.db` in DB Browser for SQLite
5. Run queries from `queries.sql`