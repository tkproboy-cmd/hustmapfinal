import React, { useState, useEffect } from 'react';
import { X, CheckCircle2 } from 'lucide-react';

interface BuildingDetail {
  id: string;
  name: string;
  type: string;
  imageUrl: string;
  description: string;
  floors: Record<string, Record<string, string[]>>;
  facilities: string[];
}

interface BuildingInfoPanelProps {
  detail: BuildingDetail | null;
  onClose: () => void;
  onDirections: (destinationName: string) => void;
}

const BuildingInfoPanel: React.FC<BuildingInfoPanelProps> = ({ detail, onClose, onDirections }) => {
  const [selectedFloor, setSelectedFloor] = useState<string>("");
  const [selectedType, setSelectedType] = useState<string>("");
  const [resultRooms, setResultRooms] = useState<string[]>([]);
  const [isSearching, setIsSearching] = useState(false);

  // Lấy danh sách các tầng an toàn
  const floorList = detail?.floors ? Object.keys(detail.floors).sort() : [];

  // Lấy danh sách loại phòng tương ứng với tầng đã chọn an toàn
  const typeList = (detail && selectedFloor && detail.floors?.[selectedFloor]) 
      ? Object.keys(detail.floors[selectedFloor]) 
      : [];

  useEffect(() => {
    setSelectedFloor("");
    setSelectedType("");
    setResultRooms([]);
    setIsSearching(false);
  }, [detail]);

  if (!detail) return null;

  const handleFind = () => {
    if (selectedFloor && selectedType) {
      const rooms = detail.floors[selectedFloor][selectedType];
      setResultRooms(rooms);
      setIsSearching(true);
    }
  };

  return (
    <div 
      className="glass-panel"
      style={{
        position: 'fixed',
        zIndex: 99999,
        top: '120px',
        left: '24px',
        width: '520px',
        maxHeight: '85vh',
        backgroundColor: 'rgba(255, 251, 235, 0.98)',
        borderRadius: '28px',
        border: '1px solid #FBBF24',
        display: 'flex',
        flexDirection: 'column',
        overflow: 'hidden',
        boxShadow: '0 25px 50px -12px rgba(0, 0, 0, 0.5)'
      }}
    >
      {/* Vintage Banner - Ép hàng ngang bằng style trực tiếp */}
      <div 
        style={{ 
          display: 'flex', 
          flexDirection: 'row', 
          justifyContent: 'center', 
          gap: '6px', 
          position: 'absolute', 
          top: '-6px', 
          left: 0, 
          right: 0, 
          zIndex: 10 
        }}
      >
        {[...Array(11)].map((_, i) => (
          <div key={i} style={{ width: '28px', height: '40px', backgroundColor: '#B91C1C', borderRadius: '0 0 4px 4px', display: 'flex', alignItems: 'center', justifyContent: 'center', boxShadow: '0 2px 4px rgba(0,0,0,0.3)', borderLeft: '1px solid rgba(255,255,255,0.1)' }}>
            <span style={{ color: '#FBBF24', fontSize: '10px', width: '100%', textAlign: 'center' }}>★</span>
          </div>
        ))}
      </div>

      <button 
        onClick={onClose}
        style={{ position: 'absolute', top: '24px', right: '24px', padding: '8px', backgroundColor: 'rgba(255,255,255,0.5)', border: 'none', borderRadius: '50%', cursor: 'pointer', zIndex: 20 }}
        className="hover:rotate-90 transition-all font-bold"
      >
        <X size={20} />
      </button>

      <div className="custom-scrollbar" style={{ padding: '40px', paddingTop: '50px', overflowY: 'auto' }}>
        <h2 style={{ fontSize: '36px', fontWeight: 900, color: '#1E293B', textAlign: 'center', marginBottom: '32px', textTransform: 'uppercase', fontStyle: 'italic', letterSpacing: '-1px' }}>
          {detail.name}
        </h2>

        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '32px', marginBottom: '32px' }}>
          {/* Building Photo Container */}
          <div style={{ position: 'relative' }}>
            <div style={{ aspectRatio: '4/5', borderRadius: '24px', overflow: 'hidden', border: '4px solid white', boxShadow: '0 10px 15px -3px rgba(0,0,0,0.1)', transform: 'rotate(-2deg)' }}>
              <img 
                src={detail.imageUrl} 
                alt={detail.name} 
                style={{ width: '100%', height: '100%', objectFit: 'cover' }}
              />
            </div>
            <div style={{ position: 'absolute', bottom: '-16px', right: '-16px', width: '80px', height: '80px', backgroundColor: 'white', borderRadius: '50%', padding: '8px', boxShadow: '0 10px 15px -3px rgba(0,0,0,0.1)', border: '2px solid rgba(185,28,28,0.1)', display: 'flex', alignItems: 'center', justifyContent: 'center', transform: 'rotate(12deg)' }}>
               <img src="https://cdn.haitrieu.com/wp-content/uploads/2021/10/Logo-DH-Bach-Khoa-Ha-Noi-HUST-768x1155.png" style={{ width: '100%' }} alt="HUST Logo"/>
            </div>
          </div>

          {/* Filtering Section */}
          <div style={{ display: 'flex', flexDirection: 'column', gap: '24px' }}>
            <div>
              <label style={{ fontSize: '12px', fontWeight: 'bold', color: '#94A3B8', textTransform: 'uppercase', letterSpacing: '2px', marginBottom: '8px', display: 'block' }}>Chọn Tầng</label>
              <select 
                value={selectedFloor}
                onChange={(e) => { setSelectedFloor(e.target.value); setSelectedType(""); setResultRooms([]); setIsSearching(false); }}
                style={{ width: '100%', padding: '12px', backgroundColor: '#F1F5F9', color: '#1E293B', borderRadius: '12px', border: '1px solid #E2E8F0', fontWeight: '600', outline: 'none' }}
              >
                <option value="">-- Tầng --</option>
                {floorList.map(f => <option key={f} value={f}>{f}</option>)}
              </select>
            </div>

            <div>
              <label style={{ fontSize: '12px', fontWeight: 'bold', color: '#94A3B8', textTransform: 'uppercase', letterSpacing: '2px', marginBottom: '8px', display: 'block' }}>Loại Phòng</label>
              <select 
                value={selectedType}
                onChange={(e) => { setSelectedType(e.target.value); setResultRooms([]); setIsSearching(false); }}
                disabled={!selectedFloor}
                style={{ width: '100%', padding: '12px', backgroundColor: '#F1F5F9', color: '#1E293B', borderRadius: '12px', border: '1px solid #E2E8F0', fontWeight: '600', outline: 'none', opacity: selectedFloor ? 1 : 0.4 }}
              >
                <option value="">-- Loại --</option>
                {typeList.map(t => <option key={t} value={t}>{t}</option>)}
              </select>
            </div>

            <button 
              onClick={handleFind}
              disabled={!selectedType}
              className="primary-btn-v4"
              style={{ marginTop: '32px', fontStyle: 'italic', fontSize: '18px' }}
            >
              TÌM KIẾM PHÒNG
            </button>
          </div>
        </div>

        {/* Room Result List (Chips) */}
        {isSearching && (
          <div style={{ marginTop: '16px', paddingTop: '24px', borderTop: '1px solid rgba(0,0,0,0.05)' }}>
            <h3 style={{ fontSize: '12px', fontWeight: 900, color: '#64748B', textTransform: 'uppercase', marginBottom: '16px', display: 'flex', alignItems: 'center', gap: '8px' }}>
               <span style={{ width: '6px', height: '16px', backgroundColor: '#B91C1C', borderRadius: '10px' }}></span> 
               Kết quả {selectedType} ({resultRooms.length})
            </h3>
            <div className="custom-scrollbar" style={{ display: 'flex', flexWrap: 'wrap', gap: '10px', maxHeight: '180px', overflowY: 'auto', paddingRight: '12px' }}>
              {resultRooms.length > 0 ? (
                resultRooms.map((room, idx) => (
                  <div 
                    key={idx} 
                    style={{ padding: '8px 16px', backgroundColor: 'white', border: '2px solid #F1F5F9', borderRadius: '12px', fontSize: '13px', fontWeight: 'bold', color: '#475569', boxShadow: '0 1px 2px rgba(0,0,0,0.05)', display: 'flex', alignItems: 'center', gap: '8px', cursor: 'pointer' }}
                    className="hover:border-red-200 hover:text-red-700 transition-all"
                  >
                    <CheckCircle2 size={14} color="#EF4444" style={{ opacity: 0.6 }} />
                    {room}
                  </div>
                ))
              ) : (
                <div style={{ width: '100%', padding: '32px', textAlign: 'center', backgroundColor: '#F8FAFC', borderRadius: '24px', border: '2px dashed #E2E8F0' }}>
                   <p style={{ color: '#94A3B8', fontSize: '14px', fontStyle: 'italic' }}>Không tìm thấy phòng phù hợp.</p>
                </div>
              )}
            </div>
          </div>
        )}

        <div style={{ marginTop: '32px', display: 'flex', justifyContent: 'center' }}>
            <button 
                onClick={() => onDirections(detail.name)}
                style={{ padding: '10px 24px', backgroundColor: '#F1F5F9', color: '#475569', border: 'none', borderRadius: '50px', fontSize: '12px', fontWeight: 900, textTransform: 'uppercase', letterSpacing: '1px', cursor: 'pointer', display: 'flex', alignItems: 'center', gap: '8px' }}
                className="hover:bg-slate-200 transition-all"
            >
                Chỉ đường ngay <span style={{ color: '#B91C1C' }}>→</span>
            </button>
        </div>
      </div>
    </div>
  );
};

export default BuildingInfoPanel;
