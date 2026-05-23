package com.service.dem;


public class Item {
	private String id;
    private String description;
    private String issueDate;
    private String expiryDate;
    
    public Item(String id, String description, String issueDate, String expiryDate) {
        this.id = id;
        this.description = description;
        this.issueDate = issueDate;
        this.expiryDate = expiryDate;
    }
    
    public String getId() {
    	return id; 
    }
    public void setId(String id) {
    	this.id = id; 
    }

    public String getDescription() { 
    	return description; 
    }
    public void setDescription(String description) {
    	this.description = description; 
    }

    public String getIssueDate() {
    	return issueDate; 
    }
    public void setIssueDate(String issueDate) {
    	this.issueDate = issueDate; 
    }

    public String getExpiryDate() { 
    	return expiryDate; 
    }
    public void setExpiryDate(String expiryDate) {
    	this.expiryDate = expiryDate; 
    }
}
