import pandas as pd
import sqlite3

# Load the CSV files
matches = pd.read_csv('matches.csv')
deliveries = pd.read_csv('deliveries.csv')

# Connect to SQLite database
conn = sqlite3.connect('ipl.db')

# Import data into database
matches.to_sql('matches', conn, if_exists='replace', index=False)
deliveries.to_sql('deliveries', conn, if_exists='replace', index=False)

print("✅ Data imported successfully!")
print(f"Total matches: {len(matches)}")
print(f"Total deliveries: {len(deliveries)}")

conn.close()