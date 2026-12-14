from sqlalchemy import text
from src import config
from src.db_connector import execute_sql_file, get_engine


def transform_to_warehouse():
    execute_sql_file(config.SQL_DIR / "03_create_warehouse.sql", db_name=config.DW_DB_NAME)
    execute_sql_file(config.SQL_DIR / "04_upsert_dimensions.sql", db_name=config.DW_DB_NAME)
    execute_sql_file(config.SQL_DIR / "05_upsert_fact_sales.sql", db_name=config.DW_DB_NAME)

    engine = get_engine(db_name=config.DW_DB_NAME)
    tables = [
        "dim_date",
        "dim_customer",
        "dim_employee",
        "dim_supplier",
        "dim_product",
        "dim_shipper",
        "fact_sales",
    ]
    with engine.connect() as conn:
        for tbl in tables:
            cnt = conn.execute(text(f"SELECT COUNT(*) FROM `{tbl}`")).scalar()
            print(f"DW {tbl}: {cnt} rows")


if __name__ == "__main__":
    transform_to_warehouse()
