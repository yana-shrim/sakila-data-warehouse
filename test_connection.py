import os
from urllib.parse import quote_plus

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

user = os.getenv("DB_USER")
password = quote_plus(os.getenv("DB_PASSWORD"))
host = os.getenv("DB_HOST")
port = os.getenv("DB_PORT")

src = create_engine(f"mysql+pymysql://{user}:{password}@{host}:{port}/sakila")

rentals = pd.read_sql("SELECT rental_id, rental_date, return_date FROM rental", src)

print(rentals.shape)
print(rentals.head())
print(rentals.dtypes)
print(rentals["return_date"].isna().sum())