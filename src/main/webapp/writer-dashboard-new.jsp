<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.university.conferencetracker.model.User" %>
<%
    // Session validation
    User user = (User) session.getAttribute("user");
    if (user == null || !"WRITER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Writer Dashboard - Conference Tracker</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand">
            <h2>📝 Conference Tracker</h2>
        </div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="user-email"><%= user.getEmail() %></div>
                <div class="user-role">Role: <%= user.getRole() %></div>
            </div>
            <a href="logout" class="btn btn-logout">Logout</a>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <div class="dashboard-header">
            <h1>Writer Dashboard</h1>
            <p>Submit and manage your conference papers</p>
        </div>

        <!-- Dashboard Cards -->
        <div class="cards-grid">
            <div class="card">
                <div class="card-icon">📄</div>
                <h3>Paper Entry Module</h3>
                <p>Submit new conference papers</p>
                <button class="btn btn-primary" onclick="alert('Coming Soon: Paper submission feature')">
                    Submit Paper
                </button>
            </div>

            <div class="card">
                <div class="card-icon">📊</div>
                <h3>Submission List Viewer</h3>
                <p>View all your submitted papers</p>
                <button class="btn btn-primary" onclick="alert('Coming Soon: View submissions')">
                    View Submissions
                </button>
            </div>

            <div class="card">
                <div class="card-icon">⏰</div>
                <h3>Deadline Checker</h3>
                <p>Check upcoming submission deadlines</p>
                <button class="btn btn-primary" onclick="alert('Coming Soon: Deadline checker')">
                    Check Deadlines
                </button>
            </div>

            <div class="card">
                <div class="card-icon">🔄</div>
                <h3>Status Updater</h3>
                <p>Track paper review status</p>
                <button class="btn btn-primary" onclick="alert('Coming Soon: Status tracking')">
                    Check Status
                </button>
            </div>

            <div class="card">
                <div class="card-icon">📁</div>
                <h3>File Archive</h3>
                <p>Access archived submissions</p>
                <button class="btn btn-primary" onclick="alert('Coming Soon: File archive')">
                    View Archive
                </button>
            </div>

            <div class="card card-info">
                <div class="card-icon">ℹ️</div>
                <h3>System Information</h3>
                <div class="info-content">
                    <p><strong>Logged in as:</strong> <%= user.getEmail() %></p>
                    <p><strong>Role:</strong> <%= user.getRole() %></p>
                    <p><strong>Session Active:</strong> Yes</p>
                    <p><strong>Java Version:</strong> Java 21 LTS</p>
                </div>
            </div>
        </div>

        <!-- Future Modules Info -->
        <div class="module-info">
            <h2>🚀 Future Modules (Planned)</h2>
            <ul>
                <li><strong>Paper Entry Module:</strong> Java class with form handling for paper submissions</li>
                <li><strong>Status Updater:</strong> Boolean flags to track submission status (Pending/Approved/Rejected)</li>
                <li><strong>Deadline Checker:</strong> Java Date & Time API for deadline management</li>
                <li><strong>Submission List Viewer:</strong> Java List iteration to display all submissions</li>
                <li><strong>Submission File Archive:</strong> Java File Handling for document storage</li>
            </ul>
        </div>
    </div>

    <footer>
        <p>&copy; 2026 Conference Tracker | University Project | Java 21 LTS</p>
    </footer>
</body>
</html>