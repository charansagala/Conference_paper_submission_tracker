-- ============================================
-- CONFERENCE TRACKER - COMPLETE DATABASE SETUP
-- Consolidated database setup script with all functionalities
-- Date: February 24, 2026
-- ============================================
-- This script includes:
-- 1. Database and table creation
-- 2. Account approval system (status columns)
-- 3. Default admin account insertion
-- 4. Reviewer assignment for papers
-- 5. Sample data (commented out)
-- ============================================

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS conference_tracker;
USE conference_tracker;

-- ============================================
-- 1. AUTHOR_USERS TABLE (with approval status)
-- ============================================
CREATE TABLE IF NOT EXISTS author_users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT 'Account status: PENDING, APPROVED, REJECTED',
    INDEX idx_email (email),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. REVIEWER_USERS TABLE (with approval status)
-- ============================================
CREATE TABLE IF NOT EXISTS reviewer_users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT 'Account status: PENDING, APPROVED, REJECTED',
    INDEX idx_email (email),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. ADMIN_USERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS admin_users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. PAPERS TABLE (with reviewer assignment)
-- ============================================
-- Paper Status Workflow:
-- 1. SUBMITTED - Initial status when author uploads paper
-- 2. UNDER_REVIEW - Admin assigns paper to a reviewer
-- 3. REVIEWED - Reviewer submits review with score and comments
-- 4. ACCEPTED - Admin accepts the paper (auto-rejects others from same conference)
-- 5. REJECTED - Admin rejects the paper OR auto-rejected when another paper is accepted
-- ============================================
CREATE TABLE IF NOT EXISTS papers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    author_email VARCHAR(255) NOT NULL,
    paper_title VARCHAR(255) NOT NULL,
    college_name VARCHAR(255) NOT NULL,
    conference_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500),
    status VARCHAR(50) NOT NULL DEFAULT 'SUBMITTED' COMMENT 'SUBMITTED, UNDER_REVIEW, REVIEWED, ACCEPTED, REJECTED',
    uploaded_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewer_id BIGINT DEFAULT NULL COMMENT 'Assigned reviewer ID',
    review_score INT DEFAULT NULL COMMENT 'Review score (1-10)',
    review_comments TEXT DEFAULT NULL COMMENT 'Reviewer feedback',
    INDEX idx_author_email (author_email),
    INDEX idx_college_conference (college_name, conference_name),
    INDEX idx_status (status),
    INDEX idx_reviewer_id (reviewer_id),
    FOREIGN KEY (reviewer_id) REFERENCES reviewer_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 5. INSERT DEFAULT ADMIN ACCOUNT
-- Email: admin@gmail.com
-- Password: admin@123
-- ============================================
-- This won't duplicate if admin already exists
INSERT INTO admin_users (name, email, password, phone_number, created_at) 
VALUES ('System Administrator', 'admin@gmail.com', 'admin@123', '0000000000', NOW())
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  password = VALUES(password),
  phone_number = VALUES(phone_number);

-- ============================================
-- 6. MIGRATE EXISTING DATA (if upgrading)
-- ============================================
-- If you're upgrading from old schema, these add status columns
-- These will only run if columns don't exist yet

-- For author_users (only if status column doesn't exist)
-- ALTER TABLE author_users 
-- ADD COLUMN IF NOT EXISTS status VARCHAR(20) NOT NULL DEFAULT 'PENDING';

-- For reviewer_users (only if status column doesn't exist)
-- ALTER TABLE reviewer_users 
-- ADD COLUMN IF NOT EXISTS status VARCHAR(20) NOT NULL DEFAULT 'PENDING';

-- Set existing users to APPROVED (if you had users before adding status)
-- UPDATE author_users SET status = 'APPROVED' WHERE status = 'PENDING' AND created_at < NOW();
-- UPDATE reviewer_users SET status = 'APPROVED' WHERE status = 'PENDING' AND created_at < NOW();

-- ============================================
-- 7. SAMPLE DATA (OPTIONAL - FOR TESTING)
-- ============================================
-- Uncomment below to insert sample users for testing

-- Sample Author (APPROVED status for immediate testing)
-- INSERT INTO author_users (name, email, password, phone_number, status) 
-- VALUES ('John Author', 'author@test.com', 'password123', '1234567890', 'APPROVED')
-- ON DUPLICATE KEY UPDATE name=name;

-- Sample Reviewer (APPROVED status for immediate testing)
-- INSERT INTO reviewer_users (name, email, password, phone_number, status) 
-- VALUES ('Jane Reviewer', 'reviewer@test.com', 'password123', '0987654321', 'APPROVED')
-- ON DUPLICATE KEY UPDATE name=name;

-- Sample Papers
-- INSERT INTO papers (author_email, paper_title, college_name, conference_name, file_path, status)
-- VALUES 
-- ('author@test.com', 'Machine Learning in Healthcare', 'MIT', 'IEEE ICML 2026', 'uploads/papers/sample1.pdf', 'SUBMITTED'),
-- ('author@test.com', 'Blockchain Security Analysis', 'Stanford', 'ACM CCS 2026', 'uploads/papers/sample2.pdf', 'UNDER_REVIEW')
-- ON DUPLICATE KEY UPDATE paper_title=paper_title;

-- ============================================
-- 8. VERIFICATION QUERIES
-- ============================================

-- Check table structures
-- DESCRIBE author_users;
-- DESCRIBE reviewer_users;
-- DESCRIBE admin_users;
-- DESCRIBE papers;

-- Count records in all tables
-- SELECT 'Authors' as TableName, COUNT(*) as RecordCount FROM author_users
-- UNION ALL
-- SELECT 'Reviewers', COUNT(*) FROM reviewer_users
-- UNION ALL
-- SELECT 'Admins', COUNT(*) FROM admin_users
-- UNION ALL
-- SELECT 'Papers', COUNT(*) FROM papers;

-- Show all users with their status
-- SELECT 
--     id, name, email, 'AUTHOR' as role, status, created_at
-- FROM author_users
-- UNION ALL
-- SELECT 
--     id, name, email, 'REVIEWER' as role, status, created_at
-- FROM reviewer_users
-- UNION ALL
-- SELECT 
--     id, name, email, 'ADMIN' as role, 'APPROVED' as status, created_at
-- FROM admin_users
-- ORDER BY created_at DESC;

-- ============================================
-- NOTES FOR DEVELOPERS
-- ============================================
-- 
-- ACCOUNT APPROVAL SYSTEM:
-- 1. All NEW signups have status = 'PENDING' by default
-- 2. Only APPROVED users can login and access dashboards
-- 3. PENDING users see: "Your account is waiting for admin approval"
-- 4. REJECTED users see: "Your account has been rejected by admin"
-- 5. Admin account is auto-created with credentials:
--    Email: admin@gmail.com
--    Password: admin@123
-- 
-- PAPER REVIEW SYSTEM:
-- 1. Papers can be assigned to reviewers (reviewer_id column)
-- 2. Reviewers can add review_score and review_comments
-- 3. Paper status: SUBMITTED, UNDER_REVIEW, REVIEWED, etc.
-- 
-- SECURITY NOTES:
-- 1. Passwords stored in plain text (for development only)
-- 2. For production, implement BCrypt or similar hashing
-- 3. Change admin password after first login
-- 4. Use environment variables for sensitive data
-- 
-- ============================================
