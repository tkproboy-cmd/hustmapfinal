import os
import json
import geopandas as gpd
import pandas as pd
from sqlalchemy import create_engine
from shapely.geometry import shape, Point, MultiPolygon, MultiLineString
from geoalchemy2 import Geometry, WKTElement

# Cấu hình
from dotenv import load_dotenv

# Load môi trường từ file .env ở thư mục gốc để lấy thông tin kết nối Database
load_dotenv(os.path.join(os.path.dirname(__file__), '..', '.env'))

DB_HOST = os.getenv('DB_HOST')
DB_PORT = os.getenv('DB_PORT')
DB_NAME = os.getenv('DB_NAME')
DB_USER = os.getenv('DB_USER')
DB_PASS = os.getenv('DB_PASSWORD')

# Kiểm tra đảm bảo các biến môi trường cần thiết đã có
if not all([DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS]):
    raise ValueError("Thiếu cấu hình Database trong file .env! Vui lòng kiểm tra lại.")

# Khởi tạo engine để làm việc với PostgreSQL thông qua SQLAlchemy
DB_URL = f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
engine = create_engine(DB_URL)

# Thư mục chứa các file dữ liệu GeoJSON thô
ASSETS_DIR = ".\mapHUST\hust_map"

def load_buildings():
    """
    Nạp dữ liệu các tòa nhà từ file hust_building.geojson vào bảng building_layer.
    Thực hiện chuẩn hóa tên cột và chuyển đổi hình học sang MultiPolygon để đồng nhất.
    """
    print("Loading buildings...")
    path = os.path.join(ASSETS_DIR, "hust_building.geojson")
    gdf = gpd.read_file(path)
    
    # Đổi tên cột '@id' từ OSM thành 'osm_id' và 'building' thành 'building_type'
    gdf = gdf.rename(columns={'@id': 'osm_id', 'building': 'building_type'})
    if 'name' not in gdf.columns: gdf['name'] = None
    
    # Chuyển đổi geometry sang định dạng WKT (Well-Known Text) và đảm bảo tất cả là MultiPolygon
    gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
    
    cols = ['osm_id', 'name', 'building_type', 'geom']
    # Nạp dữ liệu vào SQL, chế độ 'replace' sẽ xóa bảng cũ và tạo bảng mới
    gdf[cols].to_sql('building_layer', engine, if_exists='replace', index=True, index_label='id',
                     dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_roads():
    """
    Nạp dữ liệu mạng lưới đường xá từ file merged_detailed_roads.geojson vào bảng road_layer.
    Tính toán chiều dài thực tế (mét) và thiết lập trọng số mặc định cho việc tìm đường.
    """
    print("Loading detailed roads...")
    path = os.path.join(ASSETS_DIR, "merged_detailed_roads.geojson")
    gdf = gpd.read_file(path)
    
    # Tính toán chiều dài xấp xỉ bằng mét (sử dụng hệ số chuyển đổi vĩ độ sang mét)
    gdf['length_m'] = gdf.geometry.length * 111139 
    gdf['weight'] = 1.0 # Trọng số mặc định cho thuật toán tìm đường
    
    # Đảm bảo hình học là MultiLineString
    gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiLineString([x]).wkt, srid=4326) if x.geom_type == 'LineString' else WKTElement(x.wkt, srid=4326))
    
    cols = ['name', 'geom', 'length_m', 'weight']
    gdf[cols].to_sql('road_layer', engine, if_exists='replace', index=True, index_label='id',
                     dtype={'geom': Geometry('MultiLineString', srid=4326)})

def load_landscape():
    """
    Nạp dữ liệu thảm cỏ (grass) và cây xanh (tree) vào bảng landscape_layer.
    Hàm này gộp dữ liệu từ nhiều file GeoJSON và phân loại dựa trên cột 'type'.
    """
    print("Loading landscapes...")
    all_landscape = []
    
    # Đọc dữ liệu thảm cỏ
    grass_path = os.path.join(ASSETS_DIR, "grass.geojson")
    if os.path.exists(grass_path):
        gdf = gpd.read_file(grass_path)
        gdf['type'] = 'grass'
        all_landscape.append(gdf)
    
    # Đọc dữ liệu cây xanh (dạng điểm)
    tree_path = os.path.join(ASSETS_DIR, "tree_point.geojson")
    if os.path.exists(tree_path):
        gdf = gpd.read_file(tree_path)
        gdf['type'] = 'tree'
        all_landscape.append(gdf)
        
    if all_landscape:
        # Gộp tất cả các DataFrame lại thành một bảng duy nhất
        final_gdf = pd.concat(all_landscape)
        final_gdf['geom'] = final_gdf['geometry'].apply(lambda x: WKTElement(x.wkt, srid=4326))
        # Nạp vào bảng chung landscape_layer
        final_gdf[['type', 'geom']].to_sql('landscape_layer', engine, if_exists='replace', index=True, index_label='id',
                                         dtype={'geom': Geometry('GEOMETRY', srid=4326)})

def load_water():
    """Nạp dữ liệu mặt hồ từ file water.geojson vào bảng water_layer."""
    print("Loading water...")
    path = os.path.join(ASSETS_DIR, "water.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
        gdf[['name', 'geom']].to_sql('water_layer', engine, if_exists='replace', index=True, index_label='id',
                                    dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_base():
    """Nạp dữ liệu nền bản đồ khuôn viên trường từ hust_base.geojson."""
    print("Loading base map...")
    path = os.path.join(ASSETS_DIR, "hust_base.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
        gdf[['geom']].to_sql('base_layer', engine, if_exists='replace', index=True, index_label='id',
                            dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_parking():
    """
    Nạp dữ liệu bãi đỗ xe và các điểm tiện ích vào bảng poi_layer.
    Thực hiện lấy tâm (centroid) của bãi xe để biến nó thành một Điểm (Point) trên bản đồ.
    """
    print("Loading parking lots...")
    path = os.path.join(ASSETS_DIR, "parking_clean.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf = gdf.rename(columns={'@id': 'osm_id', 'amenity': 'amenity_type'})
        # Chuyển đổi vùng đỗ xe thành Điểm đại diện (Centroid) để marker hiển thị dễ dàng
        gdf['geom'] = gdf['geometry'].centroid.apply(lambda x: WKTElement(x.wkt, srid=4326))
        cols = ['osm_id', 'name', 'amenity_type', 'geom']
        gdf[cols].to_sql('poi_layer', engine, if_exists='replace', index=True, index_label='id',
                         dtype={'geom': Geometry('Point', srid=4326)})

if __name__ == "__main__":
    # Điểm kích hoạt toàn bộ quy trình ETL (Extract, Transform, Load)
    load_buildings()
    load_roads()
    load_landscape()
    load_water()
    load_base()
    load_parking()
    print("ETL Refresh Completed!")
