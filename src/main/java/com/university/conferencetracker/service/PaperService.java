package com.university.conferencetracker.service;

import com.university.conferencetracker.model.Paper;
import com.university.conferencetracker.repository.PaperRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.UUID;

/**
 * Paper Service - Business Logic Layer
 * Handles paper submission, file upload, and filtering logic
 */
@Service
public class PaperService {
    
    @Autowired
    private PaperRepository paperRepository;
    
    // Upload directory for storing paper files
    private static final String UPLOAD_DIR = "uploads/papers/";
    
    /**
     * Submit a new paper with file upload
     * @param authorEmail Author's email
     * @param paperTitle Paper title
     * @param collegeName College name
     * @param conferenceName Conference name
     * @param file Uploaded file (PDF or Word)
     * @return Saved paper entity, or null if upload failed
     */
    public Paper submitPaper(String authorEmail, String paperTitle, String collegeName, 
                            String conferenceName, MultipartFile file) {
        try {
            // Validate file
            if (file == null || file.isEmpty()) {
                return null;
            }
            
            // Validate file type
            String originalFilename = file.getOriginalFilename();
            if (originalFilename == null || !isValidFileType(originalFilename)) {
                return null;
            }
            
            // Create upload directory if it doesn't exist
            File uploadDir = new File(UPLOAD_DIR);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            // Generate unique filename to avoid conflicts
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String uniqueFilename = UUID.randomUUID().toString() + fileExtension;
            String filePath = UPLOAD_DIR + uniqueFilename;
            
            // Save file to server
            Path targetPath = Paths.get(filePath);
            Files.copy(file.getInputStream(), targetPath, StandardCopyOption.REPLACE_EXISTING);
            
            // Create and save paper entity
            Paper paper = new Paper(authorEmail, paperTitle, collegeName, conferenceName, filePath);
            return paperRepository.save(paper);
            
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Validate file type (PDF or Word only)
     * @param filename Original filename
     * @return true if valid, false otherwise
     */
    private boolean isValidFileType(String filename) {
        String lowerFilename = filename.toLowerCase();
        return lowerFilename.endsWith(".pdf") || 
               lowerFilename.endsWith(".doc") || 
               lowerFilename.endsWith(".docx");
    }
    
    /**
     * Get all papers submitted by an author
     * @param authorEmail Author's email
     * @return List of papers
     */
    public List<Paper> getPapersByAuthor(String authorEmail) {
        return paperRepository.findByAuthorEmail(authorEmail);
    }
    
    /**
     * Get all distinct college names from papers
     * @return List of unique college names
     */
    public List<String> getDistinctCollegeNames() {
        return paperRepository.findDistinctCollegeNames();
    }
    
    /**
     * Get all distinct conference names from papers
     * @return List of unique conference names
     */
    public List<String> getDistinctConferenceNames() {
        return paperRepository.findDistinctConferenceNames();
    }
    
    /**
     * Filter papers by college and conference (for reviewers)
     * @param collegeName College name
     * @param conferenceName Conference name
     * @return List of filtered papers
     */
    public List<Paper> filterPapers(String collegeName, String conferenceName) {
        if (collegeName != null && !collegeName.trim().isEmpty() && 
            conferenceName != null && !conferenceName.trim().isEmpty()) {
            return paperRepository.findByCollegeNameAndConferenceName(collegeName, conferenceName);
        } else if (collegeName != null && !collegeName.trim().isEmpty()) {
            return paperRepository.findByCollegeName(collegeName);
        } else if (conferenceName != null && !conferenceName.trim().isEmpty()) {
            return paperRepository.findByConferenceName(conferenceName);
        }
        return paperRepository.findAll();
    }
    
    /**
     * Get paper statistics for author dashboard
     * @param authorEmail Author's email
     * @return Array: [total, submitted, under_review, accepted, rejected]
     */
    public Long[] getPaperStatsByAuthor(String authorEmail) {
        Long total = paperRepository.countByAuthorEmail(authorEmail);
        Long submitted = paperRepository.countByAuthorEmailAndStatus(authorEmail, "SUBMITTED");
        Long underReview = paperRepository.countByAuthorEmailAndStatus(authorEmail, "UNDER_REVIEW");
        Long accepted = paperRepository.countByAuthorEmailAndStatus(authorEmail, "ACCEPTED");
        Long rejected = paperRepository.countByAuthorEmailAndStatus(authorEmail, "REJECTED");
        
        return new Long[]{total, submitted, underReview, accepted, rejected};
    }
    
    /**
     * Get all papers (for admin or general listing)
     * @return List of all papers
     */
    public List<Paper> getAllPapers() {
        return paperRepository.findAll();
    }
    
    /**
     * Get papers by status
     * @param status Paper status
     * @return List of papers with specified status
     */
    public List<Paper> getPapersByStatus(String status) {
        return paperRepository.findByStatus(status);
    }
    
    /**
     * Get papers assigned to a specific reviewer
     * @param reviewerId Reviewer's ID
     * @return List of papers assigned to the reviewer
     */
    public List<Paper> getPapersByReviewer(Long reviewerId) {
        return paperRepository.findByReviewerId(reviewerId);
    }
    
    /**
     * Assign a paper to a reviewer
     * @param paperId Paper ID
     * @param reviewerId Reviewer ID
     * @return true if assignment successful, false otherwise
     */
    public boolean assignPaperToReviewer(Long paperId, Long reviewerId) {
        try {
            return paperRepository.findById(paperId)
                .map(paper -> {
                    paper.setReviewerId(reviewerId);
                    paper.setStatus("UNDER_REVIEW");
                    paperRepository.save(paper);
                    return true;
                })
                .orElse(false);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Update paper status
     * @param paperId Paper ID
     * @param newStatus New status
     * @return Updated paper, or null if not found
     */
    public Paper updatePaperStatus(Long paperId, String newStatus) {
        return paperRepository.findById(paperId)
            .map(paper -> {
                paper.setStatus(newStatus);
                return paperRepository.save(paper);
            })
            .orElse(null);
    }
    
    /**
     * Submit review for a paper
     * @param paperId Paper ID
     * @param reviewScore Review score (1-10)
     * @param reviewComments Review comments
     * @return true if successful, false otherwise
     */
    public boolean submitReview(Long paperId, Integer reviewScore, String reviewComments) {
        try {
            return paperRepository.findById(paperId)
                .map(paper -> {
                    paper.setReviewScore(reviewScore);
                    paper.setReviewComments(reviewComments);
                    paper.setStatus("REVIEWED"); // Update status to REVIEWED after review submission
                    paperRepository.save(paper);
                    return true;
                })
                .orElse(false);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get paper counts grouped by reviewer
     * Returns list of [reviewerId, paperCount] for admin dashboard
     * @return List of Object arrays containing reviewer ID and paper count
     */
    public List<Object[]> getPaperCountsByReviewer() {
        return paperRepository.countPapersByReviewer();
    }
    
    /**
     * Accept a paper by admin (Final Decision)
     * Automatically rejects all other REVIEWED papers from the same conference
     * @param paperId Paper ID to accept
     * @return true if successful, false otherwise
     */
    public boolean acceptPaper(Long paperId) {
        try {
            return paperRepository.findById(paperId)
                .map(paper -> {
                    // Update paper status to ACCEPTED
                    paper.setStatus("ACCEPTED");
                    paperRepository.save(paper);
                    
                    // Auto-reject all other REVIEWED papers from the same conference
                    List<Paper> otherReviewedPapers = paperRepository.findByConferenceNameAndStatus(
                        paper.getConferenceName(), "REVIEWED");
                    
                    for (Paper otherPaper : otherReviewedPapers) {
                        if (!otherPaper.getId().equals(paperId)) {
                            otherPaper.setStatus("REJECTED");
                            paperRepository.save(otherPaper);
                        }
                    }
                    
                    return true;
                })
                .orElse(false);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Reject a paper by admin (Final Decision)
     * @param paperId Paper ID to reject
     * @return true if successful, false otherwise
     */
    public boolean rejectPaper(Long paperId) {
        try {
            return paperRepository.findById(paperId)
                .map(paper -> {
                    paper.setStatus("REJECTED");
                    paperRepository.save(paper);
                    return true;
                })
                .orElse(false);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get all papers with REVIEWED status for admin decision-making
     * @return List of reviewed papers
     */
    public List<Paper> getReviewedPapers() {
        return paperRepository.findByStatus("REVIEWED");
    }
}
