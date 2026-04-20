package com.maphust.gis.service;

import com.maphust.gis.dto.RouteRequestDTO;
import com.maphust.gis.entity.SearchHistory;
import com.maphust.gis.repository.SearchHistoryRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import java.util.Map;

@Service
public class RoutingService {

    private final RestTemplate restTemplate;
    private final SearchHistoryRepository searchHistoryRepository;

    @Value("${app.algorithm-engine.url}")
    private String engineUrl;

    public RoutingService(RestTemplate restTemplate, SearchHistoryRepository searchHistoryRepository) {
        this.restTemplate = restTemplate;
        this.searchHistoryRepository = searchHistoryRepository;
    }

    public Object calculateRoute(RouteRequestDTO request, String clientIp) {
        String url = engineUrl + "/route";
        
        // Gọi sang Python Engine
        Map<String, Object> engineRequest = Map.of(
            "start_lat", request.getStartLat(),
            "start_lon", request.getStartLon(),
            "end_lat", request.getEndLat(),
            "end_lon", request.getEndLon()
        );

        Object response = restTemplate.postForObject(url, engineRequest, Object.class);

        // Lưu lịch sử tìm kiếm (nếu thành công)
        if (response != null) {
            SearchHistory history = new SearchHistory();
            history.setSessionIp(clientIp);
            history.setStartLocation(request.getStartLat() + "," + request.getStartLon());
            history.setEndLocation(request.getEndLat() + "," + request.getEndLon());
            // Giả định response có total_distance_m
            if (response instanceof Map) {
                Map<?, ?> respMap = (Map<?, ?>) response;
                if (respMap.containsKey("distance_m")) {
                    history.setRouteDistanceMeters(((Number) respMap.get("distance_m")).doubleValue());
                }
            }
            searchHistoryRepository.save(history);
        }

        return response;
    }
}
