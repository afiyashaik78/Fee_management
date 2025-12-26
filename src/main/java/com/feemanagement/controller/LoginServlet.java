package com.feemanagement.controller;

import com.feemanagement.dao.AdminDAO;
import com.feemanagement.dao.StudentDAO;
import com.feemanagement.model.Student;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");
        
        HttpSession session = request.getSession();
        
        if ("admin".equals(userType)) {
            AdminDAO adminDAO = new AdminDAO();
            if (adminDAO.authenticateAdmin(username, password)) {
                session.setAttribute("admin", username);
                response.sendRedirect("adminDashboard.jsp");
            } else {
                session.setAttribute("error", "Invalid admin credentials!");
                response.sendRedirect("login.jsp");
            }
        } else if ("student".equals(userType)) {
            StudentDAO studentDAO = new StudentDAO();
            Student student = studentDAO.authenticateStudent(username, password);
            if (student != null) {
                session.setAttribute("student", student);
                response.sendRedirect("studentDashboard.jsp");
            } else {
                session.setAttribute("error", "Invalid student credentials!");
                response.sendRedirect("login.jsp");
            }
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}