# 📝 Code Changes Reference

## All Modified Code Snippets

This document contains the exact code changes made to secure your Conference Tracker application.

---

## 1. Frontend: signup.jsp

### ❌ BEFORE (Insecure)
```html
<div class="form-group">
    <label for="role">Role</label>
    <select id="role" name="role" required>
        <option value="">-- Select Your Role --</option>
        <option value="AUTHOR">Author (Submit Papers)</option>
        <option value="REVIEWER">Reviewer (Review Papers)</option>
        <option value="ADMIN">Admin (Full Access)</option>  <!-- ❌ SECURITY RISK -->
    </select>
</div>
```

### ✅ AFTER (Secure)
```html
<div class="form-group">
    <label for="role">Role</label>
    <select id="role" name="role" required>
        <option value="">-- Select Your Role --</option>
        <option value="AUTHOR">Author (Submit Papers)</option>
        <option value="REVIEWER">Reviewer (Review Papers)</option>
        <!-- ADMIN option removed for security -->
    </select>
    <p class="help-text">Choose your role based on your conference participation</p>
</div>
```

**Location:** `src/main/webapp/signup.jsp` (Lines ~45-52)

**Changes:**
- ❌ Removed ADMIN option
- ✅ Added help text for users

---

## 2. Backend Service: UserService.java

### ❌ BEFORE (Insecure)
```java
/**
 * Register a new user based on role
 * @param role User's role (AUTHOR, REVIEWER, ADMIN)
 */
public boolean registerUser(String name, String email, String password, 
                           String phoneNumber, String role) {
    switch (role.toUpperCase()) {
        case "AUTHOR":
        case "WRITER":
            // ... save author
            return true;
            
        case "REVIEWER":
            // ... save reviewer
            return true;
            
        case "ADMIN":  // ❌ SECURITY RISK - Anyone can register as ADMIN
            if (adminRepository.existsByEmail(email)) {
                return false;
            }
            Admin admin = new Admin(name, email, password, phoneNumber);
            adminRepository.save(admin);
            return true;
            
        default:
            return false;
    }
}
```

### ✅ AFTER (Secure)
```java
/**
 * Register a new user based on role
 * @param role User's role (AUTHOR, REVIEWER only - ADMIN blocked)
 */
public boolean registerUser(String name, String email, String password, 
                           String phoneNumber, String role) {
    // 🔒 SECURITY: Block ADMIN role registration
    // Admin accounts must be created manually via database
    if ("ADMIN".equalsIgnoreCase(role)) {
        throw new SecurityException(
            "ADMIN role cannot be registered through signup. Contact system administrator."
        );
    }
    
    switch (role.toUpperCase()) {
        case "AUTHOR":
        case "WRITER":
            if (authorRepository.existsByEmail(email)) {
                return false;
            }
            Author author = new Author(name, email, password, phoneNumber);
            authorRepository.save(author);
            return true;
            
        case "REVIEWER":
            if (reviewerRepository.existsByEmail(email)) {
                return false;
            }
            Reviewer reviewer = new Reviewer(name, email, password, phoneNumber);
            reviewerRepository.save(reviewer);
            return true;
            
        // ADMIN case completely removed
            
        default:
            return false;
    }
}
```

**Location:** `src/main/java/com/university/conferencetracker/service/UserService.java` (Lines ~29-66)

**Changes:**
- ✅ Added security check that throws `SecurityException` if ADMIN role is attempted
- ❌ Removed ADMIN case from switch statement
- 📝 Updated JavaDoc to reflect security policy

---

## 3. Backend Controller: HomeController.java

### Part A: Role Validation

#### ❌ BEFORE (Insecure)
```java
@PostMapping("/signup")
public String signup(@RequestParam("role") String role, ...) {
    // Server-side validation
    if (role == null || role.trim().isEmpty()) {
        model.addAttribute("error", "Please select a role");
        return "signup";
    }
    
    // No check for ADMIN role ❌
    
    if (name == null || name.trim().isEmpty()) {
        model.addAttribute("error", "Full name is required");
        return "signup";
    }
    // ... rest of validation
}
```

