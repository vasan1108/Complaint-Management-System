package com.cms.servlets;

import java.sql.Timestamp;

public class Complaint {
    private int id;
    private int userId;
    private String title;
    private String description;
    private String status;
    private Timestamp createdAt;

    public Complaint(int id, int userId, String title, String description, String status, Timestamp createdAt) {
        this.id = id;
        this.userId = userId;
        this.title = title;
        this.description = description;
        this.status = status;
        this.createdAt = createdAt;
    }

    // Getters
    public int getId() { return id; }
    public int getUserId() { return userId; }
    public String getTitle() { return title; }
    public String getDescription() { return description; }
    public String getStatus() { return status; }
    public Timestamp getCreatedAt() { return createdAt; }
}
