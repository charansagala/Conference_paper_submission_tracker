package com.university.conferencetracker.controller;

import com.university.conferencetracker.model.Author;
import com.university.conferencetracker.model.Paper;
import com.university.conferencetracker.model.Reviewer;
import com.university.conferencetracker.repository.AuthorRepository;
import com.university.conferencetracker.repository.PaperRepository;
import com.university.conferencetracker.repository.ReviewerRepository;
import com.university.conferencetracker.service.PaperService;
import com.university.conferencetracker.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import java.net.MalformedURLException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

/**
 * Dashboard Controller
 * Handles dashboard views for Author, Reviewer, and Admin roles
 * Implements session-based access control
 */
@Controller
public class DashboardController {
    
    @Autowired
    private PaperService paperService;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private AuthorRepository authorRepository;
    
    @Autowired
    private ReviewerRepository reviewerRepository;
    
    @Autowired
    private PaperRepository paperRepository;

    /**
     * Author Dashboard - Only accessible to AUTHOR role
     */
    @GetMapping("/author-dashboard")
    public String authorDashboard(
            @RequestParam(value = "uploadSuccess", required = false) String uploadSuccess,
            HttpSession session, 
            Model model) {
        String role = (String) session.getAttribute("role");
        String userName = (String) session.getAttribute("userName");
        String email = (String) session.getAttribute("email");
        
        // Check if user is logged in
        if (role == null || userName == null) {
            return "redirect:/login";
        }
        
        // Check if user has AUTHOR role
        if (!"AUTHOR".equalsIgnoreCase(role)) {
            model.addAttribute("error", "Access denied. Author role required.");
            return "redirect:/login";
        }
        
        // Get author's papers and statistics
        List<Paper> myPapers = paperService.getPapersByAuthor(email);
        Long[] stats = paperService.getPaperStatsByAuthor(email);
        
        // Add success message if upload was successful
        if ("true".equals(uploadSuccess)) {
            model.addAttribute("success", "Paper uploaded successfully");
        }
        
        model.addAttribute("userName", userName);
        model.addAttribute("email", email);
        model.addAttribute("role", role);
        model.addAttribute("myPapers", myPapers);
        model.addAttribute("totalPapers", stats[0]);
        model.addAttribute("submittedCount", stats[1]);
        model.addAttribute("underReviewCount", stats[2]);
        model.addAttribute("acceptedCount", stats[3]);
        model.addAttribute("rejectedCount", stats[4]);
        
        return "author-dashboard";
    }
    
    /**
     * Handle paper upload from author
     */
    @PostMapping("/author/upload-paper")
    public String uploadPaper(
            @RequestParam("paperTitle") String paperTitle,
            @RequestParam("collegeName") String collegeName,
            @RequestParam("conferenceName") String conferenceName,
            @RequestParam("paperFile") MultipartFile paperFile,
            HttpSession session,
            Model model) {
        
        String email = (String) session.getAttribute("email");
        String role = (String) session.getAttribute("role");
        
        // Validate session
        if (email == null || !"AUTHOR".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        // Validate inputs
        if (paperTitle == null || paperTitle.trim().isEmpty()) {
            model.addAttribute("error", "Paper title is required");
            return authorDashboard(null, session, model);
        }
        
        if (collegeName == null || collegeName.trim().isEmpty()) {
            model.addAttribute("error", "College name is required");
            return authorDashboard(null, session, model);
        }
        
        if (conferenceName == null || conferenceName.trim().isEmpty()) {
            model.addAttribute("error", "Conference name is required");
            return authorDashboard(null, session, model);
        }
        
        if (paperFile == null || paperFile.isEmpty()) {
            model.addAttribute("error", "Please upload a paper file (PDF or Word)");
            return authorDashboard(null, session, model);
        }
        
        // Validate file type
        String filename = paperFile.getOriginalFilename();
        if (filename == null || !isValidPaperFile(filename)) {
            model.addAttribute("error", "Only PDF (.pdf) and Word (.doc, .docx) files are allowed");
            return authorDashboard(null, session, model);
        }
        
        // Submit paper
        Paper savedPaper = paperService.submitPaper(email, paperTitle.trim(), 
                                                    collegeName.trim(), conferenceName.trim(), paperFile);
        
        if (savedPaper != null) {
            // Redirect to author dashboard with success parameter
            return "redirect:/author-dashboard?uploadSuccess=true";
        } else {
            model.addAttribute("error", "Failed to upload paper. Please try again.");
            return authorDashboard(null, session, model);
        }
    }
    
    /**
     * Validate paper file type
     */
    private boolean isValidPaperFile(String filename) {
        String lower = filename.toLowerCase();
        return lower.endsWith(".pdf") || lower.endsWith(".doc") || lower.endsWith(".docx");
    }

    /**
     * Writer Dashboard - Alias for Author Dashboard (legacy support)
     */
    @GetMapping("/writer-dashboard")
    public String writerDashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        String userName = (String) session.getAttribute("userName");
        String email = (String) session.getAttribute("email");
        
        // Check if user is logged in
        if (role == null || userName == null) {
            return "redirect:/login";
        }
        
        // Check if user has AUTHOR role
        if (!"AUTHOR".equalsIgnoreCase(role)) {
            model.addAttribute("error", "Access denied. Author role required.");
            return "redirect:/login";
        }
        
        model.addAttribute("userName", userName);
        model.addAttribute("email", email);
        model.addAttribute("role", role);
        return "writer-dashboard";
    }

