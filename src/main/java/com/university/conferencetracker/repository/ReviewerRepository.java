package com.university.conferencetracker.repository;

import com.university.conferencetracker.model.Reviewer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Reviewer Repository - Database operations for Reviewer users
 */
@Repository
public interface ReviewerRepository extends JpaRepository<Reviewer, Long> {
    
    /**
     * Find reviewer by email
     * @param email Reviewer's email
     * @return Optional containing reviewer if found
     */
    Optional<Reviewer> findByEmail(String email);
    
    /**
     * Check if reviewer exists with given email
     * @param email Reviewer's email
     * @return true if exists, false otherwise
     */
    boolean existsByEmail(String email);
    
    /**
     * Find all reviewers by status
     * @param status Reviewer's status (PENDING, APPROVED, REJECTED)
     * @return List of reviewers with given status
     */
    List<Reviewer> findByStatus(String status);
}
