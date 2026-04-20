package com.maphust.gis.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.CrossOrigin;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/map")
@CrossOrigin(origins = "*")
public class MapDataController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @GetMapping("/layers")
    public Map<String, Object> getMapLayers() {
        Map<String, Object> allLayers = new HashMap<>();

        // Helper function to query GeoJSON
        allLayers.put("buildings", queryGeoJson("SELECT id, name, building_type, geom FROM building_layer"));
        allLayers.put("roads", queryGeoJson("SELECT id, name, geom FROM road_layer"));
        allLayers.put("grass", queryGeoJson("SELECT id, type, geom FROM landscape_layer WHERE type = 'grass'"));
        allLayers.put("trees", queryGeoJson("SELECT id, type, geom FROM landscape_layer WHERE type = 'tree'"));
        allLayers.put("water", queryGeoJson("SELECT id, name, geom FROM water_layer"));
        allLayers.put("base", queryGeoJson("SELECT id, geom FROM base_layer"));
        allLayers.put("parking", queryGeoJson("SELECT id, name, amenity_type, geom FROM poi_layer WHERE amenity_type = 'parking'"));

        return allLayers;
    }

    @GetMapping("/search")
    public List<Map<String, Object>> searchPlaces() {
        // SQL query kết hợp tên tòa nhà và mock các phòng học trọng điểm
        // Cần ép kiểu id::text để đồng nhất với các chuỗi mock 'room-x'
        String sql = "SELECT id::text, name, ST_Y(ST_Centroid(geom)) as lat, ST_X(ST_Centroid(geom)) as lon " +
                     "FROM (SELECT id, name, geom FROM building_layer UNION ALL SELECT id, name, geom FROM poi_layer) t " +
                     "WHERE name IS NOT NULL AND name != '' " +
                     "UNION ALL " +
                     "SELECT 'room-1' as id, 'Phòng 101 - D3' as name, 21.0047 as lat, 105.8450 as lon " +
                     "UNION ALL " +
                     "SELECT 'room-2' as id, 'Phòng 202 - D3' as name, 21.0047 as lat, 105.8450 as lon " +
                     "UNION ALL " +
                     "SELECT 'room-3' as id, 'Phòng 201 - C1' as name, 21.0068 as lat, 105.8427 as lon " +
                     "UNION ALL " +
                     "SELECT 'room-4' as id, 'Phòng mượn sách - Thư viện TQB' as name, 21.0045 as lat, 105.8426 as lon";
        return jdbcTemplate.queryForList(sql);
    }

    private String queryGeoJson(String subQuery) {
        try {
            String sql = "SELECT json_build_object('type', 'FeatureCollection', 'features', " +
                         "COALESCE(json_agg(ST_AsGeoJSON(t.*)::json), '[]'::json)) " +
                         "FROM (" + subQuery + ") t";
            return jdbcTemplate.queryForObject(sql, String.class);
        } catch (Exception e) {
            return "{\"type\": \"FeatureCollection\", \"features\": []}";
        }
    }
}
