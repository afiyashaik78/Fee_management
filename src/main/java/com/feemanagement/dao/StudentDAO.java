package com.feemanagement.dao;


import com.feemanagement.model.*;
import com.feemanagement.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public boolean addStudent(Student student) {
        String sql = "INSERT INTO students (roll_number, full_name, email, phone, course, username, password, total_fees, pending_fees) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, student.getRollNumber());
            pstmt.setString(2, student.getFullName());
            pstmt.setString(3, student.getEmail());
            pstmt.setString(4, student.getPhone());
            pstmt.setString(5, student.getCourse());
            pstmt.setString(6, student.getUsername());
            pstmt.setString(7, student.getPassword());
            pstmt.setDouble(8, student.getTotalFees());
            pstmt.setDouble(9, student.getTotalFees()); // Initially pending = total
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY student_id DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setRollNumber(rs.getString("roll_number"));
                student.setFullName(rs.getString("full_name"));
                student.setEmail(rs.getString("email"));
                student.setPhone(rs.getString("phone"));
                student.setCourse(rs.getString("course"));
                student.setUsername(rs.getString("username"));
                student.setTotalFees(rs.getDouble("total_fees"));
                student.setPaidFees(rs.getDouble("paid_fees"));
                student.setPendingFees(rs.getDouble("pending_fees"));
                student.setRegistrationDate(rs.getTimestamp("registration_date"));
                
                students.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    public Student getStudentById(int studentId) {
        String sql = "SELECT * FROM students WHERE student_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setRollNumber(rs.getString("roll_number"));
                student.setFullName(rs.getString("full_name"));
                student.setEmail(rs.getString("email"));
                student.setPhone(rs.getString("phone"));
                student.setCourse(rs.getString("course"));
                student.setUsername(rs.getString("username"));
                student.setPassword(rs.getString("password"));
                student.setTotalFees(rs.getDouble("total_fees"));
                student.setPaidFees(rs.getDouble("paid_fees"));
                student.setPendingFees(rs.getDouble("pending_fees"));
                
                return student;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public Student authenticateStudent(String username, String password) {
        String sql = "SELECT * FROM students WHERE username = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setRollNumber(rs.getString("roll_number"));
                student.setFullName(rs.getString("full_name"));
                student.setEmail(rs.getString("email"));
                student.setPhone(rs.getString("phone"));
                student.setCourse(rs.getString("course"));
                student.setUsername(rs.getString("username"));
                student.setTotalFees(rs.getDouble("total_fees"));
                student.setPaidFees(rs.getDouble("paid_fees"));
                student.setPendingFees(rs.getDouble("pending_fees"));
                
                return student;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean payFee(int studentId, double amount, String paymentMode, String description) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Update student fees
            String updateStudentSQL = "UPDATE students SET paid_fees = paid_fees + ?, pending_fees = pending_fees - ? WHERE student_id = ? AND pending_fees >= ?";
            PreparedStatement pstmt1 = conn.prepareStatement(updateStudentSQL);
            pstmt1.setDouble(1, amount);
            pstmt1.setDouble(2, amount);
            pstmt1.setInt(3, studentId);
            pstmt1.setDouble(4, amount);
            
            int rows1 = pstmt1.executeUpdate();
            
            if (rows1 > 0) {
                // Record transaction
                String transactionSQL = "INSERT INTO fee_transactions (student_id, amount, payment_mode, description) VALUES (?, ?, ?, ?)";
                PreparedStatement pstmt2 = conn.prepareStatement(transactionSQL);
                pstmt2.setInt(1, studentId);
                pstmt2.setDouble(2, amount);
                pstmt2.setString(3, paymentMode);
                pstmt2.setString(4, description);
                pstmt2.executeUpdate();
                
                // Record fee history
                String historySQL = "INSERT INTO fee_history (student_id, transaction_type, amount, description) VALUES (?, 'PAYMENT', ?, ?)";
                PreparedStatement pstmt3 = conn.prepareStatement(historySQL);
                pstmt3.setInt(1, studentId);
                pstmt3.setDouble(2, amount);
                pstmt3.setString(3, "Fee payment: " + description);
                pstmt3.executeUpdate();
                
                conn.commit();
                return true;
            } else {
                conn.rollback();
                return false;
            }
            
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    public List<FeeTransaction> getStudentTransactions(int studentId) {
        List<FeeTransaction> transactions = new ArrayList<>();
        String sql = "SELECT * FROM fee_transactions WHERE student_id = ? ORDER BY payment_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                FeeTransaction transaction = new FeeTransaction();
                transaction.setTransactionId(rs.getInt("transaction_id"));
                transaction.setStudentId(rs.getInt("student_id"));
                transaction.setAmount(rs.getDouble("amount"));
                transaction.setPaymentDate(rs.getTimestamp("payment_date"));
                transaction.setPaymentMode(rs.getString("payment_mode"));
                transaction.setDescription(rs.getString("description"));
                
                transactions.add(transaction);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return transactions;
    }
}