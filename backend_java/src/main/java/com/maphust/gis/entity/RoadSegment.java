package com.maphust.gis.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import org.locationtech.jts.geom.Geometry;
import org.locationtech.jts.geom.MultiLineString;

@Entity
@Table(name = "road_layer")
public class RoadSegment extends BaseMapEntity implements ISpatialFeature, IRoutable {

    @Column(columnDefinition = "geometry(MultiLineString,4326)")
    private MultiLineString geom;

    @Column(name = "length_m")
    private Double lengthM;

    @Column(name = "weight")
    private Double weight;

    @Override
    public Geometry getGeometry() {
        return this.geom;
    }

    @Override
    public double getWeight() {
        return this.weight != null ? this.weight : 1.0;
    }

    @Override
    public double getDistance() {
        return this.lengthM != null ? this.lengthM : 0.0;
    }

    // Explicit Getters and Setters
    public MultiLineString getGeom() { return geom; }
    public void setGeom(MultiLineString geom) { this.geom = geom; }

    public Double getLengthM() { return lengthM; }
    public void setLengthM(Double lengthM) { this.lengthM = lengthM; }

    public void setWeight(Double weight) { this.weight = weight; }
}
