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

# Load môi trường từ file .env ở thư mục gốc để lấy thông số kết nối Database
load_dotenv(os.path.join(os.path.dirname(__file__), '..', '.env'))

DB_HOST = os.getenv('DB_HOST')
DB_PORT = os.getenv('DB_PORT')
DB_NAME = os.getenv('DB_NAME')
DB_USER = os.getenv('DB_USER')
DB_PASS = os.getenv('DB_PASSWORD')

# Kiểm tra cấu hình Database trước khi khởi chạy
if not all([DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS]):
    raise ValueError("Thiếu cấu hình Database trong file .env! Vui lòng kiểm tra lại.")

# Khởi tạo engine kết nối PostgreSQL qua SQLAlchemy
DB_URL = f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
engine = create_engine(DB_URL)

# Khởi tạo các biến toàn cục cho đồ thị
graph = nx.Graph() # Đồ thị chính chứa mạng lưới giao thông
main_component_nodes = set() # Tập hợp các Node thuộc vùng liên thông lớn nhất
all_road_segments = [] # Danh sách các đối tượng hình học (LineString) của đường để phục vụ Snapping

def build_graph():
    """
    Hàm xây dựng đồ thị từ dữ liệu road_layer trong Database.
    Hàm này thực hiện:
    1. Đọc dữ liệu MultiLineString từ PostGIS.
    2. Chuyển đổi thành các cạnh (Edges) trong đồ thị NetworkX.
    3. Tính toán trọng số dựa trên độ dài thực tế và hệ số ưu tiên.
    4. Lọc bỏ các phần tử rời rạc để đảm bảo tính liên thông.
    """
    global graph, main_component_nodes, all_road_segments
    print("Building stabilized road network...")
    try:
        # Truy vấn dữ liệu hình học dưới dạng Binary (WKB) để hiệu năng tốt hơn
        query = "SELECT id, ST_AsBinary(geom) as geom_bin, weight FROM road_layer"
        df = pd.read_sql(query, engine)
        
        graph = nx.Graph()
        all_road_segments = []
        PRECISION = 6 # Độ chính xác làm tròn tọa độ (quan trọng để khớp các nút giao)

        def round_coords(coords):
            """Làm tròn tọa độ để xử lý sai số số thực, đảm bảo các điểm trùng nhau sẽ có cùng ID Node."""
            return tuple(round(c, PRECISION) for c in coords)

        for _, row in df.iterrows():
            # Chuyển đổi Binary thành đối tượng Shapely
            geom = to_shape(WKBElement(row['geom_bin'], srid=4326))
            # Xử lý cả LineString đơn và MultiLineString
            lines = geom.geoms if geom.geom_type == 'MultiLineString' else [geom]
            
            for line in lines:
                all_road_segments.append(line)
                coords = list(line.coords)
                # Duyệt qua từng cặp điểm trong đường để tạo cạnh cho đồ thị
                for i in range(len(coords) - 1):
                    u, v = round_coords(coords[i]), round_coords(coords[i+1])
                    # Tính khoảng cách thực tế giữa 2 điểm (xấp xỉ độ sang mét)
                    dist = Point(u).distance(Point(v)) * 111139
                    # Trọng số = Hệ số ưu tiên (từ DB) * Khoảng cách
                    graph.add_edge(u, v, weight=row['weight'] * dist)
        
        # Đảm bảo mạng lưới liên thông bằng cách chỉ lấy thành phần (Component) lớn nhất
        if graph.number_of_nodes() > 0:
            components = sorted(nx.connected_components(graph), key=len, reverse=True)
            main_component_nodes = components[0]
            print(f"Graph Ready: {graph.number_of_nodes()} nodes. Main network: {len(main_component_nodes)} nodes.")
            
    except Exception as e:
        print(f"Error building graph: {e}")

@asynccontextmanager
async def lifespan(app: FastAPI):
    """Quản lý vòng đời ứng dụng: Tự động build đồ thị khi server bắt đầu chạy."""
    build_graph()
    yield

