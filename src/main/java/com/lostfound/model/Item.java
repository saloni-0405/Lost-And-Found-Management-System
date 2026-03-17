package com.lostfound.model;

public class Item {
    private int itemId;
    private int userId;
    private String itemName;
    private String description;
    private String category;
    private String type;
    private String location;
    private String itemDate;
    private String imagePath;
    private String status;

    public Item() {
    }

    public Item(int userId, String itemName, String description, String category,
                String type, String location, String itemDate, String imagePath, String status) {
        this.userId = userId;
        this.itemName = itemName;
        this.description = description;
        this.category = category;
        this.type = type;
        this.location = location;
        this.itemDate = itemDate;
        this.imagePath = imagePath;
        this.status = status;
    }

    public int getItemId() {
        return itemId;
    }

    public void setItemId(int itemId) {
        this.itemId = itemId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getItemDate() {
        return itemDate;
    }

    public void setItemDate(String itemDate) {
        this.itemDate = itemDate;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}