package com.university.conferencetracker.service;

import com.university.conferencetracker.model.Paper;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * Paper Service (PLACEHOLDER FOR FUTURE IMPLEMENTATION)
 * 
 * This service will handle:
 * - Paper submission
 * - Paper listing
 * - Status updates
 * - Deadline checking
 * - File archiving
 * 
 * Currently contains basic methods as placeholders
 */
@Service
public class PaperService {
    
    // In-memory storage for papers
    private Map<Long, Paper> papers;
    private Long nextPaperId;
    
    public PaperService() {
        this.papers = new HashMap<>();
        this.nextPaperId = 1L;
        initializeSamplePapers();
    }
    
    /**
     * Initialize sample papers for demonstration
     */
    private void initializeSamplePapers() {
        Paper paper1 = new Paper(nextPaperId++, 
            "Machine Learning in Healthcare", 
            "An analysis of ML applications in medical diagnosis",
            "writer1");
        paper1.setStatus(Paper.PaperStatus.SUBMITTED);
        paper1.setDeadline(LocalDate.now().plusDays(30));
        papers.put(paper1.getPaperId(), paper1);
        
        Paper paper2 = new Paper(nextPaperId++, 
            "Blockchain Technology Overview", 
            "A comprehensive study of distributed ledger systems",
            "writer2");
        paper2.setStatus(Paper.PaperStatus.UNDER_REVIEW);
        paper2.setDeadline(LocalDate.now().plusDays(15));
        papers.put(paper2.getPaperId(), paper2);
        
        System.out.println("Initialized " + papers.size() + " sample papers");
    }
    
    /**
     * Submit a new paper
     */
    public Paper submitPaper(Paper paper) {
        paper.setPaperId(nextPaperId++);
        paper.setSubmissionDate(LocalDate.now());
        paper.setStatus(Paper.PaperStatus.SUBMITTED);
        papers.put(paper.getPaperId(), paper);
        return paper;
    }
    
    /**
     * Get all papers by author
     */
    public List<Paper> getPapersByAuthor(String username) {
        return papers.values().stream()
            .filter(p -> p.getAuthorUsername().equals(username))
            .collect(Collectors.toList());
    }
    
    /**
     * Get all papers (for reviewers and admin)
     */
    public List<Paper> getAllPapers() {
        return new ArrayList<>(papers.values());
    }
    
    /**
     * Get papers by status
     */
    public List<Paper> getPapersByStatus(Paper.PaperStatus status) {
        return papers.values().stream()
            .filter(p -> p.getStatus() == status)
            .collect(Collectors.toList());
    }
    
    /**
     * Update paper status
     */
    public boolean updatePaperStatus(Long paperId, Paper.PaperStatus newStatus) {
        Paper paper = papers.get(paperId);
        if (paper != null) {
            paper.setStatus(newStatus);
            return true;
        }
        return false;
    }
    
    /**
     * Check if deadline is approaching (within 7 days)
     */
    public List<Paper> getDeadlineApproachingPapers(String username) {
        LocalDate weekFromNow = LocalDate.now().plusDays(7);
        return papers.values().stream()
            .filter(p -> p.getAuthorUsername().equals(username))
            .filter(p -> p.getDeadline() != null)
            .filter(p -> p.getDeadline().isBefore(weekFromNow) && !p.isDeadlinePassed())
            .collect(Collectors.toList());
    }
    
    /**
     * Get paper by ID
     */
    public Paper getPaperById(Long paperId) {
        return papers.get(paperId);
    }
}
