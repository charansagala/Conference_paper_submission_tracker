package com.university.conferencetracker.repository;

import com.university.conferencetracker.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * User Repository - Data Access Layer for User entity
 * Uses Spring Data JPA for database operations
 */
@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    
    /**
     * Find user by email and role combination
     * @param email User's email
     * @param role User's role (WRITER, REVIEWER, ADMIN)
     * @return Optional containing User if found
     */
    Optional<User> findByEmailAndRole(String email, String role);
    
    /**
     * Check if user exists with given email and role
     * @param email User's email
     * @param role User's role
     * @return true if exists, false otherwise
     */
    boolean existsByEmailAndRole(String email, String role);
}
