import pandas as pd
from sqlalchemy import create_engine
import networkx as nx
from shapely.geometry import Point
from geoalchemy2.shape import to_shape
from geoalchemy2.elements import WKBElement

# Script dùng để kiểm tra tính liên thông của một tòa nhà cụ thể (A17) với mạng lưới đường xá
DB_URL = "postgresql://postgres:123456@localhost:5432/hust_map"
engine = create_engine(DB_URL)

def debug_a17():
    """Kiểm tra xem nhà A17 có đoạn đường nào ở gần không (phục vụ fix lỗi tìm đường)."""
    print("--- Debugging A17 Connectivity ---")
    
    # 1. Tìm vị trí tâm của tòa nhà A17 từ database
    query_a17 = "SELECT name, ST_AsBinary(ST_Centroid(geom)) as geom FROM building_layer WHERE name ILIKE '%A17%'"
    a17 = pd.read_sql(query_a17, engine)
    
    if a17.empty:
        print("Không tìm thấy dữ liệu nhà A17")
        return
    
    # Chuyển đổi dữ liệu binary sang tọa độ lat/lon
    pos = to_shape(WKBElement(a17.iloc[0]['geom'], srid=4326))
    lat, lon = pos.y, pos.x
    print(f"Vị trí A17: Lat={lat}, Lon={lon}")

    # 2. Tìm 5 đoạn đường gần vị trí A17 nhất dựa trên khoảng cách địa lý
    query_roads = f"""
        SELECT name, ST_Distance(geom, ST_SetSRID(ST_Point({lon}, {lat}), 4326)) * 111319 as dist_m 
        FROM road_layer 
        ORDER BY dist_m ASC LIMIT 5
    """
    roads = pd.read_sql(query_roads, engine)
    
    print("\nCác đoạn đường gần A17 nhất:")
    print(roads)

if __name__ == "__main__":
    debug_a17()
