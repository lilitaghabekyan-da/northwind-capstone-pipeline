from src.stage_raw_data import stage_all_raw_data
from src.transform_warehouse import transform_to_warehouse


def main() -> None:
    print("=== Step 1: Staging Raw Data (stg) ===")
    stage_all_raw_data()

    print("\n=== Step 2: Transforming to Data Warehouse (dw) ===")
    transform_to_warehouse()

    print("\nPipeline completed successfully.")


if __name__ == "__main__":
    main()
