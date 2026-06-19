import React, { useState, useEffect, useMemo, useRef } from 'react';
import { MapContainer, GeoJSON, Polyline, useMapEvents, Pane, ZoomControl, Marker, useMap, TileLayer } from 'react-leaflet';
import L from 'leaflet';
import 'leaflet/dist/leaflet.css';
import axios from 'axios';
import { 
  Navigation, MapPin, Clock, Search, X, Loader2, LocateFixed, Layers, Menu, CircleDot, MapPinned, ArrowUpDown, Footprints,
  Bus, Car, Bike, Mountain, Flame, Wind, Route, Ruler, Navigation2
} from 'lucide-react';

const API_BASE = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8080/api';

import BuildingInfoPanel from './components/BuildingInfoPanel';

// Custom Markers
const RED_ICON = L.divIcon({
  html: `<div class="marker-pin red"></div>`,
  className: '', iconSize: [32, 32], iconAnchor: [16, 32]
});

const GREEN_ICON = L.divIcon({
  html: `<div class="marker-dot green"></div>`,
  className: '', iconSize: [24, 24], iconAnchor: [12, 12]
});

interface Place { id: string; name: string; lat: number; lon: number; }

const MapController = ({ center }: { center: [number, number] | null }) => {
  const map = useMap();
  useEffect(() => { if (center) map.flyTo(center, 19, { duration: 1.5 }); }, [center, map]);
  return null;
};

const HUST_BOUNDS: L.LatLngBoundsExpression = [
  [20.998, 105.838], // Góc Tây Nam (Giải Phóng - Đại La)
  [21.012, 105.852]  // Góc Đông Bắc (Đại Cồ Việt - Bạch Mai)
];

