# 🌏 Hướng Dẫn Cài Đặt và Vận Hành Hệ Thống HUST Map

Chào mừng bạn đến với dự án **HUST Map**. Đây là hệ thống bản đồ số tích hợp chỉ đường và tra cứu thông tin tòa nhà dành cho Đại học Bách Khoa Hà Nội.

## 📋 1. Yêu cầu Hệ thống
Trước khi cài đặt, hãy đảm bảo máy tính đã có các thành phần sau:
- **Java JDK 17** (hoặc mới hơn)
- **Node.js 18.x** (hoặc mới hơn) & **NPM**
- **Python 3.10** (hoặc mới hơn)
- **PostgreSQL 14+** kèm với extension **PostGIS** (Bắt buộc để xử lý bản đồ).

---

## 🏗️ 2. Thiết lập Cơ sở dữ liệu
1.  **Tạo Database**: Tạo một cơ sở dữ liệu mới trong PostgreSQL (ví dụ: `map_hust_db`).
2.  **Kích hoạt PostGIS**: Mở Query Tool và chạy lệnh sau:
    ```sql
    CREATE EXTENSION postgis;
    ```
3.  **Cấu hình Môi trường**: Tạo file `.env` tại thư mục gốc của dự án với nội dung:
    ```env
    DB_HOST=localhost
    DB_PORT=5432
    DB_NAME=map_hust_db
    DB_USER=postgres
    DB_PASSWORD=mật_khẩu_của_bạn
    ```

---

## 📦 3. Cài đặt các thành phần

### A. Python & Algorithm Engine
Mở terminal tại thư mục gốc dự án:
```bash
pip install -r requirements.txt
```

### B. Frontend (Giao diện)
```bash
cd frontend
npm install
```

---

## 💾 4. Nạp Dữ liệu Bản đồ (Thực hiện lần đầu)
Bạn cần nạp dữ liệu vào Database theo thứ tự chính xác sau:
1.  **Nạp mạng lưới đường xá**: `python scripts/etl.py`
2.  **Sinh thông tin tòa nhà**: `python scripts/generate_full_metadata.py`
3.  **Nạp thông tin chi tiết (ảnh, phòng)**: `python scripts/load_building_metadata.py`

---

## 🚀 5. Khởi chạy Ứng dụng
Hệ thống cần 3 dịch vụ chạy đồng thời. Hãy mở 3 cửa sổ Terminal riêng biệt:

### Cửa sổ 1: Algorithm Engine (Xử lý chỉ đường)
Dịch vụ này chạy các thuật toán tìm đường trên nền Python FastAPI.
```bash
cd algorithm_engine
python main.py
```
*(Dịch vụ sẽ chạy tại: http://localhost:8000)*

### Cửa sổ 2: Backend API (Quản lý dữ liệu)
Kết nối với Database và cung cấp dữ liệu cho Frontend.
- Mở thư mục `backend_java` bằng IntelliJ hoặc VS Code.
- Chạy file `com.maphust.gis.GisApplication.java`.

### Cửa sổ 3: Frontend (Giao diện người dùng)
```bash
cd frontend
npm run dev
```
*(Truy cập ứng dụng tại: http://localhost:5173)*

---

## 🛠️ Xử lý lỗi thường gặp
- **Lỗi chỉ đường**: Đảm bảo 'Algorithm Engine' đã được chạy trước khi bấm chỉ đường trên Web.
- **Lỗi không thấy tòa nhà**: Đảm bảo bạn đã thực hiện đầy đủ các bước nạp dữ liệu ở mục 4.
- **Lỗi kết nối DB**: Kiểm tra lại thông tin trong file `.env` đã khớp với PostgreSQL của bạn chưa.

---
*Chúc bạn có trải nghiệm tuyệt vời với HUST Map!*
