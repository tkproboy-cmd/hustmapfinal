import json
import os

# Danh sách các file GeoJSON cần quét để lấy danh sách tên địa điểm
files_to_scan = [
    r'.\mapHUST\hust_map\hust_building.geojson',
    r'.\mapHUST\hust_map\parking_clean.geojson'
]

all_buildings = []

# Bước 1: Trích xuất toàn bộ tên và loại đối tượng từ các file GeoJSON
for file_path in files_to_scan:
    if not os.path.exists(file_path):
        continue
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
        for feature in data['features']:
            props = feature.get('properties', {})
            name = props.get('name')
            # Ưu tiên lấy thuộc tính 'building', nếu không có lấy 'amenity_type'
            b_type = props.get('building') or props.get('amenity_type') or 'university'
            
            if name and name.strip():
                all_buildings.append({
                    "name": name.strip(),
                    "type": b_type
                })

# Bước 2: Loại bỏ các tên bị trùng lặp trong danh sách
seen = set()
unique_buildings = []
for b in all_buildings:
    if b['name'] not in seen:
        unique_buildings.append(b)
        seen.add(b['name'])

print(f"Tìm thấy {len(unique_buildings)} tòa nhà/địa điểm có tên.")

# Bước 3: Định nghĩa kho ảnh Mockup cho từng loại công trình (Fallback Images)
images = {
    "university": "https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg",
    "dormitory": "https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3",
    "parking": "https://tse2.mm.bing.net/th/id/OIP.EGCs9bBj_s2HVYmdUmSEVgHaE7?rs=1&pid=ImgDetMain&o=7&rm=3",
    "sports_hall": "https://tse2.mm.bing.net/th/id/OIP.KyeOz_7ZKoFgo5eVCFuQSAHaEJ?rs=1&pid=ImgDetMain&o=7&rm=3",
    "library": "https://th.bing.com/th/id/R.ff7a15c3eb3a3601cb194e4ecb55fd20?rik=gnsGvTmU8aTufw&riu=http%3a%2f%2fthanhgiong.vn%2fuploads%2f2019%2f09%2f13%2f1_51.jpg&ehk=fyScRaG5NHTPH07bcGKOVVoUYw05fM3e%2bptCvK4o0Qw%3d&risl=&pid=ImgRaw&r=0"
}

# Ảnh thực tế các địa điểm nổi tiếng trong ĐH Bách Khoa
SPECIFIC_IMAGES = {
    "Thư viện Tạ Quang Bửu": "https://library.hust.edu.vn/sites/default/files/1308122022.jpg",
    "Tòa nhà C1": "https://tse1.mm.bing.net/th/id/OIP.U_yOckjvHztbUILcY4KiDAHaFJ?rs=1&pid=ImgDetMain&o=7&rm=3",
    "Highlands Coffee": "data:image/jpeg;base64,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",
    "Cổng Parabol": "https://global-uploads.webflow.com/60af8c708c6f35480d067652/6238a43a31c951364b5d872d_cong-parobol-cua-truong-bach-khoa-ha-noi-nam-tren-duong-nao-1.jpeg",
    "Hội trường C2": "https://hust.edu.vn/uploads/sys/news/2025_03/20250316-cbo_4496.jpg",
    "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa": "https://scontent.fdad1-4.fna.fbcdn.net/v/t39.30808-6/626301146_1432944735201471_5790711304904123278_n.jpg?stp=cp6_dst-jpg_tt6&cstp=mx1536x2048&ctp=s1536x2048&_nc_cat=105&ccb=1-7&_nc_sid=833d8c&_nc_ohc=6OaCx_K7RjgQ7kNvwHureoq&_nc_oc=AdpaGvcftvm-XDQ3f1lnaVJ9BprYZkOvy5y9pEBPQX1vyikoNmGd1wrHJx2MJ3mLWCM&_nc_zt=23&_nc_ht=scontent.fdad1-4.fna&_nc_gid=PaMMFTanoCNgBNDYu9QSdA&_nc_ss=7b2a8&oh=00_Af9VeT3sOvVXA_dX5WOlvN1EhiLRl6y8OzRFYQYlMzKWrQ&oe=6A2E09E3",
    "Sân vận động Bách Khoa": "https://hust.edu.vn/uploads/sys/news/2022/09/20220922-dsc-1067.650962.30501.jpg"
}

# Bước 4: Tạo dữ liệu Mock Metadata (mô tả, số tầng, phòng học giả lập) cho từng tòa nhà
mock_metadata = []

