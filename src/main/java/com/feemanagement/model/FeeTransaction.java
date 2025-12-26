package com.feemanagement.model;

import java.sql.Timestamp;

public class FeeTransaction {
    private int transactionId;
    private int studentId;
    private double amount;
    private Timestamp paymentDate;
    private String paymentMode;
    private String description;
    
    // Getters and Setters
    public int getTransactionId() { return transactionId; }
    public void setTransactionId(int transactionId) { this.transactionId = transactionId; }
    
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    
    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }
    
    public Timestamp getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Timestamp paymentDate) { this.paymentDate = paymentDate; }
    
    public String getPaymentMode() { return paymentMode; }
    public void setPaymentMode(String paymentMode) { this.paymentMode = paymentMode; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}