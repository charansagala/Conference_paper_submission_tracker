package com.university.conferencetracker;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Main Application Class for Conference Paper Submission Tracker
 * 
 * This is the entry point of the Spring Boot application.
 * The @SpringBootApplication annotation enables:
 * - Auto-configuration
 * - Component scanning
 * - Configuration properties
 * 
 * @author University Project
 * @version 1.0
 */
@SpringBootApplication
public class ConferenceTrackerApplication {

    public static void main(String[] args) {
        SpringApplication.run(ConferenceTrackerApplication.class, args);
        System.out.println("\n========================================");
        System.out.println("Conference Tracker Started Successfully!");
        System.out.println("Access the application at: http://localhost:8080");
        System.out.println("========================================\n");
    }
}
