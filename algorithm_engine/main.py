from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import pandas as pd
from sqlalchemy import create_engine
import networkx as nx
from shapely.geometry import Point, LineString
from geoalchemy2.shape import to_shape
from geoalchemy2.elements import WKBElement
from contextlib import asynccontextmanager

import os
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

graph = nx.Graph()
main_component_nodes = set()
all_road_segments = [] # Lưu danh sách các cạnh để tìm đường gần nhất

def build_graph():
    global graph, main_component_nodes, all_road_segments
    print("Building stabilized road network...")
    try:
        query = "SELECT id, ST_AsBinary(geom) as geom_bin, weight FROM road_layer"
        df = pd.read_sql(query, engine)
        
        graph = nx.Graph()
        all_road_segments = []
        PRECISION = 6 

        def round_coords(coords):
            return tuple(round(c, PRECISION) for c in coords)

        for _, row in df.iterrows():
            geom = to_shape(WKBElement(row['geom_bin'], srid=4326))
            lines = geom.geoms if geom.geom_type == 'MultiLineString' else [geom]
            
            for line in lines:
                all_road_segments.append(line)
                coords = list(line.coords)
                for i in range(len(coords) - 1):
                    u, v = round_coords(coords[i]), round_coords(coords[i+1])
                    # Tính khoảng cách thực tế đơn giản
                    dist = Point(u).distance(Point(v)) * 111139
                    graph.add_edge(u, v, weight=row['weight'] * dist)
        
        if graph.number_of_nodes() > 0:
            components = sorted(nx.connected_components(graph), key=len, reverse=True)
            main_component_nodes = components[0]
            print(f"Graph Ready: {graph.number_of_nodes()} nodes. Main network: {len(main_component_nodes)} nodes.")
            
    except Exception as e:
        print(f"Error building graph: {e}")

@asynccontextmanager
async def lifespan(app: FastAPI):
    build_graph()
    yield

app = FastAPI(title="HUST Map Algorithm Engine", lifespan=lifespan)

class RouteRequest(BaseModel):
    start_lat: float
    start_lon: float
    end_lat: float
    end_lon: float

def find_robust_node(lat, lon):
    """
    Tìm node gần nhất thuộc mạng lưới chính. 
    Nếu điểm click quá xa, thuật toán sẽ chiếu điểm đó lên cạnh đường gần nhất.
    """
    click_p = Point(lon, lat)
    
    # Bước 1: Tìm node tồn tại gần nhất trong Main Component
    nodes = list(main_component_nodes)
    if not nodes: return None
    
    nearest_node = min(nodes, key=lambda n: (n[1]-lat)**2 + (n[0]-lon)**2)
    
    # Bước 2: Kiểm tra xem có 'cạnh' nào gần hơn không (Smart Snapping)
    # Vì dữ liệu chỉ có 88 đoạn nên quét mảng là giải pháp nhanh và chính xác
    min_dist = click_p.distance(Point(nearest_node[0], nearest_node[1]))
    
    for line in all_road_segments:
        # Nếu khoảng cách từ click đến đường nhỏ hơn khoảng cách đến node hiện tại
        d = click_p.distance(line)
        if d < min_dist:
            # Tìm điểm thực tế trên đường gần click_p nhất
            projected_p = line.interpolate(line.project(click_p))
            # Lấy điểm đầu hoặc cuối của đoạn đường đó nếu nó thuộc main component
            # (Hoặc gán trực tiếp projected_p nếu ta muốn thêm node động - but let's keep it simple)
            p1, p2 = round(line.coords[0][0], 6), round(line.coords[0][1], 6)
            if (p1, p2) in main_component_nodes:
                nearest_node = (p1, p2)
                min_dist = d

    return nearest_node

@app.post("/route")
def get_route(request: RouteRequest):
    if graph.number_of_nodes() == 0: build_graph()
    
    start_node = find_robust_node(request.start_lat, request.start_lon)
    end_node = find_robust_node(request.end_lat, request.end_lon)
    
    if not start_node or not end_node:
        raise HTTPException(status_code=404, detail="Area not covered")
        
    try:
        path_coords = nx.astar_path(graph, start_node, end_node, weight='weight')
        polyline = [[c[1], c[0]] for c in path_coords]
        
        # Thêm điểm click thực tế vào đầu và cuối để lộ trình trông mượt hơn
        polyline.insert(0, [request.start_lat, request.start_lon])
        polyline.append([request.end_lat, request.end_lon])
        
        total_dist = sum(graph[path_coords[i]][path_coords[i+1]]['weight'] for i in range(len(path_coords)-1))
        
        return {
            "status": "success",
            "path": polyline,
            "distance_m": round(total_dist, 2),
            "time_mins": round(total_dist / 80, 1)
        }
    except Exception as e:
        # Fallback: Nếu không tìm được đường trong main component, thử tìm đường chim bay
        return {
            "status": "partial",
            "path": [[request.start_lat, request.start_lon], [request.end_lat, request.end_lon]],
            "distance_m": 0,
            "time_mins": 0,
            "msg": "No path in road network, showing direct line"
        }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
