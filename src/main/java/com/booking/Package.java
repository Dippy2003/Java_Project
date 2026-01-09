package com.booking;

public class Package {

    private int packageID;
    private String packageName;
    private String destination;
    private String imagePath;  // New field for image path
    private int durationDays;
    private String packageType;
    private int nop;
    private String transportType;
    private double pricePerPerson;
    private String description;
    private String availableFrom;
    private String availableTo;

    // Constructor
    public Package(int packageID, String packageName, String destination, String imagePath, int durationDays, 
                   String packageType, int nop, String transportType, double pricePerPerson, 
                   String description, String availableFrom, String availableTo) {
        
        this.packageID = packageID;
        this.packageName = packageName;
        this.destination = destination;
        this.imagePath = imagePath;  // Initialize image path
        this.durationDays = durationDays;
        this.packageType = packageType;
        this.nop = nop;
        this.transportType = transportType;
        this.pricePerPerson = pricePerPerson;
        this.description = description;
        this.availableFrom = availableFrom;
        this.availableTo = availableTo;
    }

    // Getter methods for all fields
    public int getPackageID() {
        return packageID;
    }

    public String getPackageName() {
        return packageName;
    }

    public String getDestination() {
        return destination;
    }

    public String getImagePath() {
        return imagePath;  // Return the image path
    }

    public int getDurationDays() {
        return durationDays;
    }

    public String getPackageType() {
        return packageType;
    }

    public int getNop() {
        return nop;
    }

    public String getTransportType() {
        return transportType;
    }

    public double getPricePerPerson() {
        return pricePerPerson;
    }

    public String getDescription() {
        return description;
    }

    public String getAvailableFrom() {
        return availableFrom;
    }

    public String getAvailableTo() {
        return availableTo;
    }

    // Method for fallback image handling
    public String getImagePath1() {
        if (imagePath == null || imagePath.isEmpty()) {
            return "/images/packages/default-package.jpg"; // Default image
        }
        return imagePath;
    }

    // Setter
    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
}
