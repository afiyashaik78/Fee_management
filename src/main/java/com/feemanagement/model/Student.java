package com.feemanagement.model;

import java.sql.Timestamp;

public class Student {
    private int studentId;
    private String rollNumber;
    private String fullName;
    private String email;
    private String phone;
    private String course;
    private String username;
    private String password;
    private double totalFees;
    private double paidFees;
    private double pendingFees;
    private Timestamp registrationDate;
    
    // Constructors
    public Student() {}
    
    public Student(String rollNumber, String fullName, String email, String phone, 
                   String course, String username, String password, double totalFees) {
        this.rollNumber = rollNumber;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.course = course;
        this.username = username;
        this.password = password;
        this.totalFees = totalFees;
        this.pendingFees = totalFees;
    }
    
    // Getters and Setters
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    
    public String getRollNumber() { return rollNumber; }
    public void setRollNumber(String rollNumber) { this.rollNumber = rollNumber; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getCourse() { return course; }
    public void setCourse(String course) { this.course = course; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public double getTotalFees() { return totalFees; }
    public void setTotalFees(double totalFees) { this.totalFees = totalFees; }
    
    public double getPaidFees() { return paidFees; }
    public void setPaidFees(double paidFees) { this.paidFees = paidFees; }
    
    public double getPendingFees() { return pendingFees; }
    public void setPendingFees(double pendingFees) { this.pendingFees = pendingFees; }
    
    public Timestamp getRegistrationDate() { return registrationDate; }
    public void setRegistrationDate(Timestamp registrationDate) { this.registrationDate = registrationDate; }
}