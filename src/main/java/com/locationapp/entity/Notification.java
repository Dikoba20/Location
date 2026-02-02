package com.locationapp.entity;

public class Notification {

    private int id;
    private int userId;
    private Integer rentalId; // 🔥 correspond à Notifications.rental_id
    private String message;
    private String isRead;
    private String createdAt;

    public Notification(int id, int userId, Integer rentalId,
                        String message, String isRead, String createdAt) {
        this.id = id;
        this.userId = userId;
        this.rentalId = rentalId;
        this.message = message;
        this.isRead = isRead;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public int getUserId() {
        return userId;
    }

    public Integer getRentalId() {
        return rentalId;
    }

    public String getMessage() {
        return message;
    }

    public String getIsRead() {
        return isRead;
    }

    public String getCreatedAt() {
        return createdAt;
    }
}
