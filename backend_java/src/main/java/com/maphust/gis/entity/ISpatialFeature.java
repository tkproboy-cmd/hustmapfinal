package com.maphust.gis.entity;

import org.locationtech.jts.geom.Geometry;

public interface ISpatialFeature {
    Geometry getGeometry();
}
