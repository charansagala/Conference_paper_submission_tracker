<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Session validation - check for userName instead of user object
    if (session.getAttribute("userName") == null || !"WRITER".equalsIgnoreCase((String)session.getAttribute("role"))) {
        response.sendRedirect("/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Writer Dashboard</title>
    <style>
        * {margin: 0; padding: 0; box-sizing: border-box;}
        body {font-family: 'Segoe UI', sans-serif; background: #f4f6f9;}
        .header {background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);}
        .header h1 {font-size: 24px; margin-bottom: 5px;}
        .logout {float: right; background: rgba(255,255,255,0.2); padding: 8px 20px; border-radius: 5px; text-decoration: none; color: white; font-weight: 500;}
        .logout:hover {background: rgba(255,255,255,0.3);}
        .container {max-width: 1200px; margin: 30px auto; padding: 0 20px;}
        .user-info {background: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 30px;}
        .info-row {display: flex; margin-bottom: 10px; padding: 10px; background: #f8f9fa; border-radius: 5px;}
        .info-label {font-weight: 600; color: #667eea; min-width: 120px;}
        .badge {display: inline-block; padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; background: #007bff; color: white;}
        .dashboard-section {background: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 20px;}
        .dashboard-section h3 {color: #333; margin-bottom: 15px; border-bottom: 2px solid #667eea; padding-bottom: 10px;}
        .placeholder {color: #666; font-style: italic; padding: 20px; text-align: center; background: #f8f9fa; border-radius: 5px;}
    </style>
</head>
<body>
    <div class="header">
        <a href="/logout" class="logout">Logout</a>
        <h1>✍️ Writer Dashboard</h1>
        <p>Conference Paper Submission System</p>
    </div>
    <div class="container">
        <div class="user-info">
            <h2>Welcome, ${userName}!</h2>
            <div class="info-row"><span class="info-label">Email:</span><span>${email}</span></div>
            <div class="info-row"><span class="info-label">Role:</span><span class="badge">${role}</span></div>
        </div>
        <div class="dashboard-section">
            <h3>📝 Submit New Paper</h3>
            <div class="placeholder">Paper submission form will be implemented in Phase 2.</div>
        </div>
        <div class="dashboard-section">
            <h3>📄 My Submissions</h3>
            <div class="placeholder">Your submitted papers will appear here.</div>
        </div>
    </div>
</body>
</html>
