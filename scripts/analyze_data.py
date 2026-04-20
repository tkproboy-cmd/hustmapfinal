import json

file_path = r'd:\code_khach_hang\Lamnhatkhoi_code\mapHUST\hust_map\hust_building.geojson'
with open(file_path, 'r', encoding='utf-8') as f:
    data = json.load(f)

all_properties = {}
for feature in data['features']:
    props = feature.get('properties', {})
    for key, value in props.items():
        if key not in all_properties:
            all_properties[key] = []
        if value not in all_properties[key] and len(all_properties[key]) < 5:
            all_properties[key].append(value)

print("--- THỐNG KÊ TOÀN BỘ TRƯỜNG DỮ LIỆU ---")
for key, samples in all_properties.items():
    print(f"Trường '{key}': Ví dụ giá trị -> {samples}")

# Kiểm tra xem có toà nhà nào đặc biệt có nhiều thông tin không
max_props = 0
special_building = None
for feature in data['features']:
    if len(feature['properties']) > max_props:
        max_props = len(feature['properties'])
        special_building = feature['properties']

print("\n--- TOÀ NHÀ CÓ NHIỀU THÔNG TIN NHẤT ---")
print(special_building)
