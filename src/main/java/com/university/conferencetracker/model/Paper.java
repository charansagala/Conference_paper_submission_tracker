package com.university.conferencetracker.model;

import java.time.LocalDate;

/**
 * Paper Model Class (PLACEHOLDER FOR FUTURE IMPLEMENTATION)
 * 
 * Represents a conference paper submission.
 * This is a basic placeholder that will be expanded in future phases.
 * 
 * Future features will include:
 * - Paper submission
 * - Status tracking
 * - Deadline management
 * - Reviewer assignment
 */
public class Paper {
    
    private Long paperId;
    private String title;
    private String abstractText;
    private String authorUsername;
    private PaperStatus status;
    private LocalDate submissionDate;
    private LocalDate deadline;
    
    /**
     * Enum for Paper Status
     */
    public enum PaperStatus {
        DRAFT,          // Paper is being written
        SUBMITTED,      // Paper submitted for review
        UNDER_REVIEW,   // Currently being reviewed
        ACCEPTED,       // Paper accepted
        REJECTED,       // Paper rejected
        REVISION        // Needs revision
    }
    
    /**
     * Default Constructor
     */
    public Paper() {
    }
    
    /**
     * Parameterized Constructor
     */
    public Paper(Long paperId, String title, String abstractText, String authorUsername) {
        this.paperId = paperId;
        this.title = title;
        this.abstractText = abstractText;
        this.authorUsername = authorUsername;
        this.status = PaperStatus.DRAFT;
        this.submissionDate = LocalDate.now();
    }
    
    // Getters and Setters
    
    public Long getPaperId() {
        return paperId;
    }
    
    public void setPaperId(Long paperId) {
        this.paperId = paperId;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getAbstractText() {
        return abstractText;
    }
    
    public void setAbstractText(String abstractText) {
        this.abstractText = abstractText;
    }
    
    public String getAuthorUsername() {
        return authorUsername;
    }
    
    public void setAuthorUsername(String authorUsername) {
        this.authorUsername = authorUsername;
    }
    
    public PaperStatus getStatus() {
        return status;
    }
    
    public void setStatus(PaperStatus status) {
        this.status = status;
    }
    
    public LocalDate getSubmissionDate() {
        return submissionDate;
    }
    
    public void setSubmissionDate(LocalDate submissionDate) {
        this.submissionDate = submissionDate;
    }
    
    public LocalDate getDeadline() {
        return deadline;
    }
    
    public void setDeadline(LocalDate deadline) {
        this.deadline = deadline;
    }
    
    /**
     * Check if paper deadline has passed
     * @return true if deadline has passed
     */
    public boolean isDeadlinePassed() {
        if (deadline == null) {
            return false;
        }
        return LocalDate.now().isAfter(deadline);
    }
    
    @Override
    public String toString() {
        return "Paper{" +
                "paperId=" + paperId +
                ", title='" + title + '\'' +
                ", status=" + status +
                ", deadline=" + deadline +
                '}';
    }
}
