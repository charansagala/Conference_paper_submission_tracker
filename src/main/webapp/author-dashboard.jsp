<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Session validation - server-side Java code only
    if (session.getAttribute("userName") == null || !"AUTHOR".equalsIgnoreCase((String)session.getAttribute("role"))) {
        response.sendRedirect("/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Author Dashboard</title>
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
        .badge {display: inline-block; padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; background: #28a745; color: white;}
        .dashboard-section {background: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 20px;}
        .dashboard-section h3 {color: #333; margin-bottom: 15px; border-bottom: 2px solid #667eea; padding-bottom: 10px;}
        .placeholder {color: #666; font-style: italic; padding: 20px; text-align: center; background: #f8f9fa; border-radius: 5px;}
        .stats {display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 20px;}
        .stat-card {background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); text-align: center;}
        .stat-number {font-size: 32px; font-weight: bold; color: #667eea; margin-bottom: 5px;}
        .stat-label {color: #666; font-size: 14px;}
        .form-group {margin-bottom: 20px;}
        label {display: block; margin-bottom: 8px; color: #333; font-weight: 500;}
        input[type="text"], input[type="file"] {width: 100%; padding: 12px; border: 2px solid #ddd; border-radius: 8px; font-size: 14px; font-family: inherit; transition: border-color 0.3s;}
        input:focus {outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);}
        input[type="file"] {padding: 10px; background: #f8f9fa; cursor: pointer;}
        input[type="file"]:hover {border-color: #667eea; background: #fff;}
        .btn {padding: 12px 30px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: 500; cursor: pointer;}
        .btn:hover {opacity: 0.9;}
        .alert {padding: 12px; border-radius: 5px; margin-bottom: 20px; font-size: 14px;}
        .alert-success {background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb;}
        .alert-error {background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb;}
        .paper-list {margin-top: 20px;}
        .paper-item {background: #f8f9fa; padding: 15px; margin-bottom: 10px; border-radius: 5px; border-left: 4px solid #667eea;}
        .paper-title {font-weight: 600; color: #333; margin-bottom: 5px;}
        .paper-info {font-size: 14px; color: #666;}
        .paper-status {display: inline-block; padding: 4px 10px; border-radius: 12px; font-size: 12px; font-weight: 600; margin-top: 5px;}
        .status-SUBMITTED {background: #ffc107; color: #000;}
        .status-UNDER_REVIEW {background: #17a2b8; color: white;}
        .status-ACCEPTED {background: #28a745; color: white;}
        .status-REJECTED {background: #dc3545; color: white;}
    </style>
</head>
<body>
    <div class="header">
        <a href="/logout" class="logout">Logout</a>
        <h1>✍️ Author Dashboard</h1>
        <p>Conference Paper Submission System</p>
    </div>
    <div class="container">
        <div class="user-info">
            <h2>Welcome, ${userName}!</h2>
            <div class="info-row"><span class="info-label">Email:</span><span>${email}</span></div>
            <div class="info-row"><span class="info-label">Role:</span><span class="badge">AUTHOR</span></div>
        </div>
        
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        
        <div class="stats">
            <div class="stat-card">
                <div class="stat-number">${totalPapers != null ? totalPapers : 0}</div>
                <div class="stat-label">Total Papers</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${submittedCount != null ? submittedCount : 0}</div>
                <div class="stat-label">Submitted</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${underReviewCount != null ? underReviewCount : 0}</div>
                <div class="stat-label">Under Review</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${acceptedCount != null ? acceptedCount : 0}</div>
                <div class="stat-label">Accepted</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${rejectedCount != null ? rejectedCount : 0}</div>
                <div class="stat-label">Rejected</div>
            </div>
        </div>
        
        <div class="dashboard-section">
            <h3>📝 Submit New Paper</h3>
            <form action="/author/upload-paper" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="paperTitle">Paper Title</label>
                    <input type="text" id="paperTitle" name="paperTitle" required placeholder="Enter paper title">
                </div>
                <div class="form-group">
                    <label for="collegeName">College Name</label>
                    <input type="text" id="collegeName" name="collegeName" required placeholder="Enter college name">
                </div>
                <div class="form-group">
                    <label for="conferenceName">Conference Name</label>
                    <input type="text" id="conferenceName" name="conferenceName" required placeholder="Enter conference name">
                </div>
                <div class="form-group">
                    <label for="paperFile">Upload Paper File (PDF, DOC, DOCX)</label>
                    <input type="file" id="paperFile" name="paperFile" required accept=".pdf,.doc,.docx">
                </div>
                <button type="submit" class="btn">Upload Paper</button>
            </form>
        </div>
        
        <div class="dashboard-section">
            <h3>📄 My Submissions</h3>
            <c:choose>
                <c:when test="${not empty myPapers}">
                    <div class="paper-list">
                        <c:forEach items="${myPapers}" var="paper">
                            <div class="paper-item">
                                <div class="paper-title">${paper.paperTitle}</div>
                                <div class="paper-info">
                                    <strong>College:</strong> ${paper.collegeName} | 
                                    <strong>Conference:</strong> ${paper.conferenceName}
                                </div>
                                <div class="paper-info">
                                    <strong>Submitted:</strong> ${paper.uploadedDate}
                                </div>
                                <span class="paper-status status-${paper.status}">${paper.status}</span>
                                
                                <c:if test="${paper.reviewScore != null}">
                                    <div style="margin-top: 15px; padding: 15px; background: #e8f5e9; border-left: 4px solid #4caf50; border-radius: 5px;">
                                        <div style="font-weight: 600; color: #2e7d32; margin-bottom: 8px;">📊 Review Received</div>
                                        <div style="margin-bottom: 5px;"><strong>Score:</strong> <span style="font-size: 18px; color: #4caf50; font-weight: bold;">${paper.reviewScore}/10</span></div>
                                        <div><strong>Reviewer Comments:</strong></div>
                                        <div style="margin-top: 5px; padding: 10px; background: white; border-radius: 4px; font-style: italic; color: #555;">${paper.reviewComments}</div>
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="placeholder">No papers submitted yet. Upload your first paper above!</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
