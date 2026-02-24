-- ============================================
-- DEPRECATED: This file is kept for backward compatibility
-- MAIN FILE: Use database.sql for complete database setup
-- ============================================
-- This file only runs when using JPA auto-table creation
-- For manual database setup, run database.sql instead
-- ============================================

-- Insert default admin account (MySQL compatible - won't duplicate if already exists)
INSERT INTO admin_users (name, email, password, phone_number, created_at) 
VALUES ('System Administrator', 'admin@gmail.com', 'admin@123', '0000000000', NOW())
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  password = VALUES(password),
  phone_number = VALUES(phone_number);
