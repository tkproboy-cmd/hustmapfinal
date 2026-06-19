import json
import random

# Tọa độ giới hạn khuôn viên Đại học Bách Khoa Hà Nội (ước lượng)
MIN_LNG, MAX_LNG = 105.8410, 105.8475
MIN_LAT, MAX_LAT = 21.0010, 21.0075

def random_coord():
    """Tạo một điểm ngẫu nhiên trong khuôn viên HUST"""
    return [
        round(random.uniform(MIN_LNG, MAX_LNG), 6),
        round(random.uniform(MIN_LAT, MAX_LAT), 6)
    ]

def generate_air_quality():
    """Tạo dữ liệu điểm đo chất lượng không khí (Heatmap)"""
    features = []
    for i in range(15): # Tạo 15 điểm đo ảo
        aqi = random.randint(20, 180) # Trị số AQI
        status = "Tốt" if aqi < 50 else ("Khá" if aqi < 100 else "Kém")
        
        feature = {
            "type": "Feature",
            "properties": {
                "id": f"aq_station_{i}",
                "aqi": aqi,
                "status": status,
                "description": f"Trạm đo ảo số {i}"
            },
            "geometry": {
                "type": "Point",
                "coordinates": random_coord()
            }
        }
        features.append(feature)
        
    return {"type": "FeatureCollection", "features": features}

def generate_traffic():
    """Tạo dữ liệu giao thông nội khu ảo (Polylines)"""
    features = []
    for i in range(10): # 10 đoạn đường ngẫu nhiên
        # Một đoạn đường gồm 2-4 điểm nối nhau
        num_points = random.randint(2, 4)
        coords = [random_coord() for _ in range(num_points)]
        
        # Mức độ ùn tắc: 1 (Xanh - Thoáng), 2 (Vàng - Vừa), 3 (Đỏ - Tắc)
        congestion = random.choice([1, 1, 2, 2, 3]) 
        
        feature = {
            "type": "Feature",
            "properties": {
                "road_id": f"road_{i}",
                "congestion_level": congestion,
                "name": f"Đoạn đường nội bộ {i}"
            },
            "geometry": {
                "type": "LineString",
                "coordinates": coords
            }
        }
        features.append(feature)
        
    return {"type": "FeatureCollection", "features": features}

def generate_alerts():
    """Tạo dữ liệu khu vực cảnh báo/thi công (Polygons)"""
    features = []
    for i in range(3): # Tạo 3 khu vực đang thi công
        center = random_coord()
        # Tạo một hình vuông nhỏ quanh điểm trung tâm
        offset = 0.0005 
        polygon = [[
            [center[0] - offset, center[1] - offset],
            [center[0] + offset, center[1] - offset],
            [center[0] + offset, center[1] + offset],
            [center[0] - offset, center[1] + offset],
            [center[0] - offset, center[1] - offset] # Đóng polygon
        ]]
        
        feature = {
            "type": "Feature",
            "properties": {
                "alert_id": f"alert_{i}",
                "type": "construction",
                "message": "Khu vực đang thi công sửa chữa, vui lòng đi đường vòng."
            },
            "geometry": {
                "type": "Polygon",
                "coordinates": polygon
            }
        }
        features.append(feature)
        
    return {"type": "FeatureCollection", "features": features}

def save_json(data, filename):
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    print(f"Đã tạo thành công: {filename}")

if __name__ == "__main__":
    print("Bắt đầu tạo dữ liệu ảo (Mock Data) cho các Layer tại HUST...")
    
    # 1. Chất lượng không khí (Heatmap data)
    aq_data = generate_air_quality()
    save_json(aq_data, "mock_air_quality.json")
    
    # 2. Giao thông (Traffic line data)
    traffic_data = generate_traffic()
    save_json(traffic_data, "mock_traffic.json")
    
    # 3. Cảnh báo (Alerts/Construction polygons)
    alerts_data = generate_alerts()
    save_json(alerts_data, "mock_alerts.json")
    
    print("Hoàn tất! Các file JSON đã sẵn sàng để tích hợp vào mapHUST.")
