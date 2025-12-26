<%@page import="com.feemanagement.dao.StudentDAO"%>
<%@page import="com.feemanagement.model.Student"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String studentIdParam = request.getParameter("studentId");
    Student student = null;
    
    if (studentIdParam != null) {
        StudentDAO studentDAO = new StudentDAO();
        student = studentDAO.getStudentById(Integer.parseInt(studentIdParam));
    }
%>
<html>
<head>
    <title>Pay Fee</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px; display: flex; justify-content: space-between; }
        .container { max-width: 600px; margin: 20px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; color: #555; font-weight: bold; }
        input, select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        button { background: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #45a049; }
        .student-info { background: #e6ffe6; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .nav { margin: 20px 0; }
        .nav a { margin-right: 15px; text-decoration: none; color: #333; padding: 5px 10px; }
        .nav a.active { background: #4CAF50; color: white; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Pay Student Fee</h2>
        <div>
            <a href="adminDashboard.jsp" style="color: white;">Dashboard</a> |
            <a href="logout" style="color: white;">Logout</a>
        </div>
    </div>
    
    <div class="nav">
        <a href="adminDashboard.jsp">All Students</a>
        <a href="addStudent.jsp">Add Student</a>
        <a href="payFee.jsp" class="active">Pay Fee</a>
    </div>
    
    <div class="container">
        <h3>Pay Fee</h3>
        
        <% if (student != null) { %>
        <div class="student-info">
            <strong>Student:</strong> <%= student.getFullName() %> (<%= student.getRollNumber() %>)<br>
            <strong>Course:</strong> <%= student.getCourse() %><br>
            <strong>Total Fees:</strong> $<%= String.format("%.2f", student.getTotalFees()) %><br>
            <strong>Paid Fees:</strong> $<%= String.format("%.2f", student.getPaidFees()) %><br>
            <strong>Pending Fees:</strong> $<%= String.format("%.2f", student.getPendingFees()) %>
        </div>
        <% } %>
        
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
        
        <form action="payFee" method="post">
            <% if (student != null) { %>
                <input type="hidden" name="studentId" value="<%= student.getStudentId() %>">
            <% } else { %>
                <div class="form-group">
                    <label>Student ID:</label>
                    <input type="number" name="studentId" required>
                </div>
            <% } %>
            
            <div class="form-group">
                <label>Amount ($):</label>
                <input type="number" name="amount" step="0.01" required 
                       max="<%= student != null ? student.getPendingFees() : "" %>">
            </div>
            
            <div class="form-group">
                <label>Payment Mode:</label>
                <select name="paymentMode" required>
                    <option value="">Select</option>
                    <option value="Cash">Cash</option>
                    <option value="Credit Card">Credit Card</option>
                    <option value="Debit Card">Debit Card</option>
                    <option value="Bank Transfer">Bank Transfer</option>
                    <option value="Check">Check</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Description:</label>
                <input type="text" name="description" required>
            </div>
            
            <button type="submit">Pay Fee</button>
        </form>
    </div>
</body>
</html>