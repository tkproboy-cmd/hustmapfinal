# 🗺️ HUST Map - Hệ thống Bản đồ & Chỉ đường Nội bộ

Chào mừng bạn đến với dự án HUST Map. Đây là hệ thống bản đồ thông minh được thiết kế riêng cho trường Đại học Bách Khoa Hà Nội với các tính năng: Tìm kiếm địa điểm, Chỉ đường đi bộ tối ưu và quản lý dữ liệu GIS chuyên nghiệp.

---

## 🏗️ 1. Kiến trúc Hệ thống (Architecture)

Dự án được xây dựng theo mô hình **Microservices** phân tách rõ rệt:

1. **Frontend (React + Leaflet)**: Giao diện tương tác người dùng, xử lý hiển thị bản đồ và vẽ đường đi.
2. **Backend Gateway (Java Spring Boot)**: Quản lý API, kết nối Database, lưu lịch sử tìm kiếm và điều phối yêu cầu.
3. **Algorithm Engine (Python FastAPI)**: Trái tim của hệ thống, xử lý các thuật toán GIS phức tạp (A*, Snapping, Graph processing).
4. **Database (PostgreSQL + PostGIS)**: Lưu trữ dữ liệu không gian (Spatial data) và dữ liệu nghiệp vụ.

---

## 🚀 2. Hướng dẫn Khởi động Dự án (Setup Guide)

Vui lòng thực hiện theo đúng thứ tự các bước sau đây:

### Bước 1: Chuẩn bị Cơ sở dữ liệu

* Cài đặt **PostgreSQL** và extension **PostGIS**.
* Tạo database tên là `hust_map`.
* Chạy file khởi tạo: `database/setup.sql`.

### Bước 2: Nạp dữ liệu của khách (ETL)

Dữ liệu chuẩn của khách nằm trong `hust_map/*.geojson`.

```bash
1.  **Nạp mạng lưới đường xá**: `python scripts/etl.py`
2.  **Sinh thông tin tòa nhà**: `python scripts/generate_full_metadata.py`
3.  **Nạp thông tin chi tiết (ảnh, phòng)**: `python scripts/load_building_metadata.py`

```

*Lưu ý: Script này sẽ tự động xóa bảng cũ và tạo lại dữ liệu mới nhất.*

### Bước 3: Khởi động Python Algorithm Engine

```bash
cd algorithm_engine
pip install -r requirements.txt (nếu chưa cài)
python main.py
```

*Dịch vụ sẽ chạy tại: <http://localhost:8000>*

### Bước 4: Khởi động Java Backend

```bash
cd backend_java
mvn spring-boot:run
```

*Dịch vụ sẽ chạy tại: <http://localhost:8080>*

### Bước 5: Khởi động Frontend

```bash
cd frontend
npm install (nếu chưa cài)
npm run dev
```

*Truy cập tại: <http://localhost:5173>*

---

## 🧠 3. Giải thích Thuật toán Tìm đường

Hệ thống sử dụng tổ hợp các kỹ thuật GIS tiên tiến:

* **Đồ thị hóa (Graph Construction)**: Toàn bộ mạng lưới đường bộ được Python chuyển đổi thành một đồ thị toán học (Nodes & Edges).
* **Thuật toán A* (A-Star)**: Tìm kiếm đường đi ngắn nhất dựa trên trọng số độ dài và hệ số ưu tiên của từng loại đường.
* **Smart Snapping**: Khi bạn click vào một tòa nhà (không nằm trên đường), hệ thống sẽ tìm điểm gần nhất trên mạng lưới giao thông để bắt đầu lộ trình, giúp đường đi luôn bám sát thực tế.
* **Tọa độ chuẩn**: Toàn bộ hệ thống sử dụng hệ tọa độ **WGS84 (EPSG:4326)** chuẩn toàn cầu.

---

## 🛠️ 4. Quản lý cấu hình (.env)

Tất cả các thông số kết nối được quản lý tại file `.env` ở thư mục gốc:

* `DB_PASSWORD`: Mật khẩu Postgres của bạn.
* `ALGORITHM_ENGINE_URL`: Địa chỉ API Python.
* `BACKEND_API_URL`: Địa chỉ API Java.

---

> [!TIP]
> **Điểm đặc biệt**: Hệ thống này hỗ trợ cập nhật dữ liệu "nóng". Nếu khách hàng gửi thêm file GeoJSON mới, bạn chỉ cần ném vào thư mục `hust_map` và chạy lại `etl.py`, bản đồ sẽ tự cập nhật ngay lập tức mà không cần sửa code giao diện.

---
*Chúc bạn vận hành dự án thành công!*
