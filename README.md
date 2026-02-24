# Conference Tracker - Java Spring Boot Application

## 🎓 University Project
**Conference Paper Submission Tracker** - Complete authentication system with MySQL database

## Technology Stack
- **Backend**: Java 21 LTS with Spring Boot 3.2.1
- **Frontend**: JSP (No JavaScript - 100% Server-side validation)
- **Database**: MySQL with JPA/Hibernate
- **Server**: Embedded Tomcat
- **Architecture**: MVC Pattern

## Features Implemented (Phase 1)
✅ User Registration (Sign Up)
✅ User Login with Email, Password & Role
✅ Server-side validation (No JavaScript)
✅ Session management
✅ Role-based dashboards (Writer, Reviewer, Admin)
✅ MySQL database integration
✅ Secure password handling
✅ Logout functionality

## Prerequisites
1. Java 21 LTS installed
2. MySQL installed and running
3. Maven (already configured)

## Setup Instructions for Mac M1

### Step 1: Install and Start MySQL
```bash
# Install MySQL using Homebrew
brew install mysql

# Start MySQL service
brew services start mysql

# Secure MySQL installation (set root password to 'root')
mysql_secure_installation
```

### Step 2: Create Database
```bash
# Login to MySQL
mysql -u root -p
# Enter password: root

# Run the database setup script
source /Users/charansagala/Desktop/javaproject2.0/database-setup.sql

# Or manually run:
CREATE DATABASE conference_tracker;
USE conference_tracker;
# (rest of SQL from database-setup.sql)
```

### Step 3: Configure Application
The application is already configured in `application.properties`:
- Database URL: `jdbc:mysql://localhost:3306/conference_tracker`
- Username: `root`
- Password: `root`

**If your MySQL has different credentials, update** `src/main/resources/application.properties`

### Step 4: Run the Application
```bash
cd /Users/charansagala/Desktop/javaproject2.0

# Method 1: Using Maven
mvn spring-boot:run

# Method 2: Build and run JAR
mvn clean package
java -jar target/conference-tracker-1.0.0.jar
```

### Step 5: Access the Application
Open your browser and navigate to:
```
http://localhost:8080
```

## Test Credentials
After running `database-setup.sql`, you can login with:

**Writer Account:**
- Email: writer@university.edu
- Password: writer123
- Role: WRITER

**Reviewer Account:**
- Email: reviewer@university.edu
- Password: reviewer123
- Role: REVIEWER

**Admin Account:**
- Email: admin@university.edu
- Password: admin123
- Role: ADMIN

## Project Structure
```
javaproject2.0/
├── src/main/
│   ├── java/com/university/conferencetracker/
│   │   ├── ConferenceTrackerApplication.java  # Main application
│   │   ├── controller/
│   │   │   ├── HomeController.java             # Login/Signup
│   │   │   └── DashboardController.java        # Dashboards
│   │   ├── model/
│   │   │   ├── User.java                       # User entity
│   │   │   └── Paper.java                      # Paper entity
│   │   ├── repository/
│   │   │   └── UserRepository.java             # Data access layer
│   │   └── service/
│   │       └── UserService.java                # Business logic
│   ├── resources/
│   │   └── application.properties              # Configuration
│   └── webapp/WEB-INF/views/
│       ├── login.jsp                            # Login page
│       ├── signup.jsp                           # Signup page
│       ├── writer-dashboard.jsp                 # Writer dashboard
│       ├── reviewer-dashboard.jsp               # Reviewer dashboard
│       └── admin-dashboard.jsp                  # Admin dashboard
├── pom.xml                                      # Maven dependencies
└── database-setup.sql                           # Database schema

```

## How It Works

### 1. Registration Flow (Server-side validation only)
1. User fills signup form
2. Form submits to `/signup` POST endpoint
3. `HomeController` validates:
   - Email format (Java regex)
   - Password length (min 6 characters)
   - Password confirmation match
   - Role selection
   - Duplicate user check
4. User saved to MySQL database
5. Redirects to login page with success message

### 2. Login Flow (Server-side validation only)
1. User fills login form with email, password, and role
2. Form submits to `/login` POST endpoint
3. `HomeController` validates credentials
4. `UserService` authenticates against MySQL database
5. Session created with user information
6. Redirects to role-based dashboard

### 3. Dashboard Access (Session-based)
- Each dashboard checks session validity using JSP scriptlet
- Unauthorized access redirects to login
- Role-based content displayed

## Key Design Decisions

### NO JavaScript Used
- All form validation done server-side in Java
- Pure HTML forms with POST method
- Server returns error messages in model
- JSP displays errors using JSTL tags

### Security Features
- Session-based authentication
- Server-side validation prevents bypass
- Unique constraint on email+role combination
- Direct URL access blocked without session

### Database Schema
```sql
users table:
- id (Primary Key, Auto-increment)
- email (VARCHAR, part of unique key)
- password (VARCHAR)
- role (VARCHAR - WRITER/REVIEWER/ADMIN)
- created_at (TIMESTAMP)
- UNIQUE constraint on (email, role) combination
```

## Future Modules (Placeholders Added)
- Paper Entry Module
- Status Updater
- Deadline Checker
- Submission List Viewer
- File Archive System

## Troubleshooting

### MySQL Connection Error
```
Error: Access denied for user 'root'@'localhost'
```
**Solution**: Update password in `application.properties`

### Port 8080 Already in Use
```bash
# Find and kill process using port 8080
lsof -ti:8080 | xargs kill -9
```

### Database Not Found
```bash
# Recreate database
mysql -u root -p < database-setup.sql
```

## For University Viva

### Technical Highlights
1. **Pure Java Backend** - No JavaScript, all validation in Java
2. **Spring Boot** - Modern Java framework
3. **JPA/Hibernate** - ORM for database operations
4. **MVC Architecture** - Clean separation of concerns
5. **Session Management** - Secure authentication
6. **MySQL Integration** - Relational database
7. **Java 21 LTS** - Latest long-term support version

### Demo Flow for Viva
1. Show signup process with validation
2. Demonstrate login with different roles
3. Show role-based dashboards
4. Explain session management
5. Show database records in MySQL
6. Explain MVC architecture
7. Highlight server-side validation (no JavaScript)

## Author
University Project - Conference Tracker
Java 21 | Spring Boot 3.2.1 | MySQL | JSP
# Conference_paper_submission_tracker
