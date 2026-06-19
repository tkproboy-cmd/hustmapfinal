# analyze_data.py
import json

# Script dùng để thống kê các trường thuộc tính có trong file GeoJSON
file_path = r'.\hust_map\hust_building.geojson'
with open(file_path, 'r', encoding='utf-8') as f:
    data = json.load(f)

all_properties = {}
# Duyệt qua từng Feature để thu thập tất cả các Key (trường thông tin)
for feature in data['features']:
    props = feature.get('properties', {})
    for key, value in props.items():
        if key not in all_properties:
            all_properties[key] = []
        # Lưu lại một vài giá trị mẫu để người dùng hình dung dữ liệu trong trường đó
        if value not in all_properties[key] and len(all_properties[key]) < 5:
            all_properties[key].append(value)

print("--- THỐNG KÊ TOÀN BỘ TRƯỜNG DỮ LIỆU ---")
for key, samples in all_properties.items():
    print(f"Trường '{key}': Ví dụ giá trị -> {samples}")

# Tìm kiếm tòa nhà có nhiều thông tin chi tiết nhất để làm mẫu (Sample Feature)
max_props = 0
special_building = None
for feature in data['features']:
    if len(feature['properties']) > max_props:
        max_props = len(feature['properties'])
        special_building = feature['properties']

print("\n--- TOÀ NHÀ CÓ NHIỀU THÔNG TIN NHẤT ---")
print(special_building)
