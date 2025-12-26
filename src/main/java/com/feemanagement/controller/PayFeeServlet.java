package com.feemanagement.controller;

import com.feemanagement.dao.StudentDAO;
import com.feemanagement.model.Student;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/payFee")
public class PayFeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String studentIdStr = request.getParameter("studentId");
        

        if (studentIdStr == null || studentIdStr.trim().isEmpty()) {
            session.setAttribute("error", "Student ID is required");
            response.sendRedirect("payFee.jsp");
            return;
        }

        int studentId;
        try {
            studentId = Integer.parseInt(studentIdStr);
        } catch (NumberFormatException e) {
            session.setAttribute("error", "Invalid Student ID");
            response.sendRedirect("payFee.jsp");
            return;
        }

        double amount = Double.parseDouble(request.getParameter("amount"));
        String paymentMode = request.getParameter("paymentMode");
        String description = request.getParameter("description");

        StudentDAO studentDAO = new StudentDAO();
        
        Student student = studentDAO.getStudentById(studentId);

        if (student == null) {
            session.setAttribute("error", "Student not found");
            response.sendRedirect("payFee.jsp?studentId=" + studentId);
            return;
        }

        if (amount <= 0) {
            session.setAttribute("error", "Amount must be greater than zero");
            response.sendRedirect("payFee.jsp?studentId=" + studentId);
            return;
        }

        if (amount > student.getPendingFees()) {
            session.setAttribute("error", "Amount exceeds pending fees");
            response.sendRedirect("payFee.jsp?studentId=" + studentId);
            return;
        }

        if (studentDAO.payFee(studentId, amount, paymentMode, description)) {
            session.setAttribute("success", "Fee paid successfully!");
        } else {
            session.setAttribute("error", "Payment failed");
        }

        response.sendRedirect("payFee.jsp?studentId=" + studentId);
    }
}