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
        .container {max-width: 1400px; margin: 30px auto; padding: 0 20px;}
        .user-info {background: white; padding: 25px; border-radius: 10px; margin-bottom: 30px;}
        .info-row {display: flex; margin-bottom: 10px; padding: 10px; background: #f8f9fa; border-radius: 5px;}
        .info-label {font-weight: 600; color: #667eea; min-width: 120px;}
        .badge {padding: 5px 12px; border-radius: 20px; font-size: 12px; background: #28a745; color: white;}
        .dashboard-section {background: white; padding: 25px; border-radius: 10px; margin-bottom: 20px;}
        .alert {padding: 12px; border-radius: 5px; margin-bottom: 20px; font-size: 14px;}
        .alert-success {background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb;}
        .alert-error {background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb;}
        .paper-list {margin-top: 20px;}
        .paper-item {background: #f8f9fa; padding: 20px; margin-bottom: 20px; border-radius: 8px; border-left: 4px solid #667eea;}
        .paper-header {display: flex; justify-content: space-between; align-items: start; margin-bottom: 15px;}
        .paper-title {font-weight: 600; color: #333; font-size: 18px; margin-bottom: 8px;}
        .paper-info {font-size: 14px; color: #666; margin-bottom: 5px;}
        .paper-content {display: grid; grid-template-columns: 2fr 1fr; gap: 20px; margin-top: 15px;}
        .pdf-viewer {background: white; border: 2px solid #ddd; border-radius: 5px; min-height: 500px; display: flex; align-items: center; justify-content: center;}
        .pdf-viewer embed {border-radius: 5px;}
        .review-form {background: white; padding: 20px; border: 2px solid #ddd; border-radius: 5px;}
        .form-group {margin-bottom: 15px;}
        label {display: block; margin-bottom: 8px; color: #333; font-weight: 600;}
        input[type="number"] {width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px;}
        textarea {width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; min-height: 150px; resize: vertical;}
        .btn {padding: 12px 30px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; width: 100%;}
        .btn:hover {opacity: 0.9;}
        .btn-download {display: inline-block; padding: 8px 16px; background: #28a745; color: white; text-decoration: none; border-radius: 5px; font-size: 14px;}
        .btn-download:hover {background: #218838;}
        .status-badge {padding: 4px 12px; border-radius: 15px; font-size: 12px; font-weight: 600;}
        .no-results {padding: 30px; text-align: center; color: #666; background: #f8f9fa; border-radius: 5px;}
        .review-status {background: #e7f3ff; padding: 15px; border-radius: 5px; border-left: 4px solid #2196F3; margin-top: 10px;}
        .review-status strong {color: #1976D2;}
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
        
        <c:if test="${param.reviewSuccess == 'true'}">
            <div class="alert alert-success">✓ Review submitted successfully!</div>
        </c:if>
        <c:if test="${param.error == 'true'}">
            <div class="alert alert-error">✗ Failed to submit review. Please try again.</div>
        </c:if>
        <c:if test="${param.error == 'invalidScore'}">
            <div class="alert alert-error">✗ Invalid score. Please enter a value between 1 and 10.</div>
        </c:if>
        
        <div class="dashboard-section">
            <h3>📄 Papers Assigned to You</h3>
            <c:choose>
                <c:when test="${not empty assignedPapers}">
                    <div class="paper-list">
                        <c:forEach items="${assignedPapers}" var="paper">
                            <div class="paper-item">
                                <div class="paper-header">
                                    <div>
                                        <div class="paper-title">${paper.paperTitle}</div>
                                        <div class="paper-info"><strong>Author:</strong> ${paper.authorEmail}</div>
                                        <div class="paper-info"><strong>College:</strong> ${paper.collegeName}</div>
                                        <div class="paper-info"><strong>Conference:</strong> ${paper.conferenceName}</div>
                                        <div class="paper-info"><strong>Submitted:</strong> ${paper.uploadedDate}</div>
                                        <div class="paper-info">
                                            <strong>Status:</strong> 
                                            <span class="status-badge" style="
                                                background: ${paper.status == 'SUBMITTED' ? '#fff3cd' : paper.status == 'UNDER_REVIEW' ? '#cfe2ff' : paper.status == 'ACCEPTED' ? '#d4edda' : '#f8d7da'};
                                                color: ${paper.status == 'SUBMITTED' ? '#856404' : paper.status == 'UNDER_REVIEW' ? '#084298' : paper.status == 'ACCEPTED' ? '#155724' : '#721c24'};">
                                                ${paper.status}
                                            </span>
                                        </div>
                                    </div>
                                    <a href="/download-paper/${paper.id}" class="btn-download">📥 Download</a>
                                </div>
                                
                                <c:if test="${paper.reviewScore != null}">
                                    <div class="review-status">
                                        <strong>✓ Review Submitted</strong><br>
                                        <span style="font-size: 14px;">Score: ${paper.reviewScore}/10 | Comments: ${paper.reviewComments}</span>
                                    </div>
                                </c:if>
                                
                                <div class="paper-content">
                                    <div class="pdf-viewer">
                                        <c:choose>
                                            <c:when test="${paper.filePath != null && paper.filePath.toLowerCase().endsWith('.pdf')}">
                                                <embed src="/${paper.filePath}" type="application/pdf" width="100%" height="600" />
                                            </c:when>
                                            <c:otherwise>
                                                <div style="padding: 40px; text-align: center; color: #666;">
                                                    <p>📄 PDF preview not available for this file type.</p>
                                                    <p style="margin-top: 10px;">Please download the file to view it.</p>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    
                                    <div class="review-form">
                                        <h4 style="margin-bottom: 15px; color: #667eea;">Submit Review</h4>
                                        <form action="/reviewer/submit-review" method="post">
                                            <input type="hidden" name="paperId" value="${paper.id}">
                                            
                                            <div class="form-group">
                                                <label for="reviewScore_${paper.id}">Rating (1-10)</label>
                                                <input type="number" 
                                                       id="reviewScore_${paper.id}" 
                                                       name="reviewScore" 
                                                       min="1" 
                                                       max="10" 
                                                       value="${paper.reviewScore != null ? paper.reviewScore : ''}"
                                                       required 
                                                       placeholder="Enter score (1-10)">
                                            </div>
                                            
                                            <div class="form-group">
                                                <label for="reviewComments_${paper.id}">Review Comments</label>
                                                <textarea id="reviewComments_${paper.id}" 
                                                          name="reviewComments" 
                                                          required 
                                                          placeholder="Enter your review comments here...">${paper.reviewComments != null ? paper.reviewComments : ''}</textarea>
                                            </div>
                                            
                                            <button type="submit" class="btn">
                                                ${paper.reviewScore != null ? '📝 Update Review' : '✓ Submit Review'}
                                            </button>
                                        </form>
                                    </div>
                                </div>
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