for b in unique_buildings:
    name = b['name']
    b_type = b['type']
    
    # 4.1. Phân loại tòa nhà dựa trên từ khóa trong tên để xác định quy mô (số tầng)
    floor_count = 3 # Mặc định 3 tầng
    category = "ACADEMIC" # Mặc định là khu học tập
    
    if "Ký túc xá" in name or "KTX" in name or name.startswith("B10") or name.startswith("B13"):
        floor_count = 5
        category = "DORMITORY"
    elif "Thư viện" in name:
        floor_count = 10
        category = "LIBRARY"
    elif "Parking" in b_type or "Nhà xe" in name or "Bãi đỗ" in name:
        floor_count = 1
        category = "PARKING"
    elif "nhà ăn" in name.lower() or "căng tin" in name.lower() or "highlands" in name.lower() or "food" in name.lower():
        floor_count = 1
        category = "SERVICE"
    elif "thi đấu" in name.lower() or "sân vận động" in name.lower():
        floor_count = 1
        category = "SPORTS"
    elif "C1" == name or "C2" == name:
        floor_count = 4
        category = "ADMIN"

    # 4.2. Xử lý ảnh (Ưu tiên ảnh thực tế nếu khớp tên, nếu không lấy ảnh theo nhóm)
    img = None
    for key, url in SPECIFIC_IMAGES.items():
        if key.lower() in name.lower():
            img = url
            break
    if not img:
        img = images.get(b_type, images["university"])

    # 4.3. Sinh cấu trúc phòng học giả lập cho từng tầng dựa trên Category
    floors = {}
    for f in range(1, floor_count + 1):
        rooms_by_type = {}
        
        if category == "ACADEMIC":
            rooms_by_type["Phòng học"] = [f"{name}-{f}01", f"{name}-{f}02", f"{name}-{f}03"]
            rooms_by_type["Phòng thí nghiệm"] = [f"Lab {name}-{f}04", f"Lab {name}-{f}05"]
            rooms_by_type["Văn phòng"] = [f"Phòng Viện {f}06"]
        elif category == "DORMITORY":
            rooms_by_type["Phòng ở sinh viên"] = [f"Phòng {f}01", f"Phòng {f}02", f"Phòng {f}03", f"Phòng {f}04"]
            rooms_by_type["Phòng tự học"] = [f"Tự học tầng {f}"]
            rooms_by_type["Văn phòng quản lý"] = [f"Quản lý {f}00"]
        elif category == "PARKING":
            rooms_by_type["Khu vực để xe"] = [f"Khu A (Xe máy)", f"Khu B (Ô tô)", f"Khu C (Xe đạp)"]
            rooms_by_type["Trạm kiểm soát"] = ["Cổng vào", "Cổng ra"]
        elif category == "LIBRARY":
            rooms_by_type["Phòng đọc"] = [f"Phòng đọc {f}01", f"Tự học {f}02"]
            rooms_by_type["Kho sách"] = [f"Kho {f}03", f"Lưu trữ {f}04"]
            if f > 5: rooms_by_type["Phòng hội thảo"] = [f"Hội thảo {f}00"]
        elif category == "SERVICE":
            rooms_by_type["Khu vực khách"] = ["Sảnh chính", "Bàn ngoài trời"]
            rooms_by_type["Quầy phục vụ"] = ["Quầy bar", "Quầy thanh toán"]
        elif category == "SPORTS":
            rooms_by_type["Sân thi đấu"] = ["Sân chính", "Khán đài A", "Khán đài B"]
            rooms_by_type["Phòng thay đồ"] = ["Nam", "Nữ"]
        elif category == "ADMIN":
            rooms_by_type["Văn phòng hành chính"] = [f"Phòng {f}01", f"Tiếp khách {f}02"]
            rooms_by_type["Phòng họp"] = [f"Họp hội đồng tầng {f}"]

        floors[f"Tầng {f}"] = rooms_by_type

    # Bước 5: Đóng gói toàn bộ metadata của tòa nhà
    mock_metadata.append({
        "building_name": name,
        "image_url": img,
        "description": f"Đây là {name} thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.",
        "floors": floors,
        "facilities": ["Wifi", "Bảo vệ", "An ninh 24/7"]
    })

# Lưu kết quả cuối cùng vào file JSON để Backend Java sử dụng thông qua SQL nạp dữ liệu
output_path = r'.\hust_map\buildings_metadata.json'
with open(output_path, 'w', encoding='utf-8') as f:
    json.dump(mock_metadata, f, ensure_ascii=False, indent=4)

print("✅ Đã cập nhật buildings_metadata.json với toàn bộ danh sách tòa nhà thực tế!")
