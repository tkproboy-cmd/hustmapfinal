import geopandas as gpd
from sqlalchemy import create_engine
import pandas as pd
import json

DB_URL = "postgresql://postgres:123456@localhost:5432/hust_map"
engine = create_engine(DB_URL)

def verify_data():
    print("--- Kiểm tra dữ liệu đường đi ---")
    
    # 1. Đếm trong GeoJSON
    with open('hust_map/road_cleaner_detail.geojson', encoding='utf-8') as f:
        geojson_data = json.load(f)
        geojson_count = len(geojson_data['features'])
    
    # 2. Đếm trong Database
    db_count = pd.read_sql("SELECT COUNT(*) FROM road_layer", engine).iloc[0,0]
    
    print(f"Số lượng đường trong GeoJSON: {geojson_count}")
    print(f"Số lượng đường trong Database: {db_count}")
    
    if geojson_count == db_count:
        print("=> Kết quả: Dữ liệu được nạp ĐẦY ĐỦ. Vấn đề nằm ở thuật toán tìm đường.")
    else:
        print(f"=> Kết quả: NẠP THIẾU {geojson_count - db_count} đoạn đường. Cần chạy lại ETL.")

if __name__ == "__main__":
    verify_data()
