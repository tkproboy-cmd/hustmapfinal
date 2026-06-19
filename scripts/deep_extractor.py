import json
import os
import geopandas as gpd
from shapely.geometry import shape, LineString, MultiLineString

def extract_from_geojson(file_path):
    """
    Hàm trích xuất các đường đi (LineString) từ một file GeoJSON cụ thể.
    Chỉ giữ lại các đối tượng là đường đi thực sự, loại bỏ các đối tượng vùng (Polygon).
    """
    print(f"Reading {file_path} (Strict Road Mode)...")
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        edges = []
        for feature in data.get('features', []):
            geom = shape(feature['geometry'])
            # CHỈ lấy các đối tượng là LineString hoặc MultiLineString
            if isinstance(geom, (LineString, MultiLineString)):
                edges.append(geom)
        return edges
    except Exception as e:
        print(f"Error in {file_path}: {e}")
        return []

def main():
    """ Quy trình gộp toàn bộ dữ liệu đường đi từ nhiều file lại thành một mạng lưới duy nhất. """
    all_edges = []
    
    # DANH SÁCH FILE ĐƯỜNG ĐI CHUẨN (Đã được tiền xử lý)
    # 1. road_cleaner_detail: Mạng lưới giao thông chính của trường
    # 2. parking_clean: Lối đi trong các bãi gửi xe (giúp tìm đường vào tận bãi xe)
    road_files = ['hust_map/road_cleaner_detail.geojson', 'hust_map/parking_clean.geojson']
    
    for f in road_files:
        if os.path.exists(f):
            all_edges.extend(extract_from_geojson(f))
    
    if not all_edges:
        print("No paths found!")
        return

    # Tạo GeoDataFrame từ danh sách các đoạn đường đã lọc
    gdf = gpd.GeoDataFrame(geometry=all_edges, crs="EPSG:4326")
    gdf['name'] = "Đường nội bộ" # Gán tên mặc định cho các đoạn đường không tên
    gdf['weight'] = 1.0 # Gán trọng số mặc định
    
    # Lưu kết quả ra file chuẩn để phục vụ nạp vào DB (ETL)
    gdf.to_file('hust_map/merged_detailed_roads.geojson', driver='GeoJSON')
    print(f"Cleanup Completed! Total professional paths: {len(all_edges)}")

if __name__ == "__main__":
    main()
