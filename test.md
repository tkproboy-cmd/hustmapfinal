BÁO CÁO KIẾN TRÚC VÀ CƠ SỞ DỮ LIỆU
HỆ THỐNG BẢN ĐỒ SỐ & TÌM ĐƯỜNG
1. Nguồn dữ liệu và Quy trình Tiền xử lý (Data ETL Pipeline)
Nguồn dữ liệu gốc (Raw Data): Hệ thống sử dụng dữ liệu không gian mở từ nền tảng OpenStreetMap (OSM). Dữ liệu nguyên thủy được truy vấn và trích xuất thông qua công cụ Overpass Turbo API, kết xuất dưới định dạng chuẩn GeoJSON.
Quy trình xử lý (ETL - Extract, Transform, Load):
1.1. Extract: Sử dụng Python (với các thư viện GeoPandas, Shapely) để đọc và phân rã các file GeoJSON thô (ví dụ: hust_building.geojson, road_cleaner_detail.geojson).
2.2. Transform (Làm sạch & Đồng bộ): Dữ liệu được làm sạch (Data Cleaning), lọc bỏ các Node/Way không cần thiết. Đảm bảo toàn bộ tọa độ tuân thủ hệ quy chiếu không gian (Spatial Reference System) chuẩn mực.
3.3. Load: Dữ liệu GeoJSON sau khi tinh chỉnh được nạp vào CSDL PostgreSQL thông qua các hàm mở rộng của PostGIS (ví dụ: ST_GeomFromGeoJSON).
2. Cấu trúc CSDL Không gian (Spatial Database & GIS Layers)
2.1. Hệ quy chiếu (Coordinate Reference System - CRS)
Lưu trữ dữ liệu (Storage CRS): Sử dụng hệ quy chiếu EPSG:4326 (WGS 84). Đây là tiêu chuẩn toàn cầu, biểu diễn bằng vĩ độ/kinh độ, tương thích hoàn toàn với các map engine ở Frontend (như Leaflet.js).
Xử lý tính toán (Projected CRS): Để tính toán khoảng cách vật lý (km/mét) chính xác, dữ liệu khi truy vấn trong PostGIS sẽ được ép kiểu (cast) sang kiểu GEOGRAPHY (tính toán khoảng cách trên mặt cầu Spheroid thực tế) thay vì kiểu GEOMETRY phẳng.
2.2. Tổ chức các lớp dữ liệu (Data Layers)
Bản đồ được phân tách thành các Layer chuyên biệt nhằm tối ưu hóa việc quản trị và truy vấn không gian:
1.building_layer (Lớp công trình): Nguồn từ hust_building.geojson. Kiểu dữ liệu MULTIPOLYGON. Lưu trữ hình học của tòa nhà, phục vụ hiển thị và điểm đến.
2.poi_layer (Lớp điểm tiện ích): Nguồn từ parking_clean.geojson, tree_point.geojson. Kiểu dữ liệu POINT. Lưu vị trí bãi xe, cây xanh, cổng trường.
3.road_layer (Lớp mạng lưới giao thông) - Core Routing: Nguồn từ road_cleaner_detail.geojson. Kiểu dữ liệu MULTILINESTRING. Đây là mạng lưới các đoạn đường (Edges) và nút giao thông (Nodes). Lớp này chứa các thuộc tính như chiều dài (length_m), và trọng số (weight). Thuật toán tìm đường hoàn toàn dựa trên lớp road_layer này.
3. Kiến trúc Microservices & Logic Tìm đường
Frontend (React.js + Leaflet.js): Đảm nhận vai trò hiển thị (Render) các Layer nhận được từ API và hiển thị Polyline chỉ đường.
Backend (Java Spring Boot): Đóng vai trò Gateway, xử lý các nghiệp vụ cơ bản, CRUD thông tin tòa nhà và ghi nhận lịch sử tìm kiếm.
Algorithm Engine (Python FastAPI):
Tiếp nhận tọa độ (A, B) từ hệ thống.
Sử dụng hàm ST_ClosestPoint của PostGIS để thực hiện "Snapping" (Bắt điểm) tọa độ A và B vào Nút (Node) khả dụng gần nhất trên road_layer.
Dựng đồ thị (Graph) bằng thư viện NetworkX.
Thực thi thuật toán A-Star (A*) với hàm Heuristic là khoảng cách Haversine để tính toán không gian, sinh ra chuỗi tọa độ lộ trình tối ưu nhất.
4. Thiết kế Database Schema (ERD)
Lược đồ CSDL tập trung vào quản lý dữ liệu không gian và lịch sử truy vấn:
Table search_histories:
id (UUID, PK)
session_ip (Varchar) - Định danh lượt truy cập ẩn danh.
start_location (Varchar/Tên địa điểm)
end_location (Varchar)
route_distance_meters (Double)
created_at (Timestamp)
Table spatial_entities: Lưu trữ metadata phân lớp của các đối tượng không gian.
5. Thiết kế Hướng đối tượng (Class Diagram / OOP)
1.Chiến lược Khóa chính: Toàn bộ Entity sử dụng UUID để đảm bảo tính toàn vẹn và đồng bộ hóa dễ dàng với NetworkX.
2.Interface (Giao diện chuẩn):
ISpatialFeature: Định nghĩa hàm getGeometry() để truy xuất tọa độ.
IRoutable: Yêu cầu hàm getWeight(), getDistance() cho đồ thị đường đi.
3.Tính Kế thừa (Inheritance):
BaseMapEntity: Lớp trừu tượng định nghĩa các thuộc tính cơ bản (id, name, geom).
Building: Kế thừa BaseMapEntity, lưu thông tin công trình.
RoadSegment: Kế thừa BaseMapEntity và thực thi IRoutable cho mạng lưới giao thông.