from dotenv import load_dotenv
import os

load_dotenv()

class Settings:

    DATABASE_URL = (
        f"postgresql+psycopg://"
        f"{os.getenv('POSTGRES_USER')}:"
        f"{os.getenv('POSTGRES_PASSWORD')}@"
        f"localhost:5432/"
        f"{os.getenv('POSTGRES_DB')}"
    )

settings = Settings()