<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.university.conferencetracker.model.Paper" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Writer Dashboard - Conference Tracker</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-size: 24px;
            font-weight: 600;
        }

        .navbar-user {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            text-align: right;
        }

        .user-info .username {
            font-weight: 600;
            font-size: 16px;
        }

        .user-info .role {
            font-size: 12px;
            opacity: 0.9;
        }

        .logout-btn {
            background: rgba(255,255,255,0.2);
            color: white;
            border: 2px solid white;
            padding: 8px 20px;
            border-radius: 20px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .logout-btn:hover {
            background: white;
            color: #667eea;
        }

        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .dashboard-header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .dashboard-header h1 {
            color: #333;
            margin-bottom: 10px;
        }

        .dashboard-header p {
            color: #666;
        }

        .navigation-menu {
            background: white;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .navigation-menu h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .menu-items {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .menu-item {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 20px;
            border-radius: 8px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            cursor: pointer;
        }

        .menu-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .menu-item.disabled {
            background: #ccc;
            cursor: not-allowed;
            opacity: 0.6;
        }

        .menu-item.disabled:hover {
            transform: none;
            box-shadow: none;
        }

        .papers-section {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .papers-section h2 {
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .paper-card {
            background: #f8f9fa;
            border-left: 4px solid #667eea;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .paper-card:hover {
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            transform: translateX(5px);
        }

        .paper-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
        }

        .paper-meta {
            display: flex;
            gap: 20px;
            font-size: 14px;
            color: #666;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-submitted { background: #e3f2fd; color: #1976d2; }
        .status-under_review { background: #fff3e0; color: #f57c00; }
        .status-accepted { background: #e8f5e9; color: #388e3c; }
        .status-rejected { background: #ffebee; color: #d32f2f; }
        .status-draft { background: #f5f5f5; color: #616161; }

        .no-papers {
            text-align: center;
            padding: 40px;
            color: #999;
        }

        .alert {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
            }

            .menu-items {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand">📄 Conference Tracker</div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="username">👤 ${username}</div>
                <div class="role">Role: ${role}</div>
            </div>
            <a href="/logout" class="logout-btn">Logout</a>
        </div>
    </nav>

    <div class="container">
        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <h1>✍️ Writer Dashboard</h1>
            <p>Welcome back, <strong>${username}</strong>! Manage your conference paper submissions.</p>
        </div>

        <!-- Navigation Menu -->
        <div class="navigation-menu">
            <h3>📋 Quick Actions</h3>
            <div class="menu-items">
                <div class="menu-item disabled" title="Feature coming soon">
                    📝 Submit New Paper
                </div>
                <div class="menu-item disabled" title="Feature coming soon">
                    📊 View All Submissions
                </div>
                <div class="menu-item disabled" title="Feature coming soon">
                    📅 Upcoming Deadlines
                </div>
                <div class="menu-item disabled" title="Feature coming soon">
                    📁 File Archive
                </div>
            </div>
        </div>

        <!-- Deadline Alerts -->
        <%
            List<Paper> deadlineApproaching = (List<Paper>) request.getAttribute("deadlineApproaching");
            if (deadlineApproaching != null && !deadlineApproaching.isEmpty()) {
        %>
        <div class="alert">
            <strong>⚠️ Deadline Alert:</strong> You have <%= deadlineApproaching.size() %> paper(s) with approaching deadlines!
        </div>
        <% } %>

        <!-- My Papers Section -->
        <div class="papers-section">
            <h2>📑 My Submitted Papers</h2>
            
            <%
                List<Paper> papers = (List<Paper>) request.getAttribute("papers");
                if (papers != null && !papers.isEmpty()) {
                    for (Paper paper : papers) {
            %>
            <div class="paper-card">
                <div class="paper-title"><%= paper.getTitle() %></div>
                <div class="paper-meta">
                    <span><strong>Status:</strong> 
                        <span class="status-badge status-<%= paper.getStatus().toString().toLowerCase() %>">
                            <%= paper.getStatus() %>
                        </span>
                    </span>
                    <span><strong>Submitted:</strong> <%= paper.getSubmissionDate() %></span>
                    <% if (paper.getDeadline() != null) { %>
                    <span><strong>Deadline:</strong> <%= paper.getDeadline() %></span>
                    <% } %>
                </div>
            </div>
            <% 
                    }
                } else {
            %>
            <div class="no-papers">
                <p>📭 No papers submitted yet.</p>
                <p>Click "Submit New Paper" to get started!</p>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
