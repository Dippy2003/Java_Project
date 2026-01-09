//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package com.Manager;

public class Package {
    private int packageId;
    private String packageName;
    private String destination;
    private String imagePath;
    private int durationDays;
    private String packageType;
    private int nop;
    private String transportType;
    private long pricePerPerson;
    private String description;
    private String availableFrom;
    private String availableTo;

    public Package(int packageId, String packageName, String destination, String imagePath, int durationDays, String packageType, int nop, String transportType, long pricePerPerson, String description, String availableFrom, String availableTo) {
        this.packageId = packageId;
        this.packageName = packageName;
        this.destination = destination;
        this.imagePath = imagePath;
        this.durationDays = durationDays;
        this.packageType = packageType;
        this.nop = nop;
        this.transportType = transportType;
        this.pricePerPerson = pricePerPerson;
        this.description = description;
        this.availableFrom = availableFrom;
        this.availableTo = availableTo;
    }

    public int getPackageId() {
        return this.packageId;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public String getDestination() {
        return this.destination;
    }

    public String getImagePath() {
        return this.imagePath;
    }

    public int getDurationDays() {
        return this.durationDays;
    }

    public String getPackageType() {
        return this.packageType;
    }

    public int getNop() {
        return this.nop;
    }

    public String getTransportType() {
        return this.transportType;
    }

    public long getPricePerPerson() {
        return this.pricePerPerson;
    }

    public String getDescription() {
        return this.description;
    }

    public String getAvailableFrom() {
        return this.availableFrom;
    }

    public String getAvailableTo() {
        return this.availableTo;
    }
}
