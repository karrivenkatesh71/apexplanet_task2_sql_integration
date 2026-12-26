import sqlite3
import pandas as pd
from sqlalchemy import create_engine

def create_connection(db_path):
    return sqlite3.connect(db_path)

def run_query(query, engine):
    return pd.read_sql_query(query, engine)

def load_data(csv_path):
    return pd.read_csv(csv_path)

def import_data(df, conn, table_name):
    df.to_sql(
        table_name,
        conn,
        if_exists="replace",
        index=False
    )
    print("Data imported successfully!")

print("Database utility functions ready!")