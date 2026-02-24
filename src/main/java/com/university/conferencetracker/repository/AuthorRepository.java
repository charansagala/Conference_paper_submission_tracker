package com.university.conferencetracker.repository;

import com.university.conferencetracker.model.Author;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Author Repository - Database operations for Author users
 */
@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {
    
    /**
     * Find author by email
     * @param email Author's email
     * @return Optional containing author if found
     */
    Optional<Author> findByEmail(String email);
    
    /**
     * Check if author exists with given email
     * @param email Author's email
     * @return true if exists, false otherwise
     */
    boolean existsByEmail(String email);
    
    /**
     * Find all authors by status
     * @param status Author's status (PENDING, APPROVED, REJECTED)
     * @return List of authors with given status
     */
    List<Author> findByStatus(String status);
}
