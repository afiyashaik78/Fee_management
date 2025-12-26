<%@page import="com.feemanagement.dao.StudentDAO"%>
<%@page import="com.feemanagement.model.FeeTransaction"%>
<%@page import="com.feemanagement.model.Student"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    StudentDAO studentDAO = new StudentDAO();
    List<FeeTransaction> transactions = studentDAO.getStudentTransactions(student.getStudentId());
%>
<html>
<head>
    <title>Student Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px; display: flex; justify-content: space-between; }
        .container { max-width: 1000px; margin: 20px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .student-info { background: #e6f7ff; padding: 20px; border-radius: 5px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #f2f2f2; }
        .summary { display: flex; justify-content: space-around; margin: 20px 0; }
        .summary-box { text-align: center; padding: 20px; background: #f9f9f9; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Student Dashboard</h2>
        <div>
            Welcome, <%= student.getFullName() %> |
            <a href="logout" style="color: white;">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h3>My Fee Status</h3>
        
        <div class="student-info">
            <p><strong>Roll Number:</strong> <%= student.getRollNumber() %></p>
            <p><strong>Name:</strong> <%= student.getFullName() %></p>
            <p><strong>Course:</strong> <%= student.getCourse() %></p>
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
        
        <h4>Payment History</h4>
        <table>
            <tr>
                <th>Date</th>
                <th>Amount</th>
                <th>Payment Mode</th>
                <th>Description</th>
            </tr>
            <% if (transactions != null && !transactions.isEmpty()) {
                for (FeeTransaction transaction : transactions) { %>
            <tr>
                <td><%= transaction.getPaymentDate() %></td>
                <td>$<%= String.format("%.2f", transaction.getAmount()) %></td>
                <td><%= transaction.getPaymentMode() %></td>
                <td><%= transaction.getDescription() %></td>
            </tr>
            <%   }
               } else { %>
            <tr>
                <td colspan="4" style="text-align: center;">No payment history found</td>
            </tr>
            <% } %>
        </table>
        
        <div style="margin-top: 20px; text-align: center;">
            <button onclick="window.print()" style="padding: 10px 20px; background: #4CAF50; color: white; border: none; border-radius: 5px; cursor: pointer;">
                Print Report
            </button>
        </div>
    </div>
</body>
</html>