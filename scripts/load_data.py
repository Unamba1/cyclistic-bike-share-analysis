import os
import pandas as pd
from sqlalchemy import create_engine
from dotenv import load_dotenv

# Load variables from .env
load_dotenv()

# Read environment variables
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = int(os.getenv("DB_PORT"))
DB_NAME = os.getenv("DB_NAME")

folder_path = os.getenv("FOLDER_PATH")

# Create database connection
engine = create_engine(
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

# Get CSV files
files = [
    os.path.join(folder_path, f)
    for f in os.listdir(folder_path)
    if f.endswith(".csv")
]

# Load files
for i, file in enumerate(files):
    print(f"Loading: {file}")

    df = pd.read_csv(file)
    df.columns = df.columns.str.lower().str.strip()

    if i == 0:
        df.to_sql("tripdata", engine, if_exists="replace", index=False)
    else:
        df.to_sql("tripdata", engine, if_exists="append", index=False)

print("All files loaded into 'tripdata' table")