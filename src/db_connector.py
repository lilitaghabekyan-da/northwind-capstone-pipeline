from pathlib import Path
from urllib.parse import quote_plus
from sqlalchemy import create_engine, text
from src import config


def get_engine(db_name: str | None = None):
    target_db = db_name or config.DB_NAME
    encoded_password = quote_plus(config.DB_PASSWORD)
    url = (
        f"mysql+pymysql://{config.DB_USER}:{encoded_password}"
        f"@{config.DB_HOST}:{config.DB_PORT}/{target_db}?charset=utf8mb4"
    )
    return create_engine(url, pool_pre_ping=True, future=True)


def execute_sql_file(sql_path, db_name: str | None = None):
    engine = get_engine(db_name=db_name)
    sql_text = Path(sql_path).read_text(encoding="utf-8-sig")
    statements = [stmt.strip() for stmt in sql_text.split(";") if stmt.strip()]

    with engine.begin() as conn:
        for stmt in statements:
            conn.execute(text(stmt))
