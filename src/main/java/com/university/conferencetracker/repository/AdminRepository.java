package com.university.conferencetracker.repository;

import com.university.conferencetracker.model.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Admin Repository - Database operations for Admin users
 */
@Repository
public interface AdminRepository extends JpaRepository<Admin, Long> {
    
    /**
     * Find admin by email
     * @param email Admin's email
     * @return Optional containing admin if found
     */
    Optional<Admin> findByEmail(String email);
    
    /**
     * Check if admin exists with given email
     * @param email Admin's email
     * @return true if exists, false otherwise
     */
    boolean existsByEmail(String email);
}
