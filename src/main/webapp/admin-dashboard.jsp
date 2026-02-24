<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    // Session validation - check for userName instead of user object
    if (session.getAttribute("userName") == null || !"ADMIN".equalsIgnoreCase((String)session.getAttribute("role"))) {
        response.sendRedirect("/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Conference Tracker</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- External CSS -->
    <link rel="stylesheet" href="/css/admin.css">
</head>
<body>
    <div class="header">
        <a href="/logout" class="logout">Logout</a>
        <h1>⚙️ Admin Dashboard</h1>
    </div>
    <div class="container">
        <div class="user-info">
            <h2>Welcome, ${userName}!</h2>
            <div class="info-row"><span class="info-label">Email:</span><span>${email}</span></div>
            <div class="info-row"><span class="info-label">Role:</span><span class="badge">${role}</span></div>
        </div>
        
        <c:if test="${param.approveSuccess == 'true'}">
            <div class="alert alert-success">✅ User approved successfully!</div>
        </c:if>
        <c:if test="${param.rejectSuccess == 'true'}">
            <div class="alert alert-success">✅ User rejected successfully!</div>
        </c:if>
        <c:if test="${param.assignSuccess == 'true'}">
            <div class="alert alert-success">✅ Paper assigned to reviewer successfully!</div>
        </c:if>
        <c:if test="${param.acceptSuccess == 'true'}">
            <div class="alert alert-success">✅ Paper accepted successfully! Other papers from same conference auto-rejected.</div>
        </c:if>
        <c:if test="${param.rejectSuccess == 'true'}">
            <div class="alert alert-success">✅ Paper rejected successfully!</div>
        </c:if>
        <c:if test="${param.error == 'true'}">
            <div class="alert alert-error">❌ Operation failed. Please try again.</div>
        </c:if>
        <c:if test="${param.assignError == 'true'}">
            <div class="alert alert-error">❌ Failed to assign paper. Please try again.</div>
        </c:if>
        <c:if test="${param.acceptError == 'true'}">
            <div class="alert alert-error">❌ Failed to accept paper. Please try again.</div>
        </c:if>
        <c:if test="${param.rejectError == 'true'}">
            <div class="alert alert-error">❌ Failed to reject paper. Please try again.</div>
        </c:if>
        
        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">${pendingCount}</div>
                <div class="stat-label">Pending Approvals</div>
            </div>
            <div class="stat-card" style="background: linear-gradient(135deg, #28a745 0%, #20c997 100%);">
                <div class="stat-number">
                    <c:set var="approvedCount" value="0"/>
                    <c:forEach items="${allUsers}" var="user">
                        <c:if test="${user[4] == 'APPROVED'}">
                            <c:set var="approvedCount" value="${approvedCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${approvedCount}
                </div>
                <div class="stat-label">Approved Users</div>
            </div>
            <div class="stat-card" style="background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);">
                <div class="stat-number">
                    <c:set var="rejectedCount" value="0"/>
                    <c:forEach items="${allUsers}" var="user">
                        <c:if test="${user[4] == 'REJECTED'}">
                            <c:set var="rejectedCount" value="${rejectedCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${rejectedCount}
                </div>
                <div class="stat-label">Rejected Users</div>
            </div>
        </div>
        
        <!-- User Summary Panel -->
        <div class="dashboard-section">
            <h3>👥 User Summary</h3>
            <div class="user-summary-grid">
                <!-- Authors Section -->
                <div class="summary-card">
                    <div class="summary-header">
                        <h4>📝 Authors</h4>
                        <span class="summary-count">${authorsCount}</span>
                    </div>
                    <div class="summary-content">
                        <c:choose>
                            <c:when test="${empty approvedAuthors}">
                                <div class="empty-message">No approved authors yet</div>
                            </c:when>
                            <c:otherwise>
                                <ul class="user-list">
                                    <c:forEach items="${approvedAuthors}" var="author">
                                        <li class="user-item">
                                            <div class="user-details">
                                                <span class="user-name">${author.name}</span>
                                                <span class="user-email">${author.email}</span>
                                            </div>
                                            <div class="user-stats">
                                                <span class="stat-badge stat-papers">
                                                    📄 ${authorPaperCounts[author.email]} papers
                                                </span>
                                            </div>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <!-- Reviewers Section -->
                <div class="summary-card">
                    <div class="summary-header">
                        <h4>🔍 Reviewers</h4>
                        <span class="summary-count">${reviewersCount}</span>
                    </div>
                    <div class="summary-content">
                        <c:choose>
                            <c:when test="${empty approvedReviewersList}">
                                <div class="empty-message">No approved reviewers yet</div>
                            </c:when>
                            <c:otherwise>
                                <ul class="user-list">
                                    <c:forEach items="${approvedReviewersList}" var="reviewer">
                                        <li class="user-item">
                                            <div class="user-details">
                                                <span class="user-name">${reviewer.name}</span>
                                                <span class="user-email">${reviewer.email}</span>
                                            </div>
                                            <div class="user-stats">
                                                <span class="stat-badge stat-review">
                                                    🔍 ${reviewerUnderReviewCounts[reviewer.id]} reviewing
                                                </span>
                                                <span class="stat-badge stat-completed">
                                                    ✓ ${reviewerCompletedCounts[reviewer.id]} reviewed
                                                </span>
                                            </div>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Reviewed Papers Section (Admin Final Decision) -->
        <div class="dashboard-section">
            <h3>⚖️ Reviewed Papers - Final Decision</h3>
            <c:choose>
                <c:when test="${empty reviewedPapers}">
                    <div class="empty-state">
                        <div class="empty-state-icon">📋</div>
                        <h3>No Reviewed Papers</h3>
                        <p>Papers will appear here after reviewers complete their reviews.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="info-box">
                        <strong>ℹ️ Important:</strong> When you accept a paper, all other reviewed papers from the same conference will be automatically rejected.
                    </div>
                    <table class="users-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Paper Title</th>
                                <th>Author</th>
                                <th>Conference</th>
                                <th>College</th>
                                <th>Review Score</th>
                                <th>Review Comments</th>
                                <th>Reviewer</th>
                                <th>Admin Decision</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${reviewedPapers}" var="paper">
                                <tr>
                                    <td>${paper.id}</td>
                                    <td><strong>${paper.paperTitle}</strong></td>
                                    <td>${paper.authorEmail}</td>
                                    <td><span class="conference-badge">${paper.conferenceName}</span></td>
                                    <td>${paper.collegeName}</td>
                                    <td>
                                        <span class="score-badge score-${paper.reviewScore >= 7 ? 'high' : (paper.reviewScore >= 4 ? 'medium' : 'low')}">
                                            ${paper.reviewScore}/10
                                        </span>
                                    </td>
                                    <td>
                                        <div class="review-comments">${paper.reviewComments}</div>
                                    </td>
                                    <td>
                                        <c:forEach items="${approvedReviewers}" var="reviewer">
                                            <c:if test="${reviewer[0] == paper.reviewerId}">
                                                <span style="color: #6f42c1; font-weight: 500;">${reviewer[1]}</span>
                                            </c:if>
                                        </c:forEach>
                                    </td>
                                    <td>
                                        <form action="/admin/accept-paper" method="post" style="display: inline;" onsubmit="return confirm('Accept this paper? All other reviewed papers from ${paper.conferenceName} will be rejected.');">
                                            <input type="hidden" name="paperId" value="${paper.id}"/>
                                            <button type="submit" class="action-btn btn-approve">✓ Accept</button>
                                        </form>
                                        <form action="/admin/reject-paper" method="post" style="display: inline;" onsubmit="return confirm('Are you sure you want to reject this paper?');">
                                            <input type="hidden" name="paperId" value="${paper.id}"/>
                                            <button type="submit" class="action-btn btn-reject">✗ Reject</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- Paper Assignment Section -->
        <div class="dashboard-section">
            <h3>📄 Paper Assignment</h3>
            <c:choose>
                <c:when test="${empty allPapers}">
                    <div class="empty-state">
                        <div class="empty-state-icon">📭</div>
                        <h3>No Papers Submitted Yet</h3>
                        <p>Authors haven't submitted any papers yet.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="users-table">
                        <thead>
                            <tr>
                                <th>Paper ID</th>
                                <th>Paper Title</th>
                                <th>Author</th>
                                <th>College</th>
                                <th>Conference</th>
                                <th>Status</th>
                                <th>Assigned Reviewer</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${allPapers}" var="paper">
                                <tr>
                                    <td>${paper.id}</td>
                                    <td>${paper.paperTitle}</td>
                                    <td>${paper.authorEmail}</td>
                                    <td>${paper.collegeName}</td>
                                    <td>${paper.conferenceName}</td>
                                    <td>
                                        <span class="status-badge ${paper.status == 'SUBMITTED' ? 'status-pending' : 'status-approved'}">
                                            ${paper.status}
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${paper.reviewerId != null}">
                                                <c:forEach items="${approvedReviewers}" var="reviewer">
                                                    <c:if test="${reviewer[0] == paper.reviewerId}">
                                                        ${reviewer[1]}
                                                    </c:if>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #6c757d;">Not assigned</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <form action="/admin/assign-paper" method="post" style="display: inline;">
                                            <input type="hidden" name="paperId" value="${paper.id}"/>
                                            <select name="reviewerId" required style="padding: 5px; margin-right: 5px; border-radius: 5px; border: 1px solid #dee2e6;">
                                                <option value="">Select Reviewer</option>
                                                <c:forEach items="${approvedReviewers}" var="reviewer">
                                                    <option value="${reviewer[0]}" ${paper.reviewerId == reviewer[0] ? 'selected' : ''}>
                                                        ${reviewer[1]}
                                                    </option>
                                                </c:forEach>
                                            </select>
                                            <button type="submit" class="action-btn btn-approve">
                                                ${paper.reviewerId != null ? 'Reassign' : 'Assign'}
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- User Management Section -->
        <div class="dashboard-section">
            <h3>👥 User Management</h3>
            
            <!-- Tabs -->
            <div class="tab-container">
                <button class="tab-btn active" onclick="showTab('pending')">⏳ Pending (${pendingCount})</button>
                <button class="tab-btn" onclick="showTab('all')">📋 All Users</button>
            </div>
            
            <!-- Pending Users Tab -->
            <div id="pending-tab" class="tab-content active">
                <c:choose>
                    <c:when test="${empty pendingUsers}">
                        <div class="empty-state">
                            <div class="empty-state-icon">✅</div>
                            <h3>No Pending Approvals</h3>
                            <p>All users have been reviewed. Great job!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="users-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Status</th>
                                    <th>Created At</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${pendingUsers}" var="user">
                                    <tr>
                                        <td>${user[0]}</td>
                                        <td>${user[1]}</td>
                                        <td>${user[2]}</td>
                                        <td>
                                            <span class="role-badge ${user[3] == 'AUTHOR' ? 'role-author' : 'role-reviewer'}">
                                                ${user[3]}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="status-badge status-pending">${user[4]}</span>
                                        </td>
                                        <td>
                                            ${user[5]}
                                        </td>
                                        <td>
                                            <form action="/admin/approve-user" method="post" style="display: inline;">
                                                <input type="hidden" name="userId" value="${user[0]}"/>
                                                <input type="hidden" name="userRole" value="${user[3]}"/>
                                                <button type="submit" class="action-btn btn-approve">✓ Approve</button>
                                            </form>
                                            <form action="/admin/reject-user" method="post" style="display: inline;">
                                                <input type="hidden" name="userId" value="${user[0]}"/>
                                                <input type="hidden" name="userRole" value="${user[3]}"/>
                                                <button type="submit" class="action-btn btn-reject">✗ Reject</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <!-- All Users Tab -->
            <div id="all-tab" class="tab-content">
                <c:choose>
                    <c:when test="${empty allUsers}">
                        <div class="empty-state">
                            <div class="empty-state-icon">📭</div>
                            <h3>No Users Yet</h3>
                            <p>No authors or reviewers have signed up yet.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="users-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Status</th>
                                    <th>Created At</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${allUsers}" var="user">
                                    <tr>
                                        <td>${user[0]}</td>
                                        <td>${user[1]}</td>
                                        <td>${user[2]}</td>
                                        <td>
                                            <span class="role-badge ${user[3] == 'AUTHOR' ? 'role-author' : 'role-reviewer'}">
                                                ${user[3]}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="status-badge status-${user[4] == 'PENDING' ? 'pending' : (user[4] == 'APPROVED' ? 'approved' : 'rejected')}">
                                                ${user[4]}
                                            </span>
                                        </td>
                                        <td>
                                            ${user[5]}
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${user[4] == 'PENDING'}">
                                                    <form action="/admin/approve-user" method="post" style="display: inline;">
                                                        <input type="hidden" name="userId" value="${user[0]}"/>
                                                        <input type="hidden" name="userRole" value="${user[3]}"/>
                                                        <button type="submit" class="action-btn btn-approve">✓ Approve</button>
                                                    </form>
                                                    <form action="/admin/reject-user" method="post" style="display: inline;">
                                                        <input type="hidden" name="userId" value="${user[0]}"/>
                                                        <input type="hidden" name="userRole" value="${user[3]}"/>
                                                        <button type="submit" class="action-btn btn-reject">✗ Reject</button>
                                                    </form>
                                                </c:when>
                                                <c:when test="${user[4] == 'APPROVED'}">
                                                    <form action="/admin/reject-user" method="post" style="display: inline;">
                                                        <input type="hidden" name="userId" value="${user[0]}"/>
                                                        <input type="hidden" name="userRole" value="${user[3]}"/>
                                                        <button type="submit" class="action-btn btn-reject">✗ Reject</button>
                                                    </form>
                                                </c:when>
                                                <c:when test="${user[4] == 'REJECTED'}">
                                                    <form action="/admin/approve-user" method="post" style="display: inline;">
                                                        <input type="hidden" name="userId" value="${user[0]}"/>
                                                        <input type="hidden" name="userRole" value="${user[3]}"/>
                                                        <button type="submit" class="action-btn btn-approve">✓ Approve</button>
                                                    </form>
                                                </c:when>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <script>
        function showTab(tabName) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            document.querySelectorAll('.tab-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            
            // Show selected tab
            document.getElementById(tabName + '-tab').classList.add('active');
            event.target.classList.add('active');
        }
    </script>
</body>
</html>
