-- Giai đoạn 1: Thiết lập Cơ sở dữ liệu Không gian (PostGIS)
-- Kích hoạt tiện ích mở rộng PostGIS
CREATE EXTENSION IF NOT EXISTS postgis;

-- 1. Bảng lưu trữ Tòa nhà (building_layer)
CREATE TABLE IF NOT EXISTS building_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    osm_id TEXT,
    name VARCHAR(255),
    building_type TEXT,
    geom GEOMETRY(MultiPolygon, 4326)
);

-- 2. Bảng lưu trữ Mạng lưới giao thông (road_layer)
CREATE TABLE IF NOT EXISTS road_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255),
    geom GEOMETRY(MultiLineString, 4326),
    length_m DOUBLE PRECISION,
    weight DOUBLE PRECISION
);

-- 3. Bảng lưu trữ Điểm tiện ích (poi_layer)
CREATE TABLE IF NOT EXISTS poi_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    osm_id TEXT,
    name VARCHAR(255),
    amenity_type TEXT,
    geom GEOMETRY(Point, 4326)
);

-- 5. Bảng lưu trữ Cây xanh & Thảm cỏ (landscape_layer)
CREATE TABLE IF NOT EXISTS landscape_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    type TEXT, -- 'grass', 'tree', etc.
    geom GEOMETRY(GEOMETRY, 4326)
);

-- 6. Bảng lưu trữ Mặt hồ (water_layer)
CREATE TABLE IF NOT EXISTS water_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255),
    geom GEOMETRY(MultiPolygon, 4326)
);

-- 7. Bảng lưu trữ Nền bản đồ (base_layer)
CREATE TABLE IF NOT EXISTS base_layer (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    geom GEOMETRY(MultiPolygon, 4326)
);

-- 4. Bảng lưu trữ Lịch sử tìm kiếm (search_histories)
CREATE TABLE IF NOT EXISTS search_histories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_ip VARCHAR(50),
    start_location VARCHAR(255),
    end_location VARCHAR(255),
    route_distance_meters DOUBLE PRECISION,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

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


-- Tạo Index không gian để tối ưu truy vấn
CREATE INDEX idx_building_geom ON building_layer USING GIST (geom);
CREATE INDEX idx_road_geom ON road_layer USING GIST (geom);
CREATE INDEX idx_poi_geom ON poi_layer USING GIST (geom);
CREATE INDEX idx_landscape_geom ON landscape_layer USING GIST (geom);
CREATE INDEX idx_water_geom ON water_layer USING GIST (geom);
CREATE INDEX idx_base_geom ON base_layer USING GIST (geom);
