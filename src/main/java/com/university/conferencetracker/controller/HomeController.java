package com.university.conferencetracker.controller;

import com.university.conferencetracker.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * Home Controller - Handles authentication (Login and Signup)
 * All validation is done server-side using Java
 * Uses separate tables for each role (Author, Reviewer, Admin)
 * */
@Controller
public class HomeController {

    @Autowired
    private UserService userService;
    /**
     * Home page - redirects to login
     */
    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    /**
     * Display login page
     */
    @GetMapping("/login")
    public String loginPage(
            @RequestParam(value = "success", required = false) String success,
            HttpSession session,
            Model model) {
        // If already logged in, redirect to dashboard
        if (session.getAttribute("userId") != null) {
            String role = (String) session.getAttribute("role");
            return "redirect:/" + role.toLowerCase() + "-dashboard";
        }
        
        // Add success message if signup was successful
        if ("true".equals(success)) {
            model.addAttribute("success", "Signup completed successfully. Please login.");
        }
        
        return "login";
    }

    /**
     * Handle login form submission - Server-side validation only
     * Authenticates against role-specific tables
     */
    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("role") String role,
            HttpSession session,
            Model model) {
        
        // Server-side validation
        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("error", "Email is required");
            return "login";
        }
        
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            model.addAttribute("error", "Invalid email format");
            return "login";
        }
        
        if (password == null || password.trim().isEmpty()) {
            model.addAttribute("error", "Password is required");
            return "login";
        }
        
        if (role == null || role.trim().isEmpty()) {
            model.addAttribute("error", "Please select a role");
            return "login";
        }
        
        // Authenticate user from role-specific table
        Object[] userData = userService.authenticateUser(email.trim(), password, role.toUpperCase());
        
        if (userData != null) {
            // Check account status (index 4 in the array)
            String status = (String) userData[4];
            
            if ("PENDING".equals(status)) {
                model.addAttribute("error", "Your account is waiting for admin approval. Please contact admin.");
                return "login";
            }
            
            if ("REJECTED".equals(status)) {
                model.addAttribute("error", "Your account has been rejected by admin. Please contact admin for more information.");
                return "login";
            }
            
            // Only APPROVED users can login
            if ("APPROVED".equals(status)) {
                // Login successful - create session
                session.setAttribute("userId", userData[0]);
                session.setAttribute("userName", userData[1]);
                session.setAttribute("email", userData[2]);
                session.setAttribute("role", userData[3]);
                
                // Redirect based on role
                String userRole = (String) userData[3];
                if ("AUTHOR".equals(userRole)) {
                    return "redirect:/author-dashboard";
                } else if ("REVIEWER".equals(userRole)) {
                    return "redirect:/reviewer-dashboard";
                } else if ("ADMIN".equals(userRole)) {
                    return "redirect:/admin-dashboard";
                }
            }
        }
        
        model.addAttribute("error", "Invalid email, password, or role combination");
        return "login";
    }

    /**
     * Display signup page
     */
    @GetMapping("/signup")
    public String signupPage() {
        return "signup";
    }

    /**
     * Handle signup form submission - Server-side validation only
     * Saves user to role-specific table
     */
    @PostMapping("/signup")
    public String signup(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword,
            @RequestParam("phoneNumber") String phoneNumber,
            @RequestParam("role") String role,
            Model model) {
        
        // Server-side validation
        if (role == null || role.trim().isEmpty()) {
            model.addAttribute("error", "Please select a role");
            return "signup";
        }
        
        // SECURITY: Block ADMIN role registration at controller level
        if ("ADMIN".equalsIgnoreCase(role.trim())) {
            model.addAttribute("error", "ADMIN role cannot be registered. Contact system administrator.");
            return "signup";
        }
        
        if (name == null || name.trim().isEmpty()) {
            model.addAttribute("error", "Full name is required");
            return "signup";
        }
        
        if (phoneNumber == null || phoneNumber.trim().isEmpty()) {
            model.addAttribute("error", "Phone number is required");
            return "signup";
        }
        
        if (!phoneNumber.matches("^[0-9]+$")) {
            model.addAttribute("error", "Phone number must contain only numbers");
            return "signup";
        }
        
        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("error", "Email is required");
            return "signup";
        }
        
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            model.addAttribute("error", "Invalid email format");
            return "signup";
        }
        
        if (password == null || password.trim().isEmpty()) {
            model.addAttribute("error", "Password is required");
            return "signup";
        }
        
        if (password.length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters");
            return "signup";
        }
        
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "signup";
        }
        
        // Register user in role-specific table
        try {
            boolean success = userService.registerUser(
                name.trim(), 
                email.trim(), 
                password, 
                phoneNumber.trim(),
                role.toUpperCase()
            );
            
            if (success) {
                // Registration successful - Redirect to login page with success parameter
                return "redirect:/login?success=true";
            } else {
                model.addAttribute("error", "User already exists with this email and role");
                return "signup";
            }
        } catch (SecurityException e) {
            // Catch ADMIN registration attempts
            model.addAttribute("error", e.getMessage());
            return "signup";
        }
    }

    /**
     * Handle logout
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
