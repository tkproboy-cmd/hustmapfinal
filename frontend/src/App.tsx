import React, { useState, useEffect, useMemo, useRef } from 'react';
import { MapContainer, GeoJSON, Polyline, useMapEvents, Pane, ZoomControl, Marker, useMap } from 'react-leaflet';
import L from 'leaflet';
import 'leaflet/dist/leaflet.css';
import axios from 'axios';
import { 
  Navigation, MapPin, Clock, Search, X, Loader2, LocateFixed, Layers, Menu, CircleDot, MapPinned, ArrowUpDown, Footprints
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
        setLayers({ base: parse(data.base), grass: parse(data.grass), trees: parse(data.trees), water: parse(data.water), roads: parse(data.roads), buildings: parse(data.buildings) });
        setAllPlaces(sResp.data);
      } catch (e) { console.error(e); }
    };
    fetchBase();
  }, []);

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
      click: (e) => handleSelectOnMap([e.latlng.lat, e.latlng.lng], `Vị trí ghìm (${e.latlng.lat.toFixed(4)}, ${e.latlng.lng.toFixed(4)})`),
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
        key={`buildings-${currentZoom}`} data={layers.buildings} 
        style={(f) => getLayerStyle('buildings', f) as any} 
        onEachFeature={(f, l) => {
          if (f.properties?.name && currentZoom >= 17) l.bindTooltip(f.properties.name, { permanent: true, direction: 'center', className: 'leaflet-label-v2' });
          l.on('click', (e) => {
            L.DomEvent.stopPropagation(e);
            handleSelectOnMap([e.latlng.lat, e.latlng.lng], f.properties?.name || "Công trình");
          });
        }}
        pointToLayer={() => L.layerGroup([]) as any}
      />
    )
  ), [layers.buildings, currentZoom]);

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

      <div className="floating-actions-v4">
        <button className="action-fab"><LocateFixed size={20} /></button>
        <button className="action-fab"><Layers size={20} /></button>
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
        <Pane name="base-p" style={{ zIndex: 100 }}>{layers.base && <GeoJSON data={layers.base} style={() => getLayerStyle('base', {})} />}</Pane>
        <Pane name="grass-p" style={{ zIndex: 110 }}>{layers.grass && <GeoJSON data={layers.grass} style={(f) => getLayerStyle('grass', f) as any} />}</Pane>
        <Pane name="water-p" style={{ zIndex: 120 }}>{layers.water && <GeoJSON data={layers.water} style={(f) => getLayerStyle('water', f) as any} />}</Pane>
        <Pane name="road-p" style={{ zIndex: 130 }}>{memoizedRoads}</Pane>
        <Pane name="tree-p" style={{ zIndex: 140 }}>
          {layers.trees && <GeoJSON key={`t-${currentZoom}`} data={layers.trees} 
             filter={(f: any) => { const c = f.geometry.coordinates; const s = Math.abs(Math.sin(c[0] * 1000 + c[1]) * 10000); return (currentZoom >= 19) || (currentZoom >= 18 && s % 2 < 1) || (currentZoom >= 17 && s % 5 < 1); }}
             pointToLayer={(f, l) => L.circleMarker(l, { radius: currentZoom >= 18 ? 2 : 1, fillColor: '#5A9460', color: '#4A7C4E', weight: 0.3, fillOpacity: 0.7 })} 
          />}
        </Pane>
        <Pane name="build-p" style={{ zIndex: 150 }}>{memoizedBuildings}</Pane>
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

        /* Marker & Icons */
        .marker-pin { background-color: var(--hust-red); width: 34px; height: 34px; border-radius: 50% 50% 50% 0; transform: rotate(-45deg); border: 2px solid white; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 8px rgba(0,0,0,0.3); }
        .marker-pin::after { content: ''; background-color: white; width: 10px; height: 10px; border-radius: 50%; transform: rotate(45deg); display: block; }
        .marker-dot { background-color: #10B981; width: 22px; height: 22px; border-radius: 50%; border: 3px solid white; box-shadow: 0 3px 6px rgba(0,0,0,0.2); }
        
        .leaflet-label-v2 { background: none; border: none; box-shadow: none; padding: 0; color: #1E293B; font-weight: 800; font-size: 12px; pointer-events: none; white-space: nowrap; text-shadow: 1px 1px 0 #fff, -1px -1px 0 #fff, 1px -1px 0 #fff, -1px 1px 0 #fff; }
        .animate-spin { animation: spin 1s linear infinite; }
        .clear-sub-btn { color: #94A3B8; cursor: pointer; margin-left: 8px; transition: color 0.2s; }
        .clear-sub-btn:hover { color: var(--hust-red); }
        @keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
      `}</style>
    </div>
  );
};

export default App;