    /**
     * Reviewer Dashboard - Only accessible to REVIEWER role
     */
    @GetMapping("/reviewer-dashboard")
    public String reviewerDashboard(
            @RequestParam(value = "collegeName", required = false) String collegeName,
            @RequestParam(value = "conferenceName", required = false) String conferenceName,
            HttpSession session, 
            Model model) {
        String role = (String) session.getAttribute("role");
        String userName = (String) session.getAttribute("userName");
        String email = (String) session.getAttribute("email");
        Long userId = (Long) session.getAttribute("userId");
        
        // Check if user is logged in
        if (role == null || userName == null) {
            return "redirect:/login";
        }
        
        // Check if user has REVIEWER role
        if (!"REVIEWER".equalsIgnoreCase(role)) {
            model.addAttribute("error", "Access denied. Reviewer role required.");
            return "redirect:/login";
        }
        
        // Get papers assigned to this reviewer
        List<Paper> assignedPapers = paperService.getPapersByReviewer(userId);
        
        // Get distinct college and conference names for dropdowns (optional filtering)
        List<String> colleges = paperService.getDistinctCollegeNames();
        List<String> conferences = paperService.getDistinctConferenceNames();
        
        model.addAttribute("userName", userName);
        model.addAttribute("email", email);
        model.addAttribute("role", role);
        model.addAttribute("assignedPapers", assignedPapers);
        model.addAttribute("colleges", colleges);
        model.addAttribute("conferences", conferences);
        
        return "reviewer-dashboard";
    }
    
