<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Add Student</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px; display: flex; justify-content: space-between; }
        .container { max-width: 600px; margin: 20px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; color: #555; font-weight: bold; }
        input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        button { background: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #45a049; }
        .nav { margin: 20px 0; }
        .nav a { margin-right: 15px; text-decoration: none; color: #333; padding: 5px 10px; }
        .nav a.active { background: #4CAF50; color: white; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Add New Student</h2>
        <div>
            <a href="adminDashboard.jsp" style="color: white;">Dashboard</a> |
            <a href="logout" style="color: white;">Logout</a>
        </div>
    </div>
    
    <div class="nav">
        <a href="adminDashboard.jsp">All Students</a>
        <a href="addStudent.jsp" class="active">Add Student</a>
        <a href="payFee.jsp">Pay Fee</a>
    </div>
    
    <div class="container">
        <h3>Add Student Details</h3>
        
        <% if (session.getAttribute("error") != null) { %>
            <div style="color: red; margin-bottom: 15px; padding: 10px; background: #ffe6e6; border-radius: 5px;">
                <%= session.getAttribute("error") %>
            </div>
            <% session.removeAttribute("error"); %>
        <% } %>
        
        <% if (session.getAttribute("success") != null) { %>
            <div style="color: green; margin-bottom: 15px; padding: 10px; background: #e6ffe6; border-radius: 5px;">
                <%= session.getAttribute("success") %>
            </div>
            <% session.removeAttribute("success"); %>
        <% } %>
        
        <form action="addStudent" method="post">
            <div class="form-group">
                <label>Roll Number:</label>
                <input type="text" name="rollNumber" required>
            </div>
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="fullName" required>
            </div>
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" required>
            </div>
            <div class="form-group">
                <label>Phone:</label>
                <input type="tel" name="phone" required>
            </div>
            <div class="form-group">
                <label>Course:</label>
                <input type="text" name="course" required>
            </div>
            <div class="form-group">
                <label>Username:</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" required>
            </div>
            <div class="form-group">
                <label>Total Fees ($):</label>
                <input type="number" name="totalFees" step="0.01" required>
            </div>
            <button type="submit">Add Student</button>
        </form>
    </div>
</body>
</html>