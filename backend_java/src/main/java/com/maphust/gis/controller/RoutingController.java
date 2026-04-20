package com.maphust.gis.controller;

import com.maphust.gis.dto.RouteRequestDTO;
import com.maphust.gis.service.RoutingService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/routing")
@CrossOrigin(origins = "*") // Cho phép Frontend React gọi API
public class RoutingController {

    private final RoutingService routingService;

    public RoutingController(RoutingService routingService) {
        this.routingService = routingService;
    }

    @PostMapping("/calculate")
    public ResponseEntity<?> calculateRoute(@RequestBody RouteRequestDTO request, HttpServletRequest httpRequest) {
        String clientIp = httpRequest.getRemoteAddr();
        Object result = routingService.calculateRoute(request, clientIp);
        return ResponseEntity.ok(result);
    }
}
