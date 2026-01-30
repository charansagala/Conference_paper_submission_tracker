package com.university.conferencetracker.model;

/**
 * User Model Class
 * 
 * Represents a user in the Conference Tracker system.
 * Contains basic user information including credentials and role.
 * 
 * Roles supported:
 * - WRITER: Can submit papers
 * - REVIEWER: Can review submitted papers
 * - ADMIN: Has full system access
 */
public class User {
    
    private String username;
    private String password;
    private UserRole role;
    
    /**
     * Enum for User Roles
     */
    public enum UserRole {
        WRITER,
        REVIEWER,
        ADMIN
    }
    
    /**
     * Default Constructor
     */
    public User() {
    }
    
    /**
     * Parameterized Constructor
     * 
     * @param username User's username
     * @param password User's password
     * @param role User's role in the system
     */
    public User(String username, String password, UserRole role) {
        this.username = username;
        this.password = password;
        this.role = role;
    }
    
    // Getters and Setters
    
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public UserRole getRole() {
        return role;
    }
    
    public void setRole(UserRole role) {
        this.role = role;
    }
    
    @Override
    public String toString() {
        return "User{" +
                "username='" + username + '\'' +
                ", role=" + role +
                '}';
    }
}
