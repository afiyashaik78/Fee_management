package com.feemanagement.controller;

import com.feemanagement.dao.StudentDAO;
import com.feemanagement.model.Student;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String rollNumber = request.getParameter("rollNumber");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String course = request.getParameter("course");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        double totalFees = Double.parseDouble(request.getParameter("totalFees"));
        
        Student student = new Student(rollNumber, fullName, email, phone, course, username, password, totalFees);
        StudentDAO studentDAO = new StudentDAO();
        
        if (studentDAO.addStudent(student)) {
            session.setAttribute("success", "Student added successfully!");
        } else {
            session.setAttribute("error", "Failed to add student. Username or Roll Number might already exist.");
        }
        
        response.sendRedirect("addStudent.jsp");
    }
}