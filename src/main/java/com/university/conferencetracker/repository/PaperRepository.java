package com.university.conferencetracker.repository;

import com.university.conferencetracker.model.Paper;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Paper Repository - Data Access Layer for Paper entity
 * Provides database operations for paper submissions
 */
@Repository
public interface PaperRepository extends JpaRepository<Paper, Long> {
    
    /**
     * Find all papers by author email
     * @param authorEmail Author's email address
     * @return List of papers submitted by the author
     */
    List<Paper> findByAuthorEmail(String authorEmail);
    
    /**
     * Find papers by college name and conference name (for reviewer filtering)
     * @param collegeName College name
     * @param conferenceName Conference name
     * @return List of papers matching the filter criteria
     */
    List<Paper> findByCollegeNameAndConferenceName(String collegeName, String conferenceName);
    
    /**
     * Find papers by college name
     * @param collegeName College name
     * @return List of papers from the college
     */
    List<Paper> findByCollegeName(String collegeName);
    
    /**
     * Find papers by conference name
     * @param conferenceName Conference name
     * @return List of papers for the conference
     */
    List<Paper> findByConferenceName(String conferenceName);
    
    /**
     * Find papers by status
     * @param status Paper status (SUBMITTED, UNDER_REVIEW, ACCEPTED, REJECTED)
     * @return List of papers with the specified status
     */
    List<Paper> findByStatus(String status);
    
    /**
     * Find papers assigned to a specific reviewer
     * @param reviewerId Reviewer's ID
     * @return List of papers assigned to the reviewer
     */
    List<Paper> findByReviewerId(Long reviewerId);
    
    /**
     * Find papers by reviewer ID and status
     * @param reviewerId Reviewer's ID
     * @param status Paper status
     * @return List of papers matching the criteria
     */
    List<Paper> findByReviewerIdAndStatus(Long reviewerId, String status);
    
    /**
     * Count papers by author email
     * @param authorEmail Author's email address
     * @return Number of papers submitted by the author
     */
    Long countByAuthorEmail(String authorEmail);
    
    /**
     * Count papers by author email and status
     * @param authorEmail Author's email address
     * @param status Paper status
     * @return Number of papers matching the criteria
     */
    Long countByAuthorEmailAndStatus(String authorEmail, String status);
    
    /**
     * Get distinct college names from all papers
     * @return List of unique college names
     */
    @Query("SELECT DISTINCT p.collegeName FROM Paper p ORDER BY p.collegeName")
    List<String> findDistinctCollegeNames();
    
    /**
     * Get distinct conference names from all papers
     * @return List of unique conference names
     */
    @Query("SELECT DISTINCT p.conferenceName FROM Paper p ORDER BY p.conferenceName")
    List<String> findDistinctConferenceNames();
    
    /**
     * Count papers assigned to a specific reviewer
     * @param reviewerId Reviewer's ID
     * @return Number of papers assigned to the reviewer
     */
    Long countByReviewerId(Long reviewerId);
    
    /**
     * Count papers by reviewer ID and status
     * @param reviewerId Reviewer's ID
     * @param status Paper status (UNDER_REVIEW, ACCEPTED, REJECTED)
     * @return Number of papers matching the criteria
     */
    Long countByReviewerIdAndStatus(Long reviewerId, String status);
    
    /**
     * Get reviewer IDs with their paper counts
     * Returns: [reviewer_id, paper_count]
     * @return List of Object arrays containing reviewer stats
     */
    @Query("SELECT p.reviewerId, COUNT(p) FROM Paper p WHERE p.reviewerId IS NOT NULL GROUP BY p.reviewerId")
    List<Object[]> countPapersByReviewer();
    
    /**
     * Find papers by conference name and status
     * Used for auto-rejecting papers from same conference when accepting one
     * @param conferenceName Conference name
     * @param status Paper status
     * @return List of papers matching the criteria
     */
    List<Paper> findByConferenceNameAndStatus(String conferenceName, String status);
}
