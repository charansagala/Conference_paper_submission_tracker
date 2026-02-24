# Database Configuration Guide

## Two Options Available

Your application supports **two database configurations**:

1. **H2 In-Memory Database** (Quick Demo - No MySQL required)
2. **MySQL Database** (Production-Ready)

---

## Option 1: H2 In-Memory Database (EASIEST - Currently Active)

### ✅ Advantages:
- No MySQL installation needed
- No database setup required
- Automatic table creation
- Perfect for quick testing/demo

### ⚠️ Disadvantages:
- Data is lost when application stops
- Not suitable for production

### How to Use:

**application.properties is already configured!** Just run the application:

```bash
cd /Users/charansagala/Desktop/javaproject2.0
mvn spring-boot:run
```

Access H2 Console at: `http://localhost:8080/h2-console`

**H2 Console Login:**
- **JDBC URL:** `jdbc:h2:mem:conference_tracker`
- **Username:** `sa`
- **Password:** (leave empty)

### Current Configuration (ACTIVE):
```properties
# H2 In-Memory Database
spring.datasource.url=jdbc:h2:mem:conference_tracker
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=

spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
spring.jpa.hibernate.ddl-auto=update
```

---

## Option 2: MySQL Database (PRODUCTION)

### Prerequisites:
- MySQL Server installed and running
- MySQL credentials (username/password)

### Step 1: Create Database

Open MySQL Command Line:
```bash
mysql -u root -p
```

Run the setup script:
```sql
source /Users/charansagala/Desktop/javaproject2.0/database-setup.sql
```

OR manually:
```sql
CREATE DATABASE IF NOT EXISTS conference_tracker;
USE conference_tracker;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_email_role (email, role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert test data
INSERT INTO users (name, email, password, role) VALUES
('John Writer', 'writer@university.edu', 'writer123', 'WRITER'),
('Sarah Reviewer', 'reviewer@university.edu', 'reviewer123', 'REVIEWER'),
('Admin User', 'admin@university.edu', 'admin123', 'ADMIN');
```

### Step 2: Update application.properties

**Comment out H2 section, uncomment MySQL section:**

```properties
# Server Configuration
server.port=8080

# JSP Configuration
spring.mvc.view.prefix=/WEB-INF/views/
spring.mvc.view.suffix=.jsp

# Session timeout (30 minutes)
server.servlet.session.timeout=30m

# Application Name
spring.application.name=Conference Paper Submission Tracker

# DevTools Configuration
spring.devtools.restart.enabled=true

# H2 In-Memory Database (COMMENT OUT FOR MYSQL)
# spring.datasource.url=jdbc:h2:mem:conference_tracker
# spring.datasource.driverClassName=org.h2.Driver
# spring.datasource.username=sa
# spring.datasource.password=
# spring.h2.console.enabled=true
# spring.h2.console.path=/h2-console

# MySQL Database Configuration (UNCOMMENT FOR PRODUCTION)
spring.datasource.url=jdbc:mysql://localhost:3306/conference_tracker?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate Configuration
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect
spring.jpa.properties.hibernate.format_sql=true
```

**IMPORTANT:** Replace `YOUR_MYSQL_PASSWORD` with your actual MySQL password!

### Step 3: Add MySQL Dependency (if not present)

Check `pom.xml` has:
```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <scope>runtime</scope>
</dependency>
```

### Step 4: Restart Application
```bash
mvn clean spring-boot:run
```

---

## Quick Comparison

| Feature | H2 In-Memory | MySQL |
|---------|--------------|-------|
| Setup Time | Instant | 5-10 minutes |
| Installation | None | MySQL Server |
| Data Persistence | ❌ Lost on restart | ✅ Permanent |
| Web Console | ✅ Built-in | ❌ Use CLI/Workbench |
| Production Ready | ❌ No | ✅ Yes |
| Good for Demo | ✅ Perfect | ✅ Yes |
| Good for Viva | ✅ Yes | ✅ Yes |

---

## Recommendation

### For Quick Testing/Demo:
👉 **Use H2** (already configured)
- No setup needed
- Works immediately
- Perfect for viva demonstration

### For Production/Real Use:
👉 **Switch to MySQL**
- Data persists
- Industry standard
- More realistic

---

## Switching Between Databases

### H2 → MySQL:
1. Create MySQL database (see Option 2, Step 1)
2. Edit `application.properties` (see Option 2, Step 2)
3. Restart application

### MySQL → H2:
1. Edit `application.properties` (comment MySQL, uncomment H2)
2. Restart application

---

## Test Accounts (Both Databases)

When using MySQL (with database-setup.sql), you get these test accounts:

| Name | Email | Password | Role |
|------|-------|----------|------|
| John Writer | writer@university.edu | writer123 | WRITER |
| Sarah Reviewer | reviewer@university.edu | reviewer123 | REVIEWER |
| Admin User | admin@university.edu | admin123 | ADMIN |

When using H2, tables are created automatically but empty - you need to sign up users!

---

## Troubleshooting

### H2 Database:
**Problem:** Can't access H2 console
**Solution:** Ensure these are in application.properties:
```properties
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
```
Access at: http://localhost:8080/h2-console

---

### MySQL Database:
**Problem:** "Access denied for user"
**Solution:** 
- Check MySQL password in application.properties
- Verify MySQL server is running: `mysql -u root -p`

**Problem:** "Unknown database 'conference_tracker'"
**Solution:**
```sql
mysql -u root -p
CREATE DATABASE conference_tracker;
source database-setup.sql
```

---

## For University Viva

**Recommended Approach:**

1. **Demo with H2** (easiest, no MySQL setup on presentation machine)
2. **Show MySQL readiness** (explain switching mechanism)
3. **Explain both options** (shows understanding of databases)

**What to Say:**
> "The application supports both H2 in-memory database for quick demos and MySQL for production use. Currently, we're using H2 for this demonstration, but switching to MySQL only requires updating the application.properties file. This design shows production-readiness while maintaining ease of deployment."

---

## Current Status

✅ **H2 Database is ACTIVE**
- Application will run immediately
- No database setup required
- Perfect for your viva demonstration

To switch to MySQL later, follow "Option 2" above.

---

**Ready to run! Just execute:**
```bash
mvn spring-boot:run
```

Then visit: `http://localhost:8080`
