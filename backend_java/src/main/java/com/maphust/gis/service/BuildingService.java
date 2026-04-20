package com.maphust.gis.service;

import com.maphust.gis.dto.BuildingDetailDTO;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class BuildingService {

    private final com.maphust.gis.repository.BuildingDetailRepository buildingDetailRepository;

    public BuildingService(com.maphust.gis.repository.BuildingDetailRepository buildingDetailRepository) {
        this.buildingDetailRepository = buildingDetailRepository;
    }

    public com.maphust.gis.dto.BuildingDetailDTO getBuildingDetail(String name) {
        return buildingDetailRepository.findByBuildingName(name)
                .map(entity -> com.maphust.gis.dto.BuildingDetailDTO.builder()
                        .id(entity.getId().toString())
                        .name(entity.getBuildingName())
                        .type("Tòa nhà đại học")
                        .imageUrl(entity.getImageUrl())
                        .description(entity.getDescription())
                        .floors(entity.getFloors())
                        .facilities(entity.getFacilities())
                        .build())
                .orElseGet(() -> com.maphust.gis.dto.BuildingDetailDTO.builder()
                        .name(name)
                        .type("Tòa nhà đại học")
                        .imageUrl("https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80")
                        .description("Thông tin đang được cập nhật cho tòa nhà này.")
                        .floors(Map.of("Tổng quan", Map.of("Thông tin", List.of("Thông tin phòng học đang được cập nhật"))))
                        .facilities(List.of("Thông tin tiện ích đang cập nhật"))
                        .build());
    }
}
