<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Session validation - check for userName instead of user object
    if (session.getAttribute("userName") == null || !"REVIEWER".equalsIgnoreCase((String)session.getAttribute("role"))) {
        response.sendRedirect("/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reviewer Dashboard</title>
    <style>
        * {margin: 0; padding: 0; box-sizing: border-box;}
        body {font-family: 'Segoe UI', sans-serif; background: #f4f6f9;}
        .header {background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px;}
        .header h1 {font-size: 24px;}
        .logout {float: right; background: rgba(255,255,255,0.2); padding: 8px 20px; border-radius: 5px; text-decoration: none; color: white;}
        .container {max-width: 1200px; margin: 30px auto; padding: 0 20px;}
        .user-info {background: white; padding: 25px; border-radius: 10px; margin-bottom: 30px;}
        .info-row {display: flex; margin-bottom: 10px; padding: 10px; background: #f8f9fa; border-radius: 5px;}
        .info-label {font-weight: 600; color: #667eea; min-width: 120px;}
        .badge {padding: 5px 12px; border-radius: 20px; font-size: 12px; background: #28a745; color: white;}
        .dashboard-section {background: white; padding: 25px; border-radius: 10px; margin-bottom: 20px;}
        .placeholder {color: #666; padding: 20px; text-align: center; background: #f8f9fa; border-radius: 5px;}
        .form-group {margin-bottom: 15px;}
        label {display: block; margin-bottom: 8px; color: #333; font-weight: 500;}
        input[type="text"], select {width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; background: white;}
        input:focus, select:focus {outline: none; border-color: #667eea;}
        select {cursor: pointer;}
        .btn {padding: 12px 30px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer;}
        .btn:hover {opacity: 0.9;}
        .filter-form {display: grid; grid-template-columns: 1fr 1fr auto; gap: 15px; align-items: end;}
        .paper-list {margin-top: 20px;}
        .paper-item {background: #f8f9fa; padding: 15px; margin-bottom: 15px; border-radius: 5px; border-left: 4px solid #667eea;}
        .paper-title {font-weight: 600; color: #333; font-size: 16px; margin-bottom: 8px;}
        .paper-info {font-size: 14px; color: #666; margin-bottom: 5px;}
        .download-btn {display: inline-block; padding: 8px 16px; background: #28a745; color: white; text-decoration: none; border-radius: 5px; font-size: 14px; margin-top: 10px;}
        .download-btn:hover {background: #218838;}
        .no-results {padding: 30px; text-align: center; color: #666; background: #f8f9fa; border-radius: 5px;}
    </style>
</head>
<body>
    <div class="header">
        <a href="/logout" class="logout">Logout</a>
        <h1>🔍 Reviewer Dashboard</h1>
    </div>
    <div class="container">
        <div class="user-info">
            <h2>Welcome, ${userName}!</h2>
            <div class="info-row"><span class="info-label">Email:</span><span>${email}</span></div>
            <div class="info-row"><span class="info-label">Role:</span><span class="badge">${role}</span></div>
        </div>
        
        <div class="dashboard-section">
            <h3>� Papers Assigned to You</h3>
            <c:choose>
                <c:when test="${not empty assignedPapers}">
                    <div class="paper-list">
                        <c:forEach items="${assignedPapers}" var="paper">
                            <div class="paper-item">
                                <div class="paper-title">${paper.paperTitle}</div>
                                <div class="paper-info">
                                    <strong>Author:</strong> ${paper.authorEmail}
                                </div>
                                <div class="paper-info">
                                    <strong>College:</strong> ${paper.collegeName}
                                </div>
                                <div class="paper-info">
                                    <strong>Conference:</strong> ${paper.conferenceName}
                                </div>
                                <div class="paper-info">
                                    <strong>Status:</strong> 
                                    <span class="status-badge" style="
                                        background: ${paper.status == 'SUBMITTED' ? '#fff3cd' : paper.status == 'UNDER_REVIEW' ? '#cfe2ff' : paper.status == 'ACCEPTED' ? '#d4edda' : '#f8d7da'};
                                        color: ${paper.status == 'SUBMITTED' ? '#856404' : paper.status == 'UNDER_REVIEW' ? '#084298' : paper.status == 'ACCEPTED' ? '#155724' : '#721c24'};
                                        padding: 4px 12px;
                                        border-radius: 15px;
                                        font-size: 12px;">
                                        ${paper.status}
                                    </span>
                                </div>
                                <div class="paper-info">
                                    <strong>Submitted:</strong> ${paper.uploadedDate}
                                </div>
                                <a href="/download-paper/${paper.id}" class="download-btn">📥 Download Paper</a>
                            </div>
                        </c:forEach>
                    </div>
                    <p style="margin-top: 20px; color: #666; font-size: 14px;">
                        📊 Total Papers Assigned: <strong>${assignedPapers.size()}</strong>
                    </p>
                </c:when>
                <c:otherwise>
                    <div class="no-results">
                        <p>No papers have been assigned to you yet.</p>
                        <p style="margin-top: 10px;">Papers will appear here once the admin assigns them to you for review.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
