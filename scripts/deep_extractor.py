import json
import os
import geopandas as gpd
from shapely.geometry import shape, LineString, MultiLineString

def extract_from_geojson(file_path):
    print(f"Reading {file_path} (Strict Road Mode)...")
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        edges = []
        for feature in data.get('features', []):
            geom = shape(feature['geometry'])
            # CHỈ lấy các đối tượng thực sự là LineString (Đường đi chính thống)
            if isinstance(geom, (LineString, MultiLineString)):
                edges.append(geom)
        return edges
    except Exception as e:
        print(f"Error in {file_path}: {e}")
        return []

def main():
    all_edges = []
    
    # DANH SÁCH FILE ĐƯƠNG ĐI CHUẨN (Đã được làm sạch)
    # 1. road_cleaner_detail: Mạng lưới giao thông chính
    # 2. parking_clean: Lối đi trong các bãi gửi xe
    road_files = ['hust_map/road_cleaner_detail.geojson', 'hust_map/parking_clean.geojson']
    
    for f in road_files:
        if os.path.exists(f):
            all_edges.extend(extract_from_geojson(f))
    
    if not all_edges:
        print("No paths found!")
        return

    # Tạo GeoDataFrame sạch sẽ
    gdf = gpd.GeoDataFrame(geometry=all_edges, crs="EPSG:4326")
    gdf['name'] = "Đường nội bộ"
    gdf['weight'] = 1.0
    
    # Lưu file sạch
    gdf.to_file('hust_map/merged_detailed_roads.geojson', driver='GeoJSON')
    print(f"Cleanup Completed! Total professional paths: {len(all_edges)}")

if __name__ == "__main__":
    main()
