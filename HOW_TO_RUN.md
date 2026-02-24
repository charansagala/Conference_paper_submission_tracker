# 🚀 HOW TO RUN - Conference Tracker Application

## ⚡ FASTEST WAY TO RUN (Recommended)

### Using Maven Wrapper (No Maven installation needed):

```bash
cd /Users/charansagala/Desktop/javaproject2.0
./mvnw spring-boot:run
```

**That's it!** The application will start with H2 in-memory database.

---

## 🌐 ACCESS THE APPLICATION

Once started, open your browser:

```
http://localhost:8080
```

You'll be automatically redirected to the login page.

---

## 📋 PREREQUISITES

### ✅ Required:
- **Java 17 or 21** (LTS versions)
  - Check: `java -version`
  - Should show: "version 17" or "version 21"

### ⚠️ Optional (for production):
- **MySQL Server** (only if switching from H2)
- **Maven** (only if mvnw doesn't work)

---

## 🎯 STEP-BY-STEP GUIDE

### Step 1: Verify Java Installation

```bash
java -version
```

**Expected output:**
```
java version "17.0.x" or "21.0.x"
```

**If Java is not installed:**
- macOS: `brew install openjdk@17`
- Or download from: https://adoptium.net/

---

### Step 2: Navigate to Project

```bash
cd /Users/charansagala/Desktop/javaproject2.0
```

---

### Step 3: Build and Run

**Option A: Using Maven Wrapper (Recommended)**
```bash
./mvnw clean spring-boot:run
```

**Option B: Using Installed Maven**
```bash
mvn clean spring-boot:run
```

**Option C: Build JAR and Run**
```bash
./mvnw clean package
java -jar target/conference-tracker-1.0.0.jar
```

---

### Step 4: Wait for Startup

You'll see output like:
```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.x.x)

...
Started ConferenceTrackerApplication in 3.456 seconds
```

**Ready when you see:** `Started ConferenceTrackerApplication`

---

### Step 5: Open Browser

Navigate to:
```
http://localhost:8080
```

---

## 🧪 TEST THE SIGN UP FEATURE

### Create Your First Account:

1. **On login page, click:** "Sign Up Here"
2. **Fill the form:**
   - Full Name: `Your Name`
   - Email: `you@university.edu`
   - Password: `password123`
   - Confirm Password: `password123`
   - Role: `Author`
3. **Click:** "Create Account"
4. **You'll be redirected to login** with success message
5. **Login** with your new credentials

---

## 🔄 DIFFERENT RUN METHODS EXPLAINED

### Method 1: Spring Boot Maven Plugin (Development)
```bash
./mvnw spring-boot:run
```
✅ Best for development  
✅ Hot reload enabled  
✅ Shows detailed logs  

---

### Method 2: JAR File (Production-like)
```bash
./mvnw clean package
java -jar target/conference-tracker-1.0.0.jar
```
✅ Closer to production  
✅ Faster startup  
✅ Standalone executable  

---

### Method 3: IDE (IntelliJ/Eclipse)

**IntelliJ IDEA:**
1. Open project folder
2. Wait for Maven sync
3. Find `ConferenceTrackerApplication.java`
4. Click green ▶️ button

**Eclipse:**
1. Import as "Existing Maven Project"
2. Right-click `ConferenceTrackerApplication.java`
3. Run As → Java Application

---

## 🛑 STOP THE APPLICATION

### If running in terminal:
Press `Ctrl + C`

### If running as JAR:
```bash
# Find process
lsof -i :8080

# Kill process
kill -9 <PID>
```

---

## 🔧 TROUBLESHOOTING

### Problem 1: "mvnw: Permission denied"

**Solution:**
```bash
chmod +x mvnw
./mvnw spring-boot:run
```

---

### Problem 2: "Port 8080 already in use"

**Solution A: Use different port**

Edit `src/main/resources/application.properties`:
```properties
server.port=8081
```

**Solution B: Kill process on port 8080**
```bash
# macOS/Linux
lsof -ti:8080 | xargs kill -9

# Or manually find and kill
lsof -i :8080
kill -9 <PID>
```

---

### Problem 3: "Java version not compatible"

**Current Java:**
```bash
java -version
```

**Set Java 17/21:**
```bash
# macOS with jenv
jenv global 17

# Or set JAVA_HOME
export JAVA_HOME=/path/to/java17
```

---

### Problem 4: "Maven dependencies failing"

**Solution:**
```bash
./mvnw clean install -U
```

The `-U` flag forces update of dependencies.

---

### Problem 5: "Cannot find main class"

**Solution:**
```bash
./mvnw clean compile
./mvnw spring-boot:run
```

---

### Problem 6: "Whitelabel Error Page"

**Possible causes:**
1. JSP files not found
2. View resolver misconfigured
3. Controller mapping wrong

**Solution:**
1. Verify JSP files in: `src/main/webapp/WEB-INF/views/`
2. Check `application.properties`:
   ```properties
   spring.mvc.view.prefix=/WEB-INF/views/
   spring.mvc.view.suffix=.jsp
   ```
3. Clear browser cache
4. Restart application

---

## 🗂️ DATABASE OPTIONS

### Option 1: H2 In-Memory (CURRENT - DEFAULT)

✅ **Already configured**  
✅ **No setup needed**  
✅ **Works immediately**  

**application.properties (current):**
```properties
spring.datasource.url=jdbc:h2:mem:conference_tracker
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=
spring.h2.console.enabled=true
```

**H2 Console:** http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:conference_tracker`
- Username: `sa`
- Password: (empty)

---

### Option 2: MySQL (Production)

**Step 1: Install MySQL**
```bash
# macOS
brew install mysql
brew services start mysql
```

**Step 2: Create Database**
```bash
mysql -u root -p
```

```sql
source /Users/charansagala/Desktop/javaproject2.0/database-setup.sql
```

**Step 3: Update application.properties**

Comment out H2, uncomment MySQL:
```properties
# H2 (COMMENT OUT)
# spring.datasource.url=jdbc:h2:mem:conference_tracker
# spring.datasource.driverClassName=org.h2.Driver
# spring.datasource.username=sa
# spring.datasource.password=
# spring.h2.console.enabled=true

# MySQL (UNCOMMENT)
spring.datasource.url=jdbc:mysql://localhost:3306/conference_tracker
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
```

**Step 4: Restart Application**
```bash
./mvnw spring-boot:run
```

---

## 📊 VERIFY APPLICATION IS RUNNING

### Method 1: Check logs
Look for:
```
Started ConferenceTrackerApplication in X.XXX seconds
```

### Method 2: Check port
```bash
lsof -i :8080
```

Should show Java process.

### Method 3: Access health endpoint
```bash
curl http://localhost:8080/login
```

Should return HTML.

---

## 🔍 USEFUL COMMANDS

### Check Java version:
```bash
java -version
```

### Check Maven version:
```bash
./mvnw -version
```

### Clean build:
```bash
./mvnw clean install
```

### Skip tests:
```bash
./mvnw spring-boot:run -DskipTests
```

### Run in debug mode:
```bash
./mvnw spring-boot:run -Dspring-boot.run.jvmArguments="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"
```

### View logs in real-time:
```bash
tail -f target/spring.log
```

---

## 📱 ACCESS POINTS

| URL | Purpose |
|-----|---------|
| http://localhost:8080 | Home (redirects to login) |
| http://localhost:8080/login | Login page |
| http://localhost:8080/signup | Sign up page |
| http://localhost:8080/h2-console | H2 Database Console |

---

## 🎮 PRE-LOADED TEST ACCOUNTS (MySQL only)

If you ran `database-setup.sql`:

| Email | Password | Role |
|-------|----------|------|
| writer@university.edu | writer123 | Author |
| reviewer@university.edu | reviewer123 | Reviewer |
| admin@university.edu | admin123 | Admin |

**Note:** H2 in-memory database starts empty - sign up new users!

---

## 🔄 RESTART APPLICATION

### Quick restart:
1. Press `Ctrl + C` in terminal
2. Run `./mvnw spring-boot:run` again

### Full rebuild:
```bash
./mvnw clean install
./mvnw spring-boot:run
```

---

## 📝 DEVELOPMENT MODE

For auto-restart on code changes:

**application.properties already has:**
```properties
spring.devtools.restart.enabled=true
```

Just modify code and save - app will auto-restart!

---

## 🎯 PRODUCTION DEPLOYMENT

### Build JAR:
```bash
./mvnw clean package -DskipTests
```

### Run JAR:
```bash
java -jar target/conference-tracker-1.0.0.jar
```

### Run in background:
```bash
nohup java -jar target/conference-tracker-1.0.0.jar > app.log 2>&1 &
```

### Stop background process:
```bash
ps aux | grep conference-tracker
kill -9 <PID>
```

---

## 🎬 DEMO PREPARATION

Before viva/demo:

### 1. Test run (5 minutes before)
```bash
./mvnw spring-boot:run
```

### 2. Verify in browser
- Login page loads: ✓
- Signup link works: ✓
- Can create account: ✓
- Can login: ✓

### 3. Prepare explanation
- Know the MVC flow
- Understand validation process
- Explain security measures

---

## 💡 TIPS

**Tip 1:** Keep terminal window visible during demo to show logs  
**Tip 2:** Use H2 for demo (no MySQL setup on presentation machine)  
**Tip 3:** Test all features before viva  
**Tip 4:** Have backup JAR file ready  
**Tip 5:** Clear browser cache before demo  

---

## 📞 QUICK HELP

**Application won't start?**
→ Check Java version: `java -version`

**Port conflict?**
→ Change port in application.properties

**Dependencies failing?**
→ Run: `./mvnw clean install -U`

**Can't access /signup?**
→ Clear browser cache, restart app

**Database errors?**
→ Using H2? Check h2-console  
→ Using MySQL? Verify database exists

---

## ✅ SUCCESS CHECKLIST

Application is running correctly if:

- [ ] Terminal shows "Started ConferenceTrackerApplication"
- [ ] No error messages in logs
- [ ] http://localhost:8080 redirects to login
- [ ] Login page has "Sign Up Here" link
- [ ] Signup page loads with 5 fields
- [ ] Can create new account
- [ ] Redirects to login after signup
- [ ] Can login with new account

---

## 🎉 READY TO GO!

**Quick Start Command:**
```bash
cd /Users/charansagala/Desktop/javaproject2.0 && ./mvnw spring-boot:run
```

Then visit: **http://localhost:8080**

**Good luck! 🎓✨**