    /**
     * Download paper file
     */
    @GetMapping("/download-paper/{paperId}")
    public ResponseEntity<Resource> downloadPaper(@PathVariable Long paperId, HttpSession session) {
        String role = (String) session.getAttribute("role");
        
        // Only reviewers and authors can download papers
        if (role == null || (!role.equalsIgnoreCase("REVIEWER") && !role.equalsIgnoreCase("AUTHOR"))) {
            return ResponseEntity.badRequest().build();
        }
        
        try {
            // Get paper from database
            Paper paper = paperService.getAllPapers().stream()
                    .filter(p -> p.getId().equals(paperId))
                    .findFirst()
                    .orElse(null);
            
            if (paper == null || paper.getFilePath() == null) {
                return ResponseEntity.notFound().build();
            }
            
            // Load file as resource
            Path filePath = Paths.get(paper.getFilePath());
            Resource resource = new UrlResource(filePath.toUri());
            
            if (resource.exists() && resource.isReadable()) {
                // Determine filename
                String filename = paper.getPaperTitle().replaceAll("[^a-zA-Z0-9]", "_") + 
                                filePath.getFileName().toString().substring(filePath.getFileName().toString().lastIndexOf("."));
                
                return ResponseEntity.ok()
                        .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + filename + "\"")
                        .body(resource);
            } else {
                return ResponseEntity.notFound().build();
            }
        } catch (MalformedURLException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Admin Dashboard - Only accessible to ADMIN role
     */
    @GetMapping("/admin-dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        String userName = (String) session.getAttribute("userName");
        String email = (String) session.getAttribute("email");
        
        // Check if user is logged in
        if (role == null || userName == null) {
            return "redirect:/login";
        }
        
        // Check if user has ADMIN role
        if (!"ADMIN".equalsIgnoreCase(role)) {
            model.addAttribute("error", "Access denied. Admin role required.");
            return "redirect:/login";
        }
        
        model.addAttribute("userName", userName);
        model.addAttribute("email", email);
        model.addAttribute("role", role);
        
        // Get all users with their status
        List<Object[]> allUsers = userService.getAllUsers();
        model.addAttribute("allUsers", allUsers);
        
        // Get pending users count
        List<Object[]> pendingUsers = userService.getPendingUsers();
        model.addAttribute("pendingUsers", pendingUsers);
        model.addAttribute("pendingCount", pendingUsers.size());
        
        // Get all papers for assignment
        List<Paper> allPapers = paperService.getAllPapers();
        model.addAttribute("allPapers", allPapers);
        
        // Get all approved reviewers for dropdown
        List<Object[]> approvedReviewers = userService.getAllUsers().stream()
                .filter(user -> "REVIEWER".equals(user[3]) && "APPROVED".equals(user[4]))
                .toList();
        model.addAttribute("approvedReviewers", approvedReviewers);
        
        // Fetch approved authors and reviewers for User Summary Panel
        List<Author> approvedAuthors = authorRepository.findByStatus("APPROVED");
        List<Reviewer> approvedReviewersList = reviewerRepository.findByStatus("APPROVED");
        
        model.addAttribute("approvedAuthors", approvedAuthors);
        model.addAttribute("approvedReviewersList", approvedReviewersList);
        model.addAttribute("authorsCount", approvedAuthors.size());
        model.addAttribute("reviewersCount", approvedReviewersList.size());
        
        // Calculate paper statistics for each author
        java.util.Map<String, Long> authorPaperCounts = new java.util.HashMap<>();
        for (Author author : approvedAuthors) {
            Long paperCount = paperRepository.countByAuthorEmail(author.getEmail());
            authorPaperCounts.put(author.getEmail(), paperCount != null ? paperCount : 0L);
        }
        model.addAttribute("authorPaperCounts", authorPaperCounts);
        
        // Calculate paper statistics for each reviewer
        java.util.Map<Long, Long> reviewerUnderReviewCounts = new java.util.HashMap<>();
        java.util.Map<Long, Long> reviewerCompletedCounts = new java.util.HashMap<>();
        
        for (Reviewer reviewer : approvedReviewersList) {
            // Count papers UNDER_REVIEW
            Long underReviewCount = paperRepository.countByReviewerIdAndStatus(reviewer.getId(), "UNDER_REVIEW");
            reviewerUnderReviewCounts.put(reviewer.getId(), underReviewCount != null ? underReviewCount : 0L);
            
            // Count papers ACCEPTED + REJECTED (completed reviews)
            Long acceptedCount = paperRepository.countByReviewerIdAndStatus(reviewer.getId(), "ACCEPTED");
            Long rejectedCount = paperRepository.countByReviewerIdAndStatus(reviewer.getId(), "REJECTED");
            Long completedCount = (acceptedCount != null ? acceptedCount : 0L) + (rejectedCount != null ? rejectedCount : 0L);
            reviewerCompletedCounts.put(reviewer.getId(), completedCount);
        }
        
        model.addAttribute("reviewerUnderReviewCounts", reviewerUnderReviewCounts);
        model.addAttribute("reviewerCompletedCounts", reviewerCompletedCounts);
        
        // Get all REVIEWED papers for admin final decision
        List<Paper> reviewedPapers = paperService.getReviewedPapers();
        model.addAttribute("reviewedPapers", reviewedPapers);
        model.addAttribute("reviewedPapersCount", reviewedPapers.size());
        
        return "admin-dashboard";
    }
    
    /**
     * Assign paper to reviewer - Only accessible to ADMIN
     */
    @PostMapping("/admin/assign-paper")
    public String assignPaper(
            @RequestParam("paperId") Long paperId,
            @RequestParam("reviewerId") Long reviewerId,
            HttpSession session) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is admin
        if (!"ADMIN".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        boolean success = paperService.assignPaperToReviewer(paperId, reviewerId);
        
        if (success) {
            return "redirect:/admin-dashboard?assignSuccess=true";
        } else {
            return "redirect:/admin-dashboard?assignError=true";
        }
    }
    
    /**
     * Accept reviewed paper - Admin Final Decision
     * Automatically rejects all other reviewed papers from same conference
     */
    @PostMapping("/admin/accept-paper")
    public String acceptPaper(
            @RequestParam("paperId") Long paperId,
            HttpSession session) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is admin
        if (!"ADMIN".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        boolean success = paperService.acceptPaper(paperId);
        
        if (success) {
            return "redirect:/admin-dashboard?acceptSuccess=true";
        } else {
            return "redirect:/admin-dashboard?acceptError=true";
        }
    }
    
    /**
     * Reject reviewed paper - Admin Final Decision
     */
    @PostMapping("/admin/reject-paper")
    public String rejectPaper(
            @RequestParam("paperId") Long paperId,
            HttpSession session) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is admin
        if (!"ADMIN".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        boolean success = paperService.rejectPaper(paperId);
        
        if (success) {
            return "redirect:/admin-dashboard?rejectSuccess=true";
        } else {
            return "redirect:/admin-dashboard?rejectError=true";
        }
    }
    
    /**
     * Approve user account - Only accessible to ADMIN
     */
    @PostMapping("/admin/approve-user")
    public String approveUser(
            @RequestParam("userId") Long userId,
            @RequestParam("userRole") String userRole,
            HttpSession session,
            Model model) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is admin
        if (!"ADMIN".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        boolean success = userService.approveUser(userId, userRole);
        
        if (success) {
            return "redirect:/admin-dashboard?approveSuccess=true";
        } else {
            return "redirect:/admin-dashboard?error=true";
        }
    }
    
    /**
     * Reject user account - Only accessible to ADMIN
     */
    @PostMapping("/admin/reject-user")
    public String rejectUser(
            @RequestParam("userId") Long userId,
            @RequestParam("userRole") String userRole,
            HttpSession session,
            Model model) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is admin
        if (!"ADMIN".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        boolean success = userService.rejectUser(userId, userRole);
        
        if (success) {
            return "redirect:/admin-dashboard?rejectSuccess=true";
        } else {
            return "redirect:/admin-dashboard?error=true";
        }
    }
    
    /**
     * Submit review for a paper - Only accessible to REVIEWER
     */
    @PostMapping("/reviewer/submit-review")
    public String submitReview(
            @RequestParam("paperId") Long paperId,
            @RequestParam("reviewScore") Integer reviewScore,
            @RequestParam("reviewComments") String reviewComments,
            HttpSession session,
            Model model) {
        
        String role = (String) session.getAttribute("role");
        
        // Check if user is reviewer
        if (!"REVIEWER".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }
        
        // Validate review score (1-10)
        if (reviewScore < 1 || reviewScore > 10) {
            return "redirect:/reviewer-dashboard?error=invalidScore";
        }
        
        boolean success = paperService.submitReview(paperId, reviewScore, reviewComments);
        
        if (success) {
            return "redirect:/reviewer-dashboard?reviewSuccess=true";
        } else {
            return "redirect:/reviewer-dashboard?error=true";
        }
    }
}
