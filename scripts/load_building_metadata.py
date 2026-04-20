import json
import os
import psycopg2
from dotenv import load_dotenv

# Load cấu hình từ file .env
load_dotenv(os.path.join(os.path.dirname(__file__), '..', '.env'))

def load_metadata():
    try:
        # Kết nối Database
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST'),
            port=os.getenv('DB_PORT'),
            database=os.getenv('DB_NAME'),
            user=os.getenv('DB_USER'),
            password=os.getenv('DB_PASSWORD')
        )
        cur = conn.cursor()

        # Đọc dữ liệu từ JSON
        json_path = os.path.join(os.path.dirname(__file__), '..', 'hust_map', 'buildings_metadata.json')
        with open(json_path, 'r', encoding='utf-8') as f:
            metadata = json.load(f)

        print(f"Bắt đầu nạp {len(metadata)} bản ghi metadata...")

        # Xóa dữ liệu cũ (tuỳ chọn, ở đây chọn xóa để làm mới hoàn toàn)
        cur.execute("TRUNCATE TABLE building_details")

        # Nạp dữ liệu mới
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
                    json.dumps(item['floors'], ensure_ascii=False),
                    json.dumps(item['facilities'], ensure_ascii=False)
                )
            )

        conn.commit()
        print("✅ Đã nạp dữ liệu thành công vào database!")
        
    except Exception as e:
        print(f"❌ Lỗi khi nạp dữ liệu: {e}")
    finally:
        if conn:
            cur.close()
            conn.close()

if __name__ == "__main__":
    load_metadata()
