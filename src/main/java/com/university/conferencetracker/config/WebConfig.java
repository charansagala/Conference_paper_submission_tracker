package com.university.conferencetracker.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Web Configuration
 * Configures static resource handlers for serving uploaded files
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {
    
    /**
     * Configure resource handlers to serve uploaded files
     * This allows Spring Boot to serve files from the uploads/papers directory
     * 
     * How it works:
     * - When browser requests /uploads/papers/file.pdf
     * - Spring Boot looks in the "file:uploads/papers/" directory
     * - Serves the file directly without going through controller
     * 
     * @param registry ResourceHandlerRegistry to add handlers
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Serve uploaded papers from uploads/papers folder
        registry.addResourceHandler("/uploads/papers/**")
                .addResourceLocations("file:uploads/papers/");
        
        // Optional: Log configuration for debugging
        System.out.println("✅ Static resource handler configured: /uploads/papers/** -> file:uploads/papers/");
    }
}
