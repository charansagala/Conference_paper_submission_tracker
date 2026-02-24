package com.university.conferencetracker.service;

import com.university.conferencetracker.model.Author;
import com.university.conferencetracker.model.Reviewer;
import com.university.conferencetracker.model.Admin;
import com.university.conferencetracker.repository.AuthorRepository;
import com.university.conferencetracker.repository.ReviewerRepository;
import com.university.conferencetracker.repository.AdminRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

/**
 * User Service - Business Logic Layer
 * Handles user registration, authentication, and validation
 * Uses separate tables for each role
 * NO JavaScript - All validation done in Java
 */
@Service
public class UserService {
    
    @Autowired
    private AuthorRepository authorRepository;
    
    @Autowired
    private ReviewerRepository reviewerRepository;
    
    @Autowired
    private AdminRepository adminRepository;
    
    /**
     * Register a new user based on role
     * @param name User's full name
     * @param email User's email
     * @param password User's password
     * @param phoneNumber User's phone number
     * @param role User's role (AUTHOR, REVIEWER only - ADMIN blocked)
     * @return true if registration successful, false if user already exists or ADMIN role attempted
     */
    public boolean registerUser(String name, String email, String password, String phoneNumber, String role) {
        // SECURITY: Block ADMIN role registration - Admin accounts must be created manually
        if ("ADMIN".equalsIgnoreCase(role)) {
            throw new SecurityException("ADMIN role cannot be registered through signup. Contact system administrator.");
        }
        
        switch (role.toUpperCase()) {
            case "AUTHOR":
            case "WRITER":
                if (authorRepository.existsByEmail(email)) {
                    return false; // Author already exists
                }
                Author author = new Author(name, email, password, phoneNumber);
                authorRepository.save(author);
                return true;
                
            case "REVIEWER":
                if (reviewerRepository.existsByEmail(email)) {
                    return false; // Reviewer already exists
                }
                Reviewer reviewer = new Reviewer(name, email, password, phoneNumber);
                reviewerRepository.save(reviewer);
                return true;
                
            default:
                return false;
        }
    }
    
    /**
     * Authenticate user with email, password, and role
     * Searches in the appropriate table based on role
     * Also checks account status (PENDING, APPROVED, REJECTED)
     * @param email User's email
     * @param password User's password
     * @param role User's role
     * @return Object array [id, name, email, role, status] if successful, null otherwise
     */
    public Object[] authenticateUser(String email, String password, String role) {
        switch (role.toUpperCase()) {
            case "AUTHOR":
            case "WRITER":
                Optional<Author> authorOpt = authorRepository.findByEmail(email);
                if (authorOpt.isPresent() && authorOpt.get().getPassword().equals(password)) {
                    Author author = authorOpt.get();
                    // Return user data including status
                    return new Object[]{author.getId(), author.getName(), author.getEmail(), "AUTHOR", author.getStatus()};
                }
                break;
                
            case "REVIEWER":
                Optional<Reviewer> reviewerOpt = reviewerRepository.findByEmail(email);
                if (reviewerOpt.isPresent() && reviewerOpt.get().getPassword().equals(password)) {
                    Reviewer reviewer = reviewerOpt.get();
                    // Return user data including status
                    return new Object[]{reviewer.getId(), reviewer.getName(), reviewer.getEmail(), "REVIEWER", reviewer.getStatus()};
                }
                break;
                
            case "ADMIN":
                Optional<Admin> adminOpt = adminRepository.findByEmail(email);
                if (adminOpt.isPresent() && adminOpt.get().getPassword().equals(password)) {
                    Admin admin = adminOpt.get();
                    // Admins don't have status - always approved
                    return new Object[]{admin.getId(), admin.getName(), admin.getEmail(), "ADMIN", "APPROVED"};
                }
                break;
        }
        return null;
    }
    
    /**
     * Check if user exists with given email and role
     * @param email User's email
     * @param role User's role
     * @return true if exists, false otherwise
     */
    public boolean userExists(String email, String role) {
        switch (role.toUpperCase()) {
            case "AUTHOR":
            case "WRITER":
                return authorRepository.existsByEmail(email);
            case "REVIEWER":
                return reviewerRepository.existsByEmail(email);
            case "ADMIN":
                return adminRepository.existsByEmail(email);
            default:
                return false;
        }
    }
    
