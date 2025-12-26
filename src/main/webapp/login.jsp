<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Fee Management System - Login</title>
    <style>
        body { font-family: Arial; margin: 50px; background: #f5f5f5; }
        .container { max-width: 400px; margin: auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; color: #555; }
        input, select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        button { background: #4CAF50; color: white; padding: 12px; border: none; border-radius: 5px; cursor: pointer; width: 100%; }
        button:hover { background: #45a049; }
        .error { color: red; text-align: center; margin-bottom: 15px; }
        .success { color: green; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Fee Management System</h2>
        <h3>Login</h3>
        
        <% if (request.getSession().getAttribute("error") != null) { %>
            <div class="error"><%= request.getSession().getAttribute("error") %></div>
            <% request.getSession().removeAttribute("error"); %>
        <% } %>
        
        <% if (request.getSession().getAttribute("success") != null) { %>
            <div class="success"><%= request.getSession().getAttribute("success") %></div>
            <% request.getSession().removeAttribute("success"); %>
        <% } %>
        
        <form action="login" method="post">
            <div class="form-group">
                <label>User Type:</label>
                <select name="userType" required>
                    <option value="">Select</option>
                    <option value="admin">Admin</option>
                    <option value="student">Student</option>
                </select>
            </div>
            <div class="form-group">
                <label>Username:</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" required>
            </div>
            <button type="submit">Login</button>
        </form>
        
        
    </div>
</body>
</html>