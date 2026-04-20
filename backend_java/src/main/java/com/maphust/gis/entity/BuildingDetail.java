package com.maphust.gis.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

import java.util.List;
import java.util.Map;

@Entity
@Table(name = "building_details")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BuildingDetail {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "building_name", unique = true, nullable = false)
    private String buildingName;

    @Column(name = "image_url", columnDefinition = "TEXT")
    private String imageUrl;

    @Column(columnDefinition = "TEXT")
    private String description;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "floors_json")
    private Map<String, Map<String, List<String>>> floors;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "facilities_json")
    private List<String> facilities;
}
