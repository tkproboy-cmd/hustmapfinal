import json
import os
import psycopg2
from dotenv import load_dotenv

# Load cấu hình từ file .env ở thư mục gốc
load_dotenv(os.path.join(os.path.dirname(__file__), '..', '.env'))

def load_metadata():
    """
    Nạp dữ liệu mô tả tòa nhà (metadata) từ file JSON vào bảng building_details.
    Dữ liệu này bao gồm: Ảnh, Mô tả, Sơ đồ tầng (JSON), Tiện ích (JSON).
    """
    conn = None # Khởi tạo biến connection
    try:
        # 1. Thiết lập kết nối đến cơ sở dữ liệu PostgreSQL
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST'),
            port=os.getenv('DB_PORT'),
            database=os.getenv('DB_NAME'),
            user=os.getenv('DB_USER'),
            password=os.getenv('DB_PASSWORD')
        )
        cur = conn.cursor()

        # 2. Đọc dữ liệu từ file JSON metadata đã được sinh ra trước đó
        json_path = os.path.join(os.path.dirname(__file__), '..', 'hust_map', 'buildings_metadata.json')
        with open(json_path, 'r', encoding='utf-8') as f:
            metadata = json.load(f)

        print(f"Bắt đầu nạp {len(metadata)} bản ghi metadata...")

        # 3. Làm mới bảng: Xóa toàn bộ dữ liệu cũ trước khi nạp mới (TRUNCATE)
        cur.execute("TRUNCATE TABLE building_details")

        # 4. Duyệt qua từng tòa nhà và nạp vào Database
        for item in metadata:
            cur.execute(
                """
                INSERT INTO building_details (building_name, image_url, description, floors_json, facilities_json)
                VALUES (%s, %s, %s, %s, %s)
                """,
                (
                    item['building_name'],
                    item['image_url'],
                    item['description'],
                    # Chuyển đổi dict sang chuỗi JSON để lưu vào cột kiểu JSONB
                    json.dumps(item['floors'], ensure_ascii=False),
                    json.dumps(item['facilities'], ensure_ascii=False)
                )
            )

        # 5. Xác nhận thay đổi (Commit)
        conn.commit()
        print("✅ Đã nạp dữ liệu thành công vào database!")
        
    except Exception as e:
        # Xử lý nếu có lỗi trong quá trình nạp
        print(f"❌ Lỗi khi nạp dữ liệu: {e}")
    finally:
        # Luôn đóng kết nối dù thành công hay thất bại
        if conn:
            cur.close()
            conn.close()

if __name__ == "__main__":
    load_metadata()
