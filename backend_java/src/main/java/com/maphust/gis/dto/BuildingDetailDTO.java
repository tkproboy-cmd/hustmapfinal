package com.maphust.gis.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BuildingDetailDTO {
    private String id;
    private String name;
    private String type;
    private String imageUrl;
    private String description;
    private Map<String, Map<String, List<String>>> floors; // Map of Floor -> Map of RoomType -> List of Rooms
    private List<String> facilities; // List of facilities like "Wifi", "Parking", etc.
}
