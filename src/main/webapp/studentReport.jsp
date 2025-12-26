<%@page import="com.feemanagement.dao.StudentDAO"%>
<%@page import="com.feemanagement.model.FeeTransaction"%>
<%@page import="com.feemanagement.model.Student"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String studentIdParam = request.getParameter("studentId");
    Student student = null;
    List<FeeTransaction> transactions = null;
    
    if (studentIdParam != null) {
        StudentDAO studentDAO = new StudentDAO();
        student = studentDAO.getStudentById(Integer.parseInt(studentIdParam));
        if (student != null) {
            transactions = studentDAO.getStudentTransactions(student.getStudentId());
        }
    }
    
    if (student == null) {
        response.sendRedirect("adminDashboard.jsp");
        return;
    }
%>
<html>
<head>
    <title>Student Report</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px; display: flex; justify-content: space-between; }
        .container { max-width: 1000px; margin: 20px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .student-info { background: #e6f7ff; padding: 20px; border-radius: 5px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #f2f2f2; }
        .btn { padding: 8px 15px; background: #4CAF50; color: white; text-decoration: none; border-radius: 3px; }
        .summary { display: flex; justify-content: space-around; margin: 20px 0; }
        .summary-box { text-align: center; padding: 20px; background: #f9f9f9; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Student Fee Report</h2>
        <div>
            <a href="adminDashboard.jsp" style="color: white;">Dashboard</a> |
            <a href="logout" style="color: white;">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h3>Student Fee Report</h3>
        
        <div class="student-info">
            <h4>Student Information</h4>
            <p><strong>Name:</strong> <%= student.getFullName() %></p>
            <p><strong>Roll Number:</strong> <%= student.getRollNumber() %></p>
            <p><strong>Course:</strong> <%= student.getCourse() %></p>
            <p><strong>Email:</strong> <%= student.getEmail() %></p>
            <p><strong>Phone:</strong> <%= student.getPhone() %></p>
        </div>
        
        <div class="summary">
            <div class="summary-box">
                <h4>Total Fees</h4>
                <p style="font-size: 24px; color: #333;">$<%= String.format("%.2f", student.getTotalFees()) %></p>
            </div>
            <div class="summary-box">
                <h4>Paid Fees</h4>
                <p style="font-size: 24px; color: green;">$<%= String.format("%.2f", student.getPaidFees()) %></p>
            </div>
            <div class="summary-box">
                <h4>Pending Fees</h4>
                <p style="font-size: 24px; color: <%= student.getPendingFees() > 0 ? "red" : "green" %>;">
                    $<%= String.format("%.2f", student.getPendingFees()) %>
                </p>
            </div>
        </div>
        
        <h4>Transaction History</h4>
        <table>
            <tr>
                <th>Transaction ID</th>
                <th>Date</th>
                <th>Amount</th>
                <th>Payment Mode</th>
                <th>Description</th>
            </tr>
            <% if (transactions != null && !transactions.isEmpty()) {
                for (FeeTransaction transaction : transactions) { %>
            <tr>
                <td><%= transaction.getTransactionId() %></td>
                <td><%= transaction.getPaymentDate() %></td>
                <td>$<%= String.format("%.2f", transaction.getAmount()) %></td>
                <td><%= transaction.getPaymentMode() %></td>
                <td><%= transaction.getDescription() %></td>
            </tr>
            <%   }
               } else { %>
            <tr>
                <td colspan="5" style="text-align: center;">No transactions found</td>
            </tr>
            <% } %>
        </table>
        
        <div style="margin-top: 20px;">
            <button onclick="window.print()" class="btn">Print Report</button>
            <a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>