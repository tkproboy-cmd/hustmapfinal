import json
import os

files_to_scan = [
    r'd:\code_khach_hang\Lamnhatkhoi_code\mapHUST\hust_map\hust_building.geojson',
    r'd:\code_khach_hang\Lamnhatkhoi_code\mapHUST\hust_map\parking_clean.geojson'
]

all_buildings = []

for file_path in files_to_scan:
    if not os.path.exists(file_path):
        continue
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
        for feature in data['features']:
            props = feature.get('properties', {})
            name = props.get('name')
            b_type = props.get('building') or props.get('amenity_type') or 'university'
            
            if name and name.strip():
                all_buildings.append({
                    "name": name.strip(),
                    "type": b_type
                })

# Loại bỏ trùng lặp
seen = set()
unique_buildings = []
for b in all_buildings:
    if b['name'] not in seen:
        unique_buildings.append(b)
        seen.add(b['name'])

print(f"Tìm thấy {len(unique_buildings)} tòa nhà/địa điểm có tên.")

# Tạo Mock Data tự động cho tất cả
mock_metadata = []

# Ảnh chung (fallback - dùng ảnh campus thật của HUST)
images = {
    "university": "https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg",
    "dormitory": "https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3",
    "parking": "https://tse2.mm.bing.net/th/id/OIP.EGCs9bBj_s2HVYmdUmSEVgHaE7?rs=1&pid=ImgDetMain&o=7&rm=3",
    "sports_hall": "https://tse2.mm.bing.net/th/id/OIP.KyeOz_7ZKoFgo5eVCFuQSAHaEJ?rs=1&pid=ImgDetMain&o=7&rm=3",
    "library": "https://th.bing.com/th/id/R.ff7a15c3eb3a3601cb194e4ecb55fd20?rik=gnsGvTmU8aTufw&riu=http%3a%2f%2fthanhgiong.vn%2fuploads%2f2019%2f09%2f13%2f1_51.jpg&ehk=fyScRaG5NHTPH07bcGKOVVoUYw05fM3e%2bptCvK4o0Qw%3d&risl=&pid=ImgRaw&r=0"
}

# Ảnh thực tế các địa điểm nổi bật trong HUST
SPECIFIC_IMAGES = {
    "Thư viện Tạ Quang Bửu": "https://library.hust.edu.vn/sites/default/files/1308122022.jpg",
    "Tòa nhà C1": "https://tse1.mm.bing.net/th/id/OIP.U_yOckjvHztbUILcY4KiDAHaFJ?rs=1&pid=ImgDetMain&o=7&rm=3",
    "Highlands Coffee": "https://images.foody.vn/res/g1/4096/prof/s640x400/foody-mobile-highlands-coffee-ha-no-140515152336.jpg",
    "Cổng Parabol": "https://global-uploads.webflow.com/60af8c708c6f35480d067652/6238a43a31c951364b5d872d_cong-parobol-cua-truong-bach-khoa-ha-noi-nam-tren-duong-nao-1.jpeg",
    "Hội trường C2": "https://hust.edu.vn/uploads/sys/news/2025_03/20250316-cbo_4496.jpg",
    "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa": "https://eduhub.vn/wp-content/uploads/2025/06/bach-khoa-2-768x512.jpg",
    "Sân vận động Bách Khoa": "https://hust.edu.vn/uploads/sys/news/2022/09/20220922-dsc-1067.650962.30501.jpg"
}

for b in unique_buildings:
    name = b['name']
    b_type = b['type']
    
    # 1. Xác định quy mô (số tầng) và loại tòa nhà
    floor_count = 3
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

    # 2. Xử lý ảnh (Ưu tiên mapping thực tế)
    img = None
    for key, url in SPECIFIC_IMAGES.items():
        if key.lower() in name.lower():
            img = url
            break
    if not img:
        img = images.get(b_type, images["university"])

    # 3. Sinh phòng thực tế theo Category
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

    mock_metadata.append({
        "building_name": name,
        "image_url": img,
        "description": f"Đây là {name} thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.",
        "floors": floors,
        "facilities": ["Wifi", "Bảo vệ", "An ninh 24/7"]
    })

with open(r'd:\code_khach_hang\Lamnhatkhoi_code\mapHUST\hust_map\buildings_metadata.json', 'w', encoding='utf-8') as f:
    json.dump(mock_metadata, f, ensure_ascii=False, indent=4)

print("✅ Đã cập nhật buildings_metadata.json với toàn bộ danh sách tòa nhà thực tế!")
