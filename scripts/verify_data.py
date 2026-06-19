import geopandas as gpd
from sqlalchemy import create_engine
import pandas as pd
import json

# Script dùng để đối soát số lượng dữ liệu giữa File nguồn và Database
# Điều này giúp phát hiện lỗi trong quá trình ETL
DB_URL = "postgresql://postgres:123456@localhost:5432/hust_map"
engine = create_engine(DB_URL)

def verify_data():
    """Kiểm tra đối chiếu số lượng đoạn đường giữa file GeoJSON và Database."""
    print("--- Kiểm tra dữ liệu đường đi ---")
    
    # 1. Đếm số lượng Feature trong file GeoJSON nguồn
    with open('hust_map/road_cleaner_detail.geojson', encoding='utf-8') as f:
        geojson_data = json.load(f)
        geojson_count = len(geojson_data['features'])
    
    # 2. Đếm số lượng bản ghi thực tế đã được nạp vào bảng road_layer trong Database
    db_count = pd.read_sql("SELECT COUNT(*) FROM road_layer", engine).iloc[0,0]
    
    print(f"Số lượng đường trong GeoJSON: {geojson_count}")
    print(f"Số lượng đường trong Database: {db_count}")
    
    # So sánh kết quả
    if geojson_count == db_count:
        print("=> Kết quả: Dữ liệu được nạp ĐẦY ĐỦ. Hệ thống đã sẵn sàng cho thuật toán.")
    else:
        # Nếu lệch nhau, có thể do quá trình to_sql gặp lỗi hoặc bảng chưa được refresh
        print(f"=> Kết quả: NẠP THIẾU {geojson_count - db_count} đoạn đường. Cần chạy lại ETL.")

if __name__ == "__main__":
    verify_data()
