<%@page import="com.feemanagement.dao.StudentDAO"%>
<%@page import="com.feemanagement.model.Student"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px; display: flex; justify-content: space-between; }
        .container { padding: 20px; }
        .card { background: white; border-radius: 5px; padding: 20px; margin-bottom: 20px; box-shadow: 0 0 5px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #f2f2f2; }
        .btn { padding: 8px 15px; background: #4CAF50; color: white; text-decoration: none; border-radius: 3px; }
        .btn:hover { background: #45a049; }
        .btn-danger { background: #f44336; }
        .btn-danger:hover { background: #da190b; }
        .nav { margin: 20px 0; }
        .nav a { margin-right: 15px; text-decoration: none; color: #333; padding: 5px 10px; }
        .nav a.active { background: #4CAF50; color: white; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Admin Dashboard</h2>
        <div>
            Welcome, <%= session.getAttribute("admin") %> |
            <a href="logout" style="color: white;">Logout</a>
        </div>
    </div>
    
    <div class="nav">
        <a href="adminDashboard.jsp" class="active">All Students</a>
        <a href="addStudent.jsp">Add Student</a>
        <a href="payFee.jsp">Pay Fee</a>
    </div>
    
    <div class="container">
        <div class="card">
            <h3>All Students</h3>
            
            <% if (session.getAttribute("success") != null) { %>
                <div style="color: green; margin-bottom: 15px;"><%= session.getAttribute("success") %></div>
                <% session.removeAttribute("success"); %>
            <% } %>
            
            <table>
                <tr>
                    <th>ID</th>
                    <th>Roll No</th>
                    <th>Name</th>
                    <th>Course</th>
                    <th>Total Fees</th>
                    <th>Paid Fees</th>
                    <th>Pending Fees</th>
                    <th>Actions</th>
                </tr>
                <%
                    StudentDAO studentDAO = new StudentDAO();
                    List<Student> students = studentDAO.getAllStudents();
                    
                    for (Student student : students) {
                %>
                <tr>
                    <td><%= student.getStudentId() %></td>
                    <td><%= student.getRollNumber() %></td>
                    <td><%= student.getFullName() %></td>
                    <td><%= student.getCourse() %></td>
                    <td>$<%= String.format("%.2f", student.getTotalFees()) %></td>
                    <td>$<%= String.format("%.2f", student.getPaidFees()) %></td>
                    <td style="color: <%= student.getPendingFees() > 0 ? "red" : "green" %>">
                        $<%= String.format("%.2f", student.getPendingFees()) %>
                    </td>
                    <td>
                        <a href="payFee.jsp?studentId=<%= student.getStudentId() %>" class="btn">Pay Fee</a>
                        <a href="studentReport.jsp?studentId=<%= student.getStudentId() %>" class="btn">Report</a>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>