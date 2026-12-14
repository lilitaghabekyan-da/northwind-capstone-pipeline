import pandas as pd
from sqlalchemy import text
from src import config
from src.db_connector import execute_sql_file, get_engine

TABLE_FILE_MAP = {
    "categories": "raw_categories.csv",
    "customers": "raw_customers.csv",
    "employee_territories": "raw_employee_territories.csv",
    "employees": "raw_employees.csv",
    "order_details": "raw_order_details.csv",
    "orders": "raw_orders.csv",
    "products": "raw_products.csv",
    "regions": "raw_regions.csv",
    "shippers": "raw_shippers.csv",
    "suppliers": "raw_suppliers.csv",
    "territories": "raw_territories.csv",
}


def stage_all_raw_data():
    execute_sql_file(config.SQL_DIR / "02_create_staging.sql", db_name=config.STG_DB_NAME)
    engine = get_engine(db_name=config.STG_DB_NAME)

    with engine.begin() as conn:
        for table_name, csv_name in TABLE_FILE_MAP.items():
            csv_path = config.RAW_DATA_DIR / csv_name
            df = pd.read_csv(csv_path, dtype=str, keep_default_na=False)
            conn.execute(text(f"TRUNCATE TABLE `{table_name}`"))
            df.to_sql(
                name=table_name,
                con=conn,
                schema=config.STG_DB_NAME,
                if_exists="append",
                index=False,
            )
            row_count = conn.execute(text(f"SELECT COUNT(*) FROM `{table_name}`")).scalar()
            print(f"Staged {table_name}: {row_count} rows")


if __name__ == "__main__":
    stage_all_raw_data()