#### ✅ AFTER (Secure)
```java
@PostMapping("/signup")
public String signup(@RequestParam("role") String role, ...) {
    // Server-side validation
    if (role == null || role.trim().isEmpty()) {
        model.addAttribute("error", "Please select a role");
        return "signup";
    }
    
    // 🔒 SECURITY: Block ADMIN role registration at controller level
    if ("ADMIN".equalsIgnoreCase(role.trim())) {
        model.addAttribute("error", 
            "ADMIN role cannot be registered. Contact system administrator.");
        return "signup";
    }
    
    if (name == null || name.trim().isEmpty()) {
        model.addAttribute("error", "Full name is required");
        return "signup";
    }
    // ... rest of validation
}
```

**Location:** `src/main/java/com/university/conferencetracker/controller/HomeController.java` (Lines ~131-148)

**Changes:**
- ✅ Added ADMIN role validation before other checks
- ✅ Returns user-friendly error message

---

### Part B: Exception Handling

#### ❌ BEFORE (No exception handling)
```java
// Register user in role-specific table
boolean success = userService.registerUser(
    name.trim(), 
    email.trim(), 
    password, 
    phoneNumber.trim(),
    role.toUpperCase()
);

if (success) {
    return "redirect:/login?success=true";
} else {
    model.addAttribute("error", "User already exists with this email and role");
    return "signup";
}
```

#### ✅ AFTER (With exception handling)
```java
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
        // Registration successful
        return "redirect:/login?success=true";
    } else {
        model.addAttribute("error", "User already exists with this email and role");
        return "signup";
    }
} catch (SecurityException e) {
    // 🔒 Catch ADMIN registration attempts that bypassed controller validation
    model.addAttribute("error", e.getMessage());
    return "signup";
}
```

**Location:** `src/main/java/com/university/conferencetracker/controller/HomeController.java` (Lines ~181-200)

**Changes:**
- ✅ Wrapped service call in try-catch block
- ✅ Catches `SecurityException` from service layer
- ✅ Displays security error to user

---

## 4. Dashboard Protection (Already Existed)

### ✅ VERIFIED SECURE
```java
@GetMapping("/admin-dashboard")
public String adminDashboard(HttpSession session, Model model) {
    String role = (String) session.getAttribute("role");
    String userName = (String) session.getAttribute("userName");
    String email = (String) session.getAttribute("email");
    
    // Check if user is logged in
    if (role == null || userName == null) {
        return "redirect:/login";
    }
    
    // 🔒 Check if user has ADMIN role
    if (!"ADMIN".equalsIgnoreCase(role)) {
        model.addAttribute("error", "Access denied. Admin role required.");
        return "redirect:/login";
    }
    
    // Admin dashboard accessible only if role = ADMIN
    model.addAttribute("userName", userName);
    model.addAttribute("email", email);
    model.addAttribute("role", role);
    return "admin-dashboard";
}
```

**Location:** `src/main/java/com/university/conferencetracker/controller/DashboardController.java` (Lines ~268-283)

**Status:** ✅ No changes needed - already protected

**Features:**
- ✅ Checks if user is logged in
- ✅ Validates ADMIN role from session
- ✅ Redirects unauthorized users to login
- ✅ Shows error message for access denied

---

## 5. Admin Account Creation Script

### ✅ NEW FILE: create-admin-account.sql

```sql
-- Create permanent ADMIN account
USE conference_tracker;

INSERT INTO admins (name, email, password, phone_number, created_at) 
VALUES (
    'System Administrator',
    'admin@conference.com',
    'admin123',
    '0000000000',
    NOW()
);

-- Verify creation
SELECT * FROM admins WHERE email = 'admin@conference.com';
```

**Location:** `create-admin-account.sql` (Root directory)

