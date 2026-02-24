package com.university.conferencetracker.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDateTime;

/**
 * Paper Entity - Represents submitted research papers
 * Stored in 'papers' table
 */
@Entity
@Table(name = "papers")
public class Paper {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Author email is required")
    @Column(name = "author_email", nullable = false)
    private String authorEmail;
    
    @NotBlank(message = "Paper title is required")
    @Column(name = "paper_title", nullable = false)
    private String paperTitle;
    
    @NotBlank(message = "College name is required")
    @Column(name = "college_name", nullable = false)
    private String collegeName;
    
    @NotBlank(message = "Conference name is required")
    @Column(name = "conference_name", nullable = false)
    private String conferenceName;
    
    @Column(name = "file_path")
    private String filePath;
    
    @Column(name = "status", nullable = false)
    private String status = "SUBMITTED"; // SUBMITTED, UNDER_REVIEW, REVIEWED, ACCEPTED, REJECTED
    
    @Column(name = "uploaded_date")
    private LocalDateTime uploadedDate;
    
    @Column(name = "reviewer_id")
    private Long reviewerId; // ID of assigned reviewer
    
    @Column(name = "review_score")
    private Integer reviewScore; // Rating out of 10
    
    @Column(name = "review_comments", columnDefinition = "TEXT")
    private String reviewComments; // Reviewer's comments

    // Constructors
    public Paper() {
        this.uploadedDate = LocalDateTime.now();
        this.status = "SUBMITTED";
    }

    public Paper(String authorEmail, String paperTitle, String collegeName, String conferenceName, String filePath) {
        this.authorEmail = authorEmail;
        this.paperTitle = paperTitle;
        this.collegeName = collegeName;
        this.conferenceName = conferenceName;
        this.filePath = filePath;
        this.uploadedDate = LocalDateTime.now();
        this.status = "SUBMITTED";
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getAuthorEmail() {
        return authorEmail;
    }
    
    public void setAuthorEmail(String authorEmail) {
        this.authorEmail = authorEmail;
    }
    
    public String getPaperTitle() {
        return paperTitle;
    }
    
    public void setPaperTitle(String paperTitle) {
        this.paperTitle = paperTitle;
    }
    
    public String getCollegeName() {
        return collegeName;
    }
    
    public void setCollegeName(String collegeName) {
        this.collegeName = collegeName;
    }
    
    public String getConferenceName() {
        return conferenceName;
    }
    
    public void setConferenceName(String conferenceName) {
        this.conferenceName = conferenceName;
    }
    
    public String getFilePath() {
        return filePath;
    }
    
    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public LocalDateTime getUploadedDate() {
        return uploadedDate;
    }
    
    public void setUploadedDate(LocalDateTime uploadedDate) {
        this.uploadedDate = uploadedDate;
    }
    
    public Long getReviewerId() {
        return reviewerId;
    }
    
    public void setReviewerId(Long reviewerId) {
        this.reviewerId = reviewerId;
    }
    
    public Integer getReviewScore() {
        return reviewScore;
    }
    
    public void setReviewScore(Integer reviewScore) {
        this.reviewScore = reviewScore;
    }
    
    public String getReviewComments() {
        return reviewComments;
    }
    
    public void setReviewComments(String reviewComments) {
        this.reviewComments = reviewComments;
    }
    
    @Override
    public String toString() {
        return "Paper{" +
                "id=" + id +
                ", authorEmail='" + authorEmail + '\'' +
                ", paperTitle='" + paperTitle + '\'' +
                ", collegeName='" + collegeName + '\'' +
                ", conferenceName='" + conferenceName + '\'' +
                ", status='" + status + '\'' +
                ", uploadedDate=" + uploadedDate +
                ", reviewerId=" + reviewerId +
                '}';
    }
}
