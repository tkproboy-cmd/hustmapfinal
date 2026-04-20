package com.maphust.gis.repository;

import com.maphust.gis.entity.BuildingDetail;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface BuildingDetailRepository extends JpaRepository<BuildingDetail, Long> {
    Optional<BuildingDetail> findByBuildingName(String buildingName);
}