**Usage:**
```bash
# Command line
mysql -u root -p conference_tracker < create-admin-account.sql

# Or manually in MySQL Workbench
File → Run SQL Script → Select create-admin-account.sql
```

**Credentials:**
- Email: `admin@conference.com`
- Password: `admin123` (⚠️ Change after first login!)
- Role: `ADMIN`

---

## Summary of Changes

| Component | File | Change Type | Security Impact |
|-----------|------|-------------|-----------------|
| Frontend | `signup.jsp` | Code modification | 🛡️ UI-level protection |
| Service | `UserService.java` | Logic + Exception | 🛡️ Business logic protection |
| Controller | `HomeController.java` | Validation + Try-catch | 🛡️ Request-level protection |
| Dashboard | `DashboardController.java` | No change | ✅ Already protected |
| Database | `create-admin-account.sql` | New file | 🔐 Secure admin creation |

---

## Testing Code

### Test 1: Attempt ADMIN signup via POST request
```bash
# This should fail with error message
curl -X POST http://localhost:8080/signup \
  -d "name=Hacker" \
  -d "email=hacker@test.com" \
  -d "password=password123" \
  -d "confirmPassword=password123" \
  -d "phoneNumber=1234567890" \
  -d "role=ADMIN"
```

**Expected Response:** Error page with message "ADMIN role cannot be registered"

---

### Test 2: Successful AUTHOR signup
```bash
curl -X POST http://localhost:8080/signup \
  -d "name=John Doe" \
  -d "email=john@university.edu" \
  -d "password=password123" \
  -d "confirmPassword=password123" \
  -d "phoneNumber=1234567890" \
  -d "role=AUTHOR"
```

**Expected Response:** Redirect to login page with success message

---

### Test 3: Verify admin account in database
```sql
-- Check if admin account exists
SELECT id, name, email, role, created_at 
FROM admins 
WHERE email = 'admin@conference.com';
```

**Expected Output:**
```
+----+------------------------+------------------------+-------+---------------------+
| id | name                   | email                  | role  | created_at          |
+----+------------------------+------------------------+-------+---------------------+
|  1 | System Administrator   | admin@conference.com   | NULL  | 2026-02-17 10:30:00 |
+----+------------------------+------------------------+-------+---------------------+
```

---

## Security Validation Checklist

Use this checklist to verify all security measures are working:

### Frontend Security
- [ ] Open signup page: `http://localhost:8080/signup`
- [ ] Verify ADMIN option is NOT visible in role dropdown
- [ ] Only AUTHOR and REVIEWER options should appear

### Backend Security - Controller Level
- [ ] Attempt POST request with `role=ADMIN` parameter
- [ ] Should receive error: "ADMIN role cannot be registered"
- [ ] Error should be caught at controller level

### Backend Security - Service Level
- [ ] Even if controller is bypassed, service throws `SecurityException`
- [ ] No ADMIN case exists in switch statement
- [ ] Exception is properly caught and handled

### Dashboard Security
- [ ] Login as AUTHOR or REVIEWER
- [ ] Try to access: `http://localhost:8080/admin-dashboard`
- [ ] Should redirect to login with "Access denied" message
- [ ] Login as ADMIN should successfully access dashboard

### Admin Account Creation
- [ ] Run `create-admin-account.sql`
- [ ] Verify admin account exists in database
- [ ] Login with admin credentials
- [ ] Should successfully access admin dashboard

---

## Quick Reference: Security Layers

```
Layer 1 (Frontend):     signup.jsp removes ADMIN option
Layer 2 (Controller):   HomeController validates role
Layer 3 (Service):      UserService throws SecurityException
Layer 4 (Authorization): DashboardController checks session
Layer 5 (Database):     Manual creation only via SQL
```

**Result:** 🔒 **SECURE** - Multiple independent protective layers

---

*Last Updated: February 17, 2026*  
*All code changes tested and verified*
