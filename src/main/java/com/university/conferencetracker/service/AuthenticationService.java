package com.university.conferencetracker.service;

import com.university.conferencetracker.model.User;
import com.university.conferencetracker.model.User.UserRole;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

/**
 * Authentication Service
 * 
 * Handles user authentication using an in-memory HashMap.
 * This is a simple implementation suitable for university projects.
 * 
 * In a production environment, you would:
 * - Use a database for user storage
 * - Hash passwords (BCrypt)
 * - Implement JWT tokens
 * - Add OAuth2 support
 * 
 * @Service annotation makes this a Spring-managed bean
 */
@Service
public class AuthenticationService {
    
    // In-memory storage for users (HashMap)
    private Map<String, User> users;
    
    /**
     * Constructor - Initialize with hardcoded users
     * 
     * Creates sample users for each role:
     * - Writer: writer1
     * - Reviewer: reviewer1
     * - Admin: admin1
     */
    public AuthenticationService() {
        users = new HashMap<>();
        initializeUsers();
    }
    
    /**
     * Initialize hardcoded users for demonstration
     */
    private void initializeUsers() {
        // Create Writer users
        users.put("writer1", new User("writer1", "pass123", UserRole.WRITER));
        users.put("writer2", new User("writer2", "pass123", UserRole.WRITER));
        
        // Create Reviewer users
        users.put("reviewer1", new User("reviewer1", "pass123", UserRole.REVIEWER));
        users.put("reviewer2", new User("reviewer2", "pass123", UserRole.REVIEWER));
        
        // Create Admin users
        users.put("admin1", new User("admin1", "pass123", UserRole.ADMIN));
        
        System.out.println("Initialized " + users.size() + " users in memory");
        System.out.println("Sample credentials - Username: writer1, Password: pass123, Role: WRITER");
    }
    
    /**
     * Authenticate user credentials
     * 
     * @param username User's username
     * @param password User's password
     * @param role User's selected role
     * @return User object if authentication successful, null otherwise
     */
    public User authenticate(String username, String password, String role) {
        // Input validation
        if (username == null || password == null || role == null) {
            return null;
        }
        
        // Trim inputs
        username = username.trim();
        password = password.trim();
        role = role.trim();
        
        // Check if user exists
        User user = users.get(username);
        if (user == null) {
            System.out.println("Authentication failed: User not found - " + username);
            return null;
        }
        
        // Verify password
        if (!user.getPassword().equals(password)) {
            System.out.println("Authentication failed: Invalid password for - " + username);
            return null;
        }
        
        // Verify role matches
        UserRole userRole;
        try {
            userRole = UserRole.valueOf(role.toUpperCase());
        } catch (IllegalArgumentException e) {
            System.out.println("Authentication failed: Invalid role - " + role);
            return null;
        }
        
        if (!user.getRole().equals(userRole)) {
            System.out.println("Authentication failed: Role mismatch for " + username + 
                             ". Expected: " + user.getRole() + ", Provided: " + userRole);
            return null;
        }
        
        System.out.println("Authentication successful: " + username + " as " + userRole);
        return user;
    }
    
    /**
     * Register a new user (for future implementation)
     * 
     * @param user User object to register
     * @return true if registration successful
     */
    public boolean registerUser(User user) {
        if (user == null || user.getUsername() == null) {
            return false;
        }
        
        // Check if username already exists
        if (users.containsKey(user.getUsername())) {
            System.out.println("Registration failed: Username already exists - " + user.getUsername());
            return false;
        }
        
        users.put(user.getUsername(), user);
        System.out.println("User registered successfully: " + user.getUsername());
        return true;
    }
    
    /**
     * Get all users (for admin dashboard - future feature)
     * 
     * @return Map of all users
     */
    public Map<String, User> getAllUsers() {
        return new HashMap<>(users); // Return copy to prevent modification
    }
    
    /**
     * Get user by username
     * 
     * @param username Username to search
     * @return User object or null
     */
    public User getUserByUsername(String username) {
        return users.get(username);
    }
}
