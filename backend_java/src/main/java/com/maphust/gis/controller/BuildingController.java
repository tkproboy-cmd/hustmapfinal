package com.maphust.gis.controller;

import com.maphust.gis.entity.Building;
import com.maphust.gis.repository.BuildingRepository;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/buildings")
@CrossOrigin(origins = "*")
public class BuildingController {

    private final BuildingRepository buildingRepository;
    private final com.maphust.gis.service.BuildingService buildingService;

    public BuildingController(BuildingRepository buildingRepository, com.maphust.gis.service.BuildingService buildingService) {
        this.buildingRepository = buildingRepository;
        this.buildingService = buildingService;
    }

    @GetMapping
    public List<Building> getAllBuildings() {
        return buildingRepository.findAll();
    }

    @GetMapping("/details/{name}")
    public com.maphust.gis.dto.BuildingDetailDTO getBuildingDetails(@PathVariable String name) {
        return buildingService.getBuildingDetail(name);
    }
}