# Khởi tạo FastAPI App
app = FastAPI(title="HUST Map Algorithm Engine", lifespan=lifespan)

class RouteRequest(BaseModel):
    """Cấu trúc dữ liệu yêu cầu tìm đường từ Backend Java."""
    start_lat: float
    start_lon: float
    end_lat: float
    end_lon: float

def find_robust_node(lat, lon):
    """
    Thuật toán Snapping thông minh:
    Tìm Node gần nhất trong mạng lưới giao thông dựa trên tọa độ người dùng click.
    Hàm này thực hiện chiếu điểm click lên cạnh đường gần nhất nếu cần thiết.
    """
    click_p = Point(lon, lat)
    
    # Bước 1: Tìm Node tồn tại gần nhất trong Main Component dựa trên khoảng cách Euclide
    nodes = list(main_component_nodes)
    if not nodes: return None
    
    nearest_node = min(nodes, key=lambda n: (n[1]-lat)**2 + (n[0]-lon)**2)
    
    # Bước 2: Smart Snapping - Kiểm tra xem có 'cạnh' đường nào gần hơn Node vừa tìm không
    min_dist = click_p.distance(Point(nearest_node[0], nearest_node[1]))
    
    for line in all_road_segments:
        # Tính khoảng cách từ điểm click đến đoạn thẳng (cạnh đường)
        d = click_p.distance(line)
        if d < min_dist:
            # Nếu điểm gần đường hơn, ta chiếu điểm click vào đường và lấy Node đầu/cuối của đoạn đó
            # (Ở đây ta chọn node đầu/cuối để đảm bảo tính ổn định của đồ thị có sẵn)
            p1, p2 = round(line.coords[0][0], 6), round(line.coords[0][1], 6)
            if (p1, p2) in main_component_nodes:
                nearest_node = (p1, p2)
                min_dist = d

    return nearest_node

@app.post("/route")
def get_route(request: RouteRequest):
    """
    API tìm đường:
    1. Nhận tọa độ bắt đầu và kết thúc.
    2. Snap tọa độ vào đồ thị.
    3. Chạy thuật toán A* để tìm đường đi ngắn nhất.
    4. Trả về Polyline cho Frontend.
    """
    if graph.number_of_nodes() == 0: build_graph()
    
    # Chuyển đổi tọa độ click của khách thành Node trong đồ thị
    start_node = find_robust_node(request.start_lat, request.start_lon)
    end_node = find_robust_node(request.end_lat, request.end_lon)
    
    if not start_node or not end_node:
        raise HTTPException(status_code=404, detail="Area not covered")
        
    try:
        # Sử dụng thuật toán A* của NetworkX để tìm lộ trình tối ưu theo trọng số 'weight'
        path_coords = nx.astar_path(graph, start_node, end_node, weight='weight')
        polyline = [[c[1], c[0]] for c in path_coords] # Leaflet dùng [lat, lon]
        
        # Thêm điểm click thực tế vào đầu và cuối để lộ trình bắt đầu/kết thúc chính xác tại vị trí click
        polyline.insert(0, [request.start_lat, request.start_lon])
        polyline.append([request.end_lat, request.end_lon])
        
        # Tính tổng quãng đường
        total_dist = sum(graph[path_coords[i]][path_coords[i+1]]['weight'] for i in range(len(path_coords)-1))
        
        return {
            "status": "success",
            "path": polyline,
            "distance_m": round(total_dist, 2),
            "time_mins": round(total_dist / 80, 1) # Giả định tốc độ đi bộ là 80m/phút
        }
    except Exception as e:
        # Fallback: Trả về đường thẳng nếu không tìm được đường trong mạng lưới liên thông
        return {
            "status": "partial",
            "path": [[request.start_lat, request.start_lon], [request.end_lat, request.end_lon]],
            "distance_m": 0,
            "time_mins": 0,
            "msg": "No path in road network, showing direct line"
        }

if __name__ == "__main__":
    import uvicorn
    # Chạy FastAPI App trên cổng 8000
    uvicorn.run(app, host="0.0.0.0", port=8000)