    /**
     * Get all pending users (Authors and Reviewers)
     * Used by admin to see accounts waiting for approval
     * @return List of Object arrays [id, name, email, role, status, createdAt]
     */
    public java.util.List<Object[]> getPendingUsers() {
        java.util.List<Object[]> pendingUsers = new java.util.ArrayList<>();
        
        // Get pending authors
        authorRepository.findAll().forEach(author -> {
            if ("PENDING".equals(author.getStatus())) {
                pendingUsers.add(new Object[]{
                    author.getId(),
                    author.getName(),
                    author.getEmail(),
                    "AUTHOR",
                    author.getStatus(),
                    author.getCreatedAt()
                });
            }
        });
        
        // Get pending reviewers
        reviewerRepository.findAll().forEach(reviewer -> {
            if ("PENDING".equals(reviewer.getStatus())) {
                pendingUsers.add(new Object[]{
                    reviewer.getId(),
                    reviewer.getName(),
                    reviewer.getEmail(),
                    "REVIEWER",
                    reviewer.getStatus(),
                    reviewer.getCreatedAt()
                });
            }
        });
        
        return pendingUsers;
    }
    
    /**
     * Get all users with their status (Authors and Reviewers)
     * @return List of Object arrays [id, name, email, role, status, createdAt]
     */
    public java.util.List<Object[]> getAllUsers() {
        java.util.List<Object[]> allUsers = new java.util.ArrayList<>();
        
        // Get all authors
        authorRepository.findAll().forEach(author -> {
            allUsers.add(new Object[]{
                author.getId(),
                author.getName(),
                author.getEmail(),
                "AUTHOR",
                author.getStatus(),
                author.getCreatedAt()
            });
        });
        
        // Get all reviewers
        reviewerRepository.findAll().forEach(reviewer -> {
            allUsers.add(new Object[]{
                reviewer.getId(),
                reviewer.getName(),
                reviewer.getEmail(),
                "REVIEWER",
                reviewer.getStatus(),
                reviewer.getCreatedAt()
            });
        });
        
        return allUsers;
    }
    
    /**
     * Approve user account
     * @param userId User's ID
     * @param role User's role (AUTHOR or REVIEWER)
     * @return true if successful, false otherwise
     */
    public boolean approveUser(Long userId, String role) {
        try {
            if ("AUTHOR".equalsIgnoreCase(role)) {
                Optional<Author> authorOpt = authorRepository.findById(userId);
                if (authorOpt.isPresent()) {
                    Author author = authorOpt.get();
                    author.setStatus("APPROVED");
                    authorRepository.save(author);
                    return true;
                }
            } else if ("REVIEWER".equalsIgnoreCase(role)) {
                Optional<Reviewer> reviewerOpt = reviewerRepository.findById(userId);
                if (reviewerOpt.isPresent()) {
                    Reviewer reviewer = reviewerOpt.get();
                    reviewer.setStatus("APPROVED");
                    reviewerRepository.save(reviewer);
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Reject user account
     * @param userId User's ID
     * @param role User's role (AUTHOR or REVIEWER)
     * @return true if successful, false otherwise
     */
    public boolean rejectUser(Long userId, String role) {
        try {
            if ("AUTHOR".equalsIgnoreCase(role)) {
                Optional<Author> authorOpt = authorRepository.findById(userId);
                if (authorOpt.isPresent()) {
                    Author author = authorOpt.get();
                    author.setStatus("REJECTED");
                    authorRepository.save(author);
                    return true;
                }
            } else if ("REVIEWER".equalsIgnoreCase(role)) {
                Optional<Reviewer> reviewerOpt = reviewerRepository.findById(userId);
                if (reviewerOpt.isPresent()) {
                    Reviewer reviewer = reviewerOpt.get();
                    reviewer.setStatus("REJECTED");
                    reviewerRepository.save(reviewer);
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
