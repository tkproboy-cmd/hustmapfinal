package com.maphust.gis;

import io.github.cdimascio.dotenv.Dotenv;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class GisApplication {
    public static void main(String[] args) {
        // Load .env file from the project root (parent of backend_java)
        Dotenv dotenv = Dotenv.configure()
                .directory("..") 
                .ignoreIfMissing()
                .load();
        
        // Set system properties for Spring Boot to pick up
        dotenv.entries().forEach(entry -> System.setProperty(entry.getKey(), entry.getValue()));
        
        SpringApplication.run(GisApplication.class, args);
    }
}
