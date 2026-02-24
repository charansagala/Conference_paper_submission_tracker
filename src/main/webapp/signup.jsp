<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - Conference Tracker</title>
    <style>
        * {margin: 0; padding: 0; box-sizing: border-box;}
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {background: white; padding: 40px; border-radius: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.2); width: 100%; max-width: 450px;}
        h1 {color: #333; margin-bottom: 10px; text-align: center;}
        .subtitle {color: #666; text-align: center; margin-bottom: 30px; font-size: 14px;}
        .alert {padding: 12px; border-radius: 5px; margin-bottom: 20px; font-size: 14px;}
        .alert-error {background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb;}
        .form-group {margin-bottom: 20px;}
        label {display: block; margin-bottom: 8px; color: #333; font-weight: 500;}
        input[type="text"], input[type="email"], input[type="password"], select {width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; font-family: inherit;}
        input:focus, select:focus {outline: none; border-color: #667eea;}
        select {cursor: pointer; background-color: white;}
        .btn {width: 100%; padding: 12px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: 500; cursor: pointer; transition: opacity 0.3s;}
        .btn:hover {opacity: 0.9;}
        .link-section {text-align: center; margin-top: 20px; padding-top: 20px; border-top: 1px solid #eee;}
        .link-section a {color: #667eea; text-decoration: none; font-weight: 500;}
        .link-section a:hover {text-decoration: underline;}
        .help-text {font-size: 12px; color: #666; margin-top: 5px;}
    </style>
</head>
<body>
    <div class="container">
        <h1>🎓 Sign Up</h1>
        <p class="subtitle">Create your Conference Tracker account</p>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <form action="/signup" method="post">
            <div class="form-group">
                <label for="role">Role</label>
                <select id="role" name="role" required>
                    <option value="">-- Select Your Role --</option>
                    <option value="AUTHOR">Author (Submit Papers)</option>
                    <option value="REVIEWER">Reviewer (Review Papers)</option>
                </select>
                <p class="help-text">Choose your role based on your conference participation</p>
            </div>
            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" required placeholder="Enter your full name">
            </div>
            <div class="form-group">
                <label for="phoneNumber">Phone Number</label>
                <input type="text" id="phoneNumber" name="phoneNumber" required placeholder="Enter your phone number" pattern="[0-9]+" title="Please enter only numbers">
                <p class="help-text">Enter numbers only</p>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required placeholder="example@university.edu">
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required placeholder="Minimum 6 characters">
                <p class="help-text">Password must be at least 6 characters long</p>
            </div>
            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="Re-enter your password">
            </div>
            <button type="submit" class="btn">Create Account</button>
        </form>
        <div class="link-section">
            <p>Already have an account? <a href="/login">Login Here</a></p>
        </div>
    </div>
</body>
</html>
