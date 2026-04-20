-- Bảng lưu trữ thông tin chi tiết mở rộng cho các tòa nhà
CREATE TABLE IF NOT EXISTS building_details (
    id SERIAL PRIMARY KEY,
    building_name VARCHAR(255) UNIQUE NOT NULL, -- Tên tòa nhà để liên kết (VD: 'D3', 'C1')
    image_url TEXT,                              -- Link ảnh tòa nhà
    description TEXT,                            -- Mô tả chi tiết
    floors_json JSONB,                          -- Lưu cấu trúc tầng/phòng (JSON)
    facilities_json JSONB,                      -- Lưu danh sách tiện ích (JSON)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index để tìm kiếm nhanh theo tên tòa nhà
CREATE INDEX IF NOT EXISTS idx_building_name ON building_details(building_name);
