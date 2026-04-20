import os
import json
import geopandas as gpd
import pandas as pd
from sqlalchemy import create_engine
from shapely.geometry import shape, Point, MultiPolygon, MultiLineString
from geoalchemy2 import Geometry, WKTElement

# Cấu hình
from dotenv import load_dotenv

# Load môi trường từ file .env ở thư mục gốc
load_dotenv(os.path.join(os.path.dirname(__file__), '..', '.env'))

DB_HOST = os.getenv('DB_HOST')
DB_PORT = os.getenv('DB_PORT')
DB_NAME = os.getenv('DB_NAME')
DB_USER = os.getenv('DB_USER')
DB_PASS = os.getenv('DB_PASSWORD')

if not all([DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS]):
    raise ValueError("Thiếu cấu hình Database trong file .env! Vui lòng kiểm tra lại.")

DB_URL = f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
engine = create_engine(DB_URL)

ASSETS_DIR = "d:/code_khach_hang/Lamnhatkhoi_code/mapHUST/hust_map"

def load_buildings():
    print("Loading buildings...")
    path = os.path.join(ASSETS_DIR, "hust_building.geojson")
    gdf = gpd.read_file(path)
    gdf = gdf.rename(columns={'@id': 'osm_id', 'building': 'building_type'})
    if 'name' not in gdf.columns: gdf['name'] = None
    gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
    cols = ['osm_id', 'name', 'building_type', 'geom']
    # Sử dụng replace để tạo lại bảng với ID tự động tăng
    gdf[cols].to_sql('building_layer', engine, if_exists='replace', index=True, index_label='id',
                     dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_roads():
    print("Loading detailed roads...")
    path = os.path.join(ASSETS_DIR, "merged_detailed_roads.geojson")
    gdf = gpd.read_file(path)
    gdf['length_m'] = gdf.geometry.length * 111139 
    gdf['weight'] = 1.0
    gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiLineString([x]).wkt, srid=4326) if x.geom_type == 'LineString' else WKTElement(x.wkt, srid=4326))
    cols = ['name', 'geom', 'length_m', 'weight']
    gdf[cols].to_sql('road_layer', engine, if_exists='replace', index=True, index_label='id',
                     dtype={'geom': Geometry('MultiLineString', srid=4326)})

def load_landscape():
    print("Loading landscapes...")
    # Gom cả cỏ và cây vào một DataFrame để replace một lần
    all_landscape = []
    grass_path = os.path.join(ASSETS_DIR, "grass.geojson")
    if os.path.exists(grass_path):
        gdf = gpd.read_file(grass_path)
        gdf['type'] = 'grass'
        all_landscape.append(gdf)
    
    tree_path = os.path.join(ASSETS_DIR, "tree_point.geojson")
    if os.path.exists(tree_path):
        gdf = gpd.read_file(tree_path)
        gdf['type'] = 'tree'
        all_landscape.append(gdf)
        
    if all_landscape:
        final_gdf = pd.concat(all_landscape)
        final_gdf['geom'] = final_gdf['geometry'].apply(lambda x: WKTElement(x.wkt, srid=4326))
        final_gdf[['type', 'geom']].to_sql('landscape_layer', engine, if_exists='replace', index=True, index_label='id',
                                         dtype={'geom': Geometry('GEOMETRY', srid=4326)})

def load_water():
    print("Loading water...")
    path = os.path.join(ASSETS_DIR, "water.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
        gdf[['name', 'geom']].to_sql('water_layer', engine, if_exists='replace', index=True, index_label='id',
                                    dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_base():
    print("Loading base map...")
    path = os.path.join(ASSETS_DIR, "hust_base.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf['geom'] = gdf['geometry'].apply(lambda x: WKTElement(MultiPolygon([x]).wkt, srid=4326) if x.geom_type == 'Polygon' else WKTElement(x.wkt, srid=4326))
        gdf[['geom']].to_sql('base_layer', engine, if_exists='replace', index=True, index_label='id',
                            dtype={'geom': Geometry('MultiPolygon', srid=4326)})

def load_parking():
    print("Loading parking lots...")
    path = os.path.join(ASSETS_DIR, "parking_clean.geojson")
    if os.path.exists(path):
        gdf = gpd.read_file(path)
        gdf = gdf.rename(columns={'@id': 'osm_id', 'amenity': 'amenity_type'})
        gdf['geom'] = gdf['geometry'].centroid.apply(lambda x: WKTElement(x.wkt, srid=4326))
        cols = ['osm_id', 'name', 'amenity_type', 'geom']
        gdf[cols].to_sql('poi_layer', engine, if_exists='replace', index=True, index_label='id',
                         dtype={'geom': Geometry('Point', srid=4326)})

if __name__ == "__main__":
    load_buildings()
    load_roads()
    load_landscape()
    load_water()
    load_base()
    load_parking()
    print("ETL Refresh Completed!")