const App: React.FC = () => {
  const [layers, setLayers] = useState<any>({});
  const [route, setRoute] = useState<any>(null);
  const [startPoint, setStartPoint] = useState<[number, number] | null>(null);
  const [endPoint, setEndPoint] = useState<[number, number] | null>(null);
  const [searchMarker, setSearchMarker] = useState<[number, number] | null>(null);
  const [loading, setLoading] = useState(false);
  const [currentZoom, setCurrentZoom] = useState(17);
  const [flyCenter, setFlyCenter] = useState<[number, number] | null>(null);
  
  // Custom Layer State
  const [showLayerPanel, setShowLayerPanel] = useState(false);
  const [activeBaseLayer, setActiveBaseLayer] = useState<'default' | 'satellite' | 'terrain'>('default');
  const [activeOverlays, setActiveOverlays] = useState<string[]>([]);
  const [mockData, setMockData] = useState<any>({ traffic: null, air: null, alerts: null });

  // Thêm state cho Đo lường
  const [isMeasuring, setIsMeasuring] = useState(false);
  const [measurementPoints, setMeasurementPoints] = useState<L.LatLngExpression[]>([]);
  
  const calculateTotalDistance = (points: L.LatLngExpression[]) => {
    let d = 0;
    for (let i = 0; i < points.length - 1; i++) {
      d += L.latLng(points[i] as any).distanceTo(L.latLng(points[i + 1] as any));
    }
    return d;
  };

  const MOCK_BUS_STOPS = [
    { id: 1, name: 'Trạm xe buýt ĐH Bách Khoa', lat: 21.002, lon: 105.841 },
    { id: 2, name: 'Trạm BV Bạch Mai', lat: 20.999, lon: 105.840 },
    { id: 3, name: 'Trạm Đại Cồ Việt', lat: 21.007, lon: 105.845 },
    { id: 4, name: 'Trạm Trần Đại Nghĩa', lat: 21.003, lon: 105.846 }
  ];

  // Tạo mask (mặt nạ) để che đi phần bên ngoài khuôn viên HUST
  const maskGeoJson = useMemo(() => {
    if (!layers.base || !layers.base.features || layers.base.features.length === 0) return null;
    try {
      const geom = layers.base.features[0].geometry;
      // Tọa độ bao phủ toàn thế giới
      const worldOuter = [
        [180, 90], [180, -90], [-180, -90], [-180, 90], [180, 90]
      ];
      let rings: any[] = [worldOuter];
      if (geom.type === 'Polygon') {
        rings.push(geom.coordinates[0]);
      } else if (geom.type === 'MultiPolygon') {
        geom.coordinates.forEach((poly: any) => rings.push(poly[0]));
      }
      return {
        type: "FeatureCollection",
        features: [{
          type: "Feature",
          properties: {},
          geometry: { type: "Polygon", coordinates: rings }
        }]
      };
    } catch (e) { return null; }
  }, [layers.base]);

  const [mainSearch, setMainSearch] = useState('');
  const [startSearch, setStartSearch] = useState('');
  const [endSearch, setEndSearch] = useState('');
  const [allPlaces, setAllPlaces] = useState<Place[]>([]);
  const [showRoutingPanel, setShowRoutingPanel] = useState(false);
  const [focusInput, setFocusInput] = useState<'main' | 'start' | 'end' | null>(null);
  const [selectedBuildingDetail, setSelectedBuildingDetail] = useState<any>(null);

  // Dùng Ref để tránh lỗi Stale Closure trong Leaflet events
  const statusRef = useRef({ showRoutingPanel, focusInput, startPoint, endPoint });
  useEffect(() => {
    statusRef.current = { showRoutingPanel, focusInput, startPoint, endPoint };
  }, [showRoutingPanel, focusInput, startPoint, endPoint]);

  useEffect(() => {
    const fetchBase = async () => {
      try {
        const [lResp, sResp] = await Promise.all([axios.get(`${API_BASE}/map/layers`), axios.get(`${API_BASE}/map/search`)]);
        const data = lResp.data;
        const parse = (s: any) => (typeof s === 'object' ? s : JSON.parse(s));
        setLayers({ 
          base: parse(data.base), 
          grass: parse(data.grass), 
          trees: parse(data.trees), 
          water: parse(data.water), 
          roads: parse(data.roads), 
          buildings: parse(data.buildings),
          parking: parse(data.parking)
        });
        setAllPlaces(sResp.data);
      } catch (e) { console.error(e); }
    };
    fetchBase();

    // Fetch mock data for overlays
    Promise.all([
      fetch('/mock_traffic.json').then(r => r.json()).catch(() => null),
      fetch('/mock_air_quality.json').then(r => r.json()).catch(() => null),
      fetch('/mock_alerts.json').then(r => r.json()).catch(() => null)
    ]).then(([traffic, air, alerts]) => {
      setMockData({ traffic, air, alerts });
    });
  }, []);

  const toggleOverlay = (id: string) => {
    setActiveOverlays(prev => prev.includes(id) ? prev.filter(x => x !== id) : [...prev, id]);
  };

  const handleSelectOnMap = React.useCallback((latlng: [number, number], name: string) => {
    const { showRoutingPanel: isRouting, focusInput: currentFocus, startPoint: sP } = statusRef.current;
    
    if (!isRouting) {
      setSearchMarker(latlng);
      setMainSearch(name);
      setFlyCenter(latlng);
    } else {
      if (currentFocus === 'start') {
        setStartPoint(latlng);
        setStartSearch(name);
      } else if (currentFocus === 'end') {
        setEndPoint(latlng);
        setEndSearch(name);
      } else {
        if (!sP) { setStartPoint(latlng); setStartSearch(name); }
        else { setEndPoint(latlng); setEndSearch(name); }
      }
    }

    // CHỈ fetch chi tiết tòa nhà nếu KHÔNG ở chế độ Chỉ đường và KHÔNG có route hiện tại
    if (name && !name.includes("Vị trí ghìm") && name !== "Công trình" && !isRouting && !route) {
      axios.get(`${API_BASE}/buildings/details/${name}`)
        .then(res => {
          setSelectedBuildingDetail(res.data);
        })
        .catch(() => setSelectedBuildingDetail(null));
    } else {
      setSelectedBuildingDetail(null);
    }
  }, [API_BASE, route]); // Thêm route vào dependency

  const handleSwap = () => {
    const tempP = startPoint; setStartPoint(endPoint); setEndPoint(tempP);
    const tempS = startSearch; setStartSearch(endSearch); setEndSearch(tempS);
    setRoute(null);
  };

  const calculateRoute = async () => {
    if (!startPoint || !endPoint) return;
    setLoading(true);
    try {
      const resp = await axios.post(`${API_BASE}/routing/calculate`, { startLat: startPoint[0], startLon: startPoint[1], endLat: endPoint[0], endLon: endPoint[1] });
      setRoute(resp.data);
      setSearchMarker(null);
    } catch (e) { alert("Lỗi tìm đường!"); } finally { setLoading(false); }
  };

  const getLayerStyle = (layer: string, f: any) => {
    const p = f.properties || {};
    const n = p.name || "";
    switch (layer) {
      case 'buildings':
        if (n.includes("Thư viện")) return { fillColor: '#2D6E5A', weight: 1, fillOpacity: 0.95 };
        if (n.includes("Hội trường") || n.includes("TC")) return { fillColor: '#C8622A', weight: 1, fillOpacity: 0.95 };
        return { fillColor: p.building === 'dormitory' ? '#2A4060' : '#fff', color: '#fff', weight: 1, fillOpacity: 0.95 };
      case 'roads':
        return { color: n.includes("Đại Cồ Việt") || n.includes("Giải Phóng") ? '#CEC8BE' : '#E0D9CE', weight: 3, opacity: 1 };
      case 'grass': return { fillColor: p.landuse === 'sport' ? '#7EC8A0' : '#A8D880', weight: 0.5, fillOpacity: 0.8, color: '#7AA860' };
      case 'water': return { fillColor: '#6BB8D4', weight: 0, fillOpacity: 0.9 };
      case 'base': return { fillColor: '#F5F0E8', weight: 1, color: '#BFBAB0', dashArray: '6, 3' };
      default: return { fillColor: '#EAE4D8', weight: 0.5, fillOpacity: 0.5 };
    }
  };

  const MapEvents = () => {
    useMapEvents({
      click: (e) => {
        if (isMeasuring) {
          setMeasurementPoints(prev => [...prev, e.latlng]);
        } else {
          handleSelectOnMap([e.latlng.lat, e.latlng.lng], `Vị trí ghìm (${e.latlng.lat.toFixed(4)}, ${e.latlng.lng.toFixed(4)})`);
        }
      },
      zoomend: (e) => setCurrentZoom(e.target.getZoom())
    });
    return null;
  };

  const memoizedRoads = useMemo(() => (
    layers.roads && <GeoJSON data={layers.roads} style={(f) => getLayerStyle('roads', f) as any} />
  ), [layers.roads]);

  const memoizedBuildings = useMemo(() => (
    layers.buildings && (
      <GeoJSON 
        key={`buildings-${activeBaseLayer}`} data={layers.buildings} 
        style={(f) => {
          if (activeBaseLayer !== 'default') {
            return { color: 'transparent', fillColor: 'transparent', weight: 0, fillOpacity: 0 };
          }
          return getLayerStyle('buildings', f) as any;
        }} 
        onEachFeature={(f, l) => {
          if (f.properties?.name) l.bindTooltip(f.properties.name, { permanent: true, direction: 'center', className: 'leaflet-label-v2' });
          l.on('click', (e) => {
            L.DomEvent.stopPropagation(e);
            handleSelectOnMap([e.latlng.lat, e.latlng.lng], f.properties?.name || "Công trình");
          });
        }}
        pointToLayer={() => L.layerGroup([]) as any}
      />
    )
  ), [layers.buildings, activeBaseLayer]);

  const renderDropdown = (query: string, type: 'main' | 'start' | 'end') => {
    if (!query.trim()) return null;
    const filtered = allPlaces.filter(p => p.name.toLowerCase().includes(query.toLowerCase())).slice(0, 5);
    if (filtered.length === 0) return null;
    return (
        <div className="google-dropdown">
            {filtered.map(p => (
                <div key={p.id} className="dropdown-item" onClick={() => {
                    const pos: [number, number] = [p.lat, p.lon];
                    handleSelectOnMap(pos, p.name);
                    setFocusInput(null);
                }}>
                    <MapPin size={18} className="item-icon" />
                    <div>
                        <div className="item-name">{p.name}</div>
                        <div className="item-sub">ĐH Bách Khoa Hà Nội</div>
                    </div>
                </div>
            ))}
        </div>
    );
  };

  return (
    <div className="google-map-app">
      {!showRoutingPanel ? (
        <div className="floating-ui-container">
          <div className="google-search-bar glass-panel">
            <Menu className="icon-btn" size={20} />
            <input placeholder="Tìm kiếm trên HUST Map..." value={mainSearch} onFocus={() => setFocusInput('main')} onChange={(e) => setMainSearch(e.target.value)} />
            <Search className="icon-btn" size={20} />
            <div className="v-divider"></div>
            <Navigation className="directions-trigger" size={22} onClick={() => { 
                setShowRoutingPanel(true); 
                setSelectedBuildingDetail(null); // Ẩn Panel khi mở chỉ đường
                if (searchMarker) { setEndPoint(searchMarker); setEndSearch(mainSearch); setFocusInput('start'); } 
                else { setFocusInput('start'); }
                setSearchMarker(null); setMainSearch(''); 
            }} />
          </div>
          {focusInput === 'main' && renderDropdown(mainSearch, 'main')}
        </div>
      ) : (
        <div className="floating-ui-container">
          <div className="google-routing-card glass-panel">
             <div className="routing-header">
                <button className="back-btn" onClick={() => { setShowRoutingPanel(false); setRoute(null); setStartPoint(null); setEndPoint(null); setStartSearch(''); setEndSearch(''); setSearchMarker(null); }}><X size={20}/></button>
                <span>Chỉ đường</span>
                <div className="spacer"></div>
                <button className="swap-btn-v4" onClick={handleSwap} title="Đổi chiều"><ArrowUpDown size={18}/></button>
             </div>
             <div className="routing-inputs-v4">
                <div className={`input-row-v4 ${focusInput === 'start' ? 'active' : ''}`}>
                   <CircleDot size={18} color="#34A853" />
                   <input placeholder="Chọn điểm đi..." value={startSearch} onFocus={() => setFocusInput('start')} onChange={(e) => setStartSearch(e.target.value)} />
                   {startSearch && <X size={14} className="clear-sub-btn" onClick={() => { setStartSearch(''); setStartPoint(null); setRoute(null); }} />}
                </div>
                <div className="v-line-connector"></div>
                <div className={`input-row-v4 ${focusInput === 'end' ? 'active' : ''}`}>
                   <MapPinned size={18} color="#EA4335" />
                   <input placeholder="Chọn điểm đến..." value={endSearch} onFocus={() => setFocusInput('end')} onChange={(e) => setEndSearch(e.target.value)} />
                   {endSearch && <X size={14} className="clear-sub-btn" onClick={() => { setEndSearch(''); setEndPoint(null); setRoute(null); }} />}
                </div>
             </div>
             {(focusInput === 'start' || focusInput === 'end') && renderDropdown(focusInput === 'start' ? startSearch : endSearch, focusInput)}
             <div className="routing-actions">
                <button className="primary-btn-v4" onClick={calculateRoute} disabled={!startPoint || !endPoint || loading}>
                    {loading ? <Loader2 className="animate-spin" /> : 'Bắt đầu'}
                </button>
             </div>
             {route && (
               <div className="google-route-summary">
                  <div className="summary-main">
                    <div className="transport-icon"><Footprints size={24} color="#1A73E8" /></div>
                    <div className="details">
                        <div className="time">{route.time_mins} phút</div>
                        <div className="dist">{route.distance_m} m • Đi bộ</div>
                    </div>
                  </div>
                  <button className="clear-btn" onClick={() => { setRoute(null); setStartPoint(null); setEndPoint(null); setStartSearch(''); setEndSearch(''); }}>Xóa</button>
               </div>
             )}
          </div>
        </div>
      )}

      {/* Layer Control Panel */}
      {showLayerPanel && (
        <div className="google-layer-panel">
          <div className="panel-header">
            <h3>Thông tin chi tiết trên bản đồ</h3>
            <button onClick={() => setShowLayerPanel(false)}><X size={20} /></button>
          </div>
          
          <div className="panel-section">
            <div className="grid-3">
              <div className={`item-box ${activeOverlays.includes('traffic') ? 'active' : ''}`} onClick={() => toggleOverlay('traffic')}>
                <div className="icon-wrapper"><Car color="#34A853" size={24} /></div>
                <span>Tình trạng giao thông</span>
              </div>
              <div className={`item-box ${activeOverlays.includes('bicycling') ? 'active' : ''}`} onClick={() => toggleOverlay('bicycling')}>
                <div className="icon-wrapper"><Bike color="#1A73E8" size={24} /></div>
                <span>Đi xe đạp</span>
              </div>
              <div className={`item-box ${activeOverlays.includes('alerts') ? 'active' : ''}`} onClick={() => toggleOverlay('alerts')}>
                <div className="icon-wrapper"><Flame color="#EA4335" size={24} /></div>
                <span>Cháy rừng</span>
              </div>
              <div className={`item-box ${activeOverlays.includes('air') ? 'active' : ''}`} onClick={() => toggleOverlay('air')}>
                <div className="icon-wrapper"><Wind color="#34A853" size={24} /></div>
                <span>Chất lượng không khí</span>
              </div>
            </div>
          </div>

          <div className="divider"></div>

          <div className="panel-section">
            <h4>Loại bản đồ</h4>
            <div className="grid-3">
              <div className={`item-box map-type ${activeBaseLayer === 'default' ? 'active' : ''}`} onClick={() => setActiveBaseLayer('default')}>
                <div className="img-box bg-default"></div>
                <span>Mặc định</span>
              </div>
              <div className={`item-box map-type ${activeBaseLayer === 'satellite' ? 'active' : ''}`} onClick={() => setActiveBaseLayer('satellite')}>
                <div className="img-box bg-satellite"></div>
                <span>Vệ tinh</span>
              </div>
              <div className={`item-box map-type ${activeBaseLayer === 'terrain' ? 'active' : ''}`} onClick={() => setActiveBaseLayer('terrain')}>
                <div className="img-box bg-terrain"></div>
                <span>Địa hình</span>
              </div>
            </div>
          </div>
        </div>
      )}

      <div className="floating-actions-v4">
        <button className="action-fab"><LocateFixed size={20} /></button>
        <button className="action-fab" onClick={() => setShowLayerPanel(!showLayerPanel)}><Layers size={20} /></button>
      </div>

      <MapContainer 
        center={[21.005, 105.843]} 
        zoom={17} 
        className="main-map-container" 
        zoomControl={false} 
        attributionControl={false}
        maxBounds={HUST_BOUNDS}
        maxBoundsViscosity={1.0}
        minZoom={16}
      >
        <MapController center={flyCenter} />
        <ZoomControl position="bottomright" />
        <MapEvents />
        
        {/* Lớp nền cơ bản của HUST */}
        <Pane name="base-p" style={{ zIndex: 100 }}>
          {layers.base && <GeoJSON data={layers.base} style={() => getLayerStyle('base', {})} />}
        </Pane>

        {/* Lớp Vệ tinh / Địa hình (Chỉ load các tile nằm trong HUST_BOUNDS) */}
        {activeBaseLayer === 'satellite' && (
          <Pane name="satellite-p" style={{ zIndex: 105 }}>
            <TileLayer
              url="https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}"
              bounds={HUST_BOUNDS}
              maxNativeZoom={19}
            />
          </Pane>
        )}
        {activeBaseLayer === 'terrain' && (
          <Pane name="terrain-p" style={{ zIndex: 105 }}>
            <TileLayer
              url="https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png"
              bounds={HUST_BOUNDS}
              maxNativeZoom={17}
            />
          </Pane>
        )}

        {/* Lớp Mask che phần bên ngoài khuôn viên trường, tạo hiệu ứng cắt viền hoàn hảo */}
        {activeBaseLayer !== 'default' && maskGeoJson && (
          <Pane name="mask-p" style={{ zIndex: 106 }}>
            <GeoJSON 
              key={`mask-${activeBaseLayer}`}
              data={maskGeoJson} 
              style={{ fillColor: '#f8f9fa', fillOpacity: 1, weight: 0, color: 'transparent' }} 
            />
          </Pane>
        )}

        {/* Các lớp cảnh quan chỉ hiển thị ở Mặc định */}
        {activeBaseLayer === 'default' && layers.grass && (
          <Pane name="grass-p" style={{ zIndex: 110 }}>
            <GeoJSON data={layers.grass} style={(f) => getLayerStyle('grass', f) as any} />
          </Pane>
        )}
        {activeBaseLayer === 'default' && layers.water && (
          <Pane name="water-p" style={{ zIndex: 120 }}>
            <GeoJSON data={layers.water} style={(f) => getLayerStyle('water', f) as any} />
          </Pane>
        )}
        {activeBaseLayer === 'default' && layers.trees && (
          <Pane name="tree-p" style={{ zIndex: 140 }}>
            <GeoJSON key="t" data={layers.trees} 
               filter={(f: any) => { 
                 const c = f.geometry.coordinates; 
                 // Tạo một hash ngẫu nhiên từ tọa độ
                 const s = Math.abs(Math.sin(c[0] * 1000 + c[1]) * 10000); 
                 // Lọc cực mạnh: Chỉ giữ lại khoảng 8% số lượng cây để trình duyệt không bị treo
                 return s % 100 < 8; 
               }}
               pointToLayer={(f, l) => {
                 const size = 18; // Tăng nhẹ kích thước để bù đắp số lượng cây bị giảm
                 const icon = L.divIcon({
                   html: `<div style="font-size: ${size}px; line-height: 1; text-align: center; filter: drop-shadow(0px 2px 2px rgba(0,0,0,0.3));">🌳</div>`,
                   className: 'custom-tree-icon',
                   iconSize: [size, size],
                   iconAnchor: [size / 2, size]
                 });
                 return L.marker(l, { icon });
               }} 
            />
          </Pane>
        )}

        {/* Lớp đường sá và tòa nhà */}
        <Pane name="road-p" style={{ zIndex: 130 }}>{memoizedRoads}</Pane>
        <Pane name="build-p" style={{ zIndex: 150 }}>{memoizedBuildings}</Pane>

        {/* Lớp bãi đỗ xe (Parking) */}
        {layers.parking && (
          <Pane name="parking-p" style={{ zIndex: 160 }}>
            <GeoJSON 
              key="parking"
              data={layers.parking}
              pointToLayer={(f, l) => {
                const icon = L.divIcon({
                  html: `<div style="background:#1A73E8;color:white;width:18px;height:18px;border-radius:4px;display:flex;align-items:center;justify-content:center;box-shadow:0 2px 4px rgba(0,0,0,0.3);font-size:12px;font-weight:bold;">P</div>`,
                  className: '', iconSize: [18, 18], iconAnchor: [9, 9]
                });
                return L.marker(l, { icon });
              }}
              onEachFeature={(f, l) => {
                if (f.properties?.name) {
                  l.bindTooltip(f.properties.name, { permanent: true, direction: 'bottom', className: 'leaflet-label-v2', offset: [0, 10] });
                }
                l.on('click', (e) => {
                  L.DomEvent.stopPropagation(e);
                  handleSelectOnMap([e.latlng.lat, e.latlng.lng], f.properties?.name || "Bãi đỗ xe");
                });
              }}
            />
          </Pane>
        )}

        {/* Các lớp Overlay (Cảnh báo, Giao thông, Không khí) */}
        {activeOverlays.includes('traffic') && layers.roads && (
          <Pane name="traffic-p" style={{ zIndex: 300 }}>
            <GeoJSON 
              key="traffic"
              data={layers.roads} 
              style={(f: any) => {
                const n = f.properties?.name || "";
                let level = 1;
                
                // Thuật toán tạo ùn tắc giả lập cố định dựa trên tọa độ và tên đường
                const coords = f.geometry.coordinates;
                const firstCoord = coords[0] && coords[0][0] ? (typeof coords[0][0] === 'number' ? coords[0][0] : coords[0][0][0]) : 0;
                const hash = Math.abs(Math.sin((firstCoord as number) * 10000)) * 100;
                
                if (n.includes("Đại Cồ Việt") || n.includes("Giải Phóng")) level = 3; // Tắc đường ngoài rìa
                else if (n.includes("Trần Đại Nghĩa") || n.includes("Tạ Quang Bửu")) level = 2;
                else if (hash > 85) level = 3;
                else if (hash > 60) level = 2;
                else level = 1;

                const color = level === 1 ? '#34A853' : (level === 2 ? '#FBBC04' : '#EA4335');
                return { color, weight: 4, opacity: 0.9 };
              }} 
            />
          </Pane>
        )}
        {activeOverlays.includes('air') && mockData.air && (
          <Pane name="air-p" style={{ zIndex: 310 }}>
            <GeoJSON 
              data={mockData.air}
              pointToLayer={(f: any, latlng: any) => {
                const aqi = f.properties?.aqi || 50;
                const color = aqi < 50 ? '#34A853' : (aqi < 100 ? '#FBBC04' : '#EA4335');
                return L.circleMarker(latlng, { radius: 25, fillColor: color, color: 'transparent', fillOpacity: 0.5 });
              }}
            />
          </Pane>
        )}
        {activeOverlays.includes('alerts') && mockData.alerts && (
          <Pane name="alerts-p" style={{ zIndex: 320 }}>
            <GeoJSON 
              data={mockData.alerts}
              style={{ color: '#EA4335', fillColor: '#EA4335', weight: 2, fillOpacity: 0.4, dashArray: '5, 5' }}
            />
          </Pane>
        )}

        {/* Lớp Xe đạp */}
        {activeOverlays.includes('bicycling') && layers.roads && (
          <Pane name="bicycling-p" style={{ zIndex: 305 }}>
            <GeoJSON 
              key="bike" data={layers.roads} 
              style={(f: any) => {
                const n = f.properties?.name || "";
                if (n.includes("Đại Cồ Việt") || n.includes("Giải Phóng") || n.includes("Trần Đại Nghĩa") || n.includes("Tạ Quang Bửu") || (f.geometry.coordinates[0]?.length || 0) > 10) {
                  return { color: '#10B981', weight: 4, dashArray: '5, 8', opacity: 0.9 };
                }
                return { color: 'transparent', weight: 0 };
              }} 
            />
          </Pane>
        )}

        <Pane name="mark-p" style={{ zIndex: 600 }}>
            {searchMarker && <Marker position={searchMarker} icon={RED_ICON} />}
            {startPoint && <Marker position={startPoint} icon={GREEN_ICON} />}
            {endPoint && <Marker position={endPoint} icon={RED_ICON} />}
        </Pane>
        {route?.path && (
          <Pane name="route-p" style={{ zIndex: 500 }}>
            <Polyline positions={route.path.map((c: any) => [c[0], c[1]])} color="#4285F4" weight={8} opacity={0.3} />
            <Polyline positions={route.path.map((c: any) => [c[0], c[1]])} color="#1A73E8" weight={5} />
          </Pane>
        )}
      </MapContainer>

      <BuildingInfoPanel 
        detail={selectedBuildingDetail} 
        onClose={() => setSelectedBuildingDetail(null)}
        onDirections={(name) => {
          setShowRoutingPanel(true);
          setEndPoint(searchMarker);
          setEndSearch(name);
          setFocusInput('start');
          setSelectedBuildingDetail(null);
          setSearchMarker(null);
        }}
      />

      <style>{`
        .google-map-app { width: 100vw; height: 100vh; position: relative; overflow: hidden; background: #f8f9fa; }
        .main-map-container { width: 100%; height: 100%; z-index: 1; }
        .floating-ui-container { position: absolute; top: 20px; left: 20px; z-index: 1000; width: 400px; pointer-events: none; }
        .floating-ui-container > * { pointer-events: auto; }
        
        /* Search Bar Style */
        .google-search-bar { display: flex; align-items: center; padding: 8px 16px; border-radius: 28px; border: 1px solid rgba(255,255,255,0.4); margin-bottom: 8px; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); }
        .google-search-bar:focus-within { transform: translateY(-2px); box-shadow: 0 12px 24px rgba(0,0,0,0.1); border-color: var(--hust-red); }
        .google-search-bar input { flex: 1; border: none; outline: none; padding: 8px; font-size: 16px; margin: 0 8px; background: transparent; color: var(--slate-dark); font-weight: 500; }
        .icon-btn { color: #5f6368; cursor: pointer; transition: color 0.2s; }
        .icon-btn:hover { color: var(--hust-red); }
        .v-divider { width: 1px; height: 24px; background: rgba(0,0,0,0.1); margin: 0 12px; }
        
        /* Dropdown Style */
        .google-dropdown { background: rgba(255,255,255,0.95); backdrop-filter: blur(10px); border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-top: 8px; overflow: hidden; border: 1px solid rgba(0,0,0,0.05); }
        .dropdown-item { display: flex; align-items: center; padding: 14px 20px; cursor: pointer; transition: all 0.2s; }
        .dropdown-item:hover { background: rgba(185, 28, 28, 0.05); }
        .item-icon { color: var(--hust-red); opacity: 0.7; margin-right: 16px; }
        .item-name { font-weight: 600; color: var(--slate-dark); font-size: 15px; }
        .item-sub { font-size: 12px; color: #64748b; margin-top: 2px; }

        /* Routing Card */
        .google-routing-card { border-radius: 20px; padding: 20px; }
        .routing-header { display: flex; align-items: center; margin-bottom: 20px; font-weight: 700; color: var(--hust-red); font-size: 18px; letter-spacing: -0.5px; }
        .routing-inputs-v4 { display: flex; flex-direction: column; gap: 12px; position: relative; }
        .input-row-v4 { display: flex; align-items: center; background: #FFFFFF; padding: 12px 16px; border-radius: 12px; border: 2px solid #E2E8F0; transition: all 0.2s; }
        .input-row-v4.active { border-color: var(--hust-red); background: white; box-shadow: 0 4px 12px rgba(185,28,28,0.08); }
        .input-row-v4 input { flex: 1; background: transparent; border: none; outline: none; margin: 0 8px; font-size: 14px; color: var(--slate-dark); font-weight: 600; }
        
        .primary-btn-v4 { width: 100%; margin-top: 20px; background: var(--hust-red); color: white; padding: 14px; border-radius: 12px; border: none; font-weight: 700; cursor: pointer; transition: all 0.2s; box-shadow: 0 4px 12px rgba(185,28,28,0.25); }
        .primary-btn-v4:hover { background: var(--hust-red-dark); box-shadow: 0 6px 16px rgba(185,28,28,0.35); transform: translateY(-1px); }
        .primary-btn-v4:active { transform: translateY(0); }

        /* Custom Layer Panel UI */
        .google-layer-panel { position: absolute; top: 70px; right: 20px; background: white; width: 340px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); z-index: 2000; padding: 16px; font-family: Roboto, Arial, sans-serif; pointer-events: auto; }
        .google-layer-panel .panel-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .google-layer-panel .panel-header h3 { font-size: 16px; font-weight: 500; margin: 0; color: #202124; }
        .google-layer-panel .panel-header button { background: none; border: none; cursor: pointer; color: #5f6368; }
        .google-layer-panel h4 { font-size: 14px; color: #202124; margin: 12px 0 16px 0; font-weight: 500; }
        .google-layer-panel .divider { height: 1px; background: #e8eaed; margin: 16px 0; }
        .google-layer-panel .grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px 12px; }
        
        .item-box { display: flex; flex-direction: column; align-items: center; cursor: pointer; text-align: center; }
        .item-box span { font-size: 12px; color: #3c4043; margin-top: 8px; font-weight: 500; line-height: 1.3; }
        .icon-wrapper { width: 50px; height: 50px; border-radius: 12px; background: #f1f3f4; display: flex; align-items: center; justify-content: center; border: 2px solid transparent; transition: all 0.2s; }
        .item-box:hover:not(.disabled) .icon-wrapper { background: #e8eaed; }
        .item-box.active .icon-wrapper { border-color: #1A73E8; background: #e8f0fe; }
        .item-box.disabled { opacity: 0.4; cursor: not-allowed; }

        .img-box { width: 64px; height: 64px; border-radius: 12px; border: 2px solid transparent; background-size: cover; background-position: center; margin-bottom: 6px; box-shadow: inset 0 0 0 1px rgba(0,0,0,0.1); }
        .item-box.map-type.active .img-box { border-color: #1A73E8; border-width: 3px; }
        .item-box.map-type span { font-size: 13px; font-weight: 600; }
        .bg-default { background-color: #e8eaed; background-image: url('https://www.google.com/images/branding/product/ico/maps_15dp.ico'); background-size: 50%; background-repeat: no-repeat; }
        .bg-satellite { background-color: #1A73E8; background-image: url('https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/16/28276/52210'); }
        .bg-terrain { background-color: #34A853; background-image: url('https://a.tile.opentopomap.org/16/52210/28276.png'); }

        /* Marker & Icons */
        .marker-pin { background-color: var(--hust-red); width: 34px; height: 34px; border-radius: 50% 50% 50% 0; transform: rotate(-45deg); border: 2px solid white; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 8px rgba(0,0,0,0.3); }
        .marker-pin::after { content: ''; background-color: white; width: 10px; height: 10px; border-radius: 50%; transform: rotate(45deg); display: block; }
        .marker-dot { background-color: #10B981; width: 22px; height: 22px; border-radius: 50%; border: 3px solid white; box-shadow: 0 3px 6px rgba(0,0,0,0.2); }
        
        .leaflet-label-v2 { background: none; border: none; box-shadow: none; padding: 0; color: #1E293B; font-weight: 800; font-size: 12px; pointer-events: none; white-space: nowrap; text-shadow: 1px 1px 0 #fff, -1px -1px 0 #fff, 1px -1px 0 #fff, -1px 1px 0 #fff; }
        .animate-spin { animation: spin 1s linear infinite; }
        .clear-sub-btn { color: #94A3B8; cursor: pointer; margin-left: 8px; transition: color 0.2s; }
        .clear-sub-btn:hover { color: var(--hust-red); }
        @keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
        
        /* Measurement Tool */
        .measure-dot { background: white; border: 3px solid #202124; border-radius: 50%; width: 12px; height: 12px; box-shadow: 0 2px 4px rgba(0,0,0,0.2); }
        .measure-tooltip { background: #202124; color: white; border: none; font-weight: bold; border-radius: 6px; padding: 6px 10px; font-size: 13px; box-shadow: 0 4px 12px rgba(0,0,0,0.2); }
        .measure-tooltip::before { border-right-color: #202124 !important; }
      `}</style>
    </div>
  );
};

export default App;
