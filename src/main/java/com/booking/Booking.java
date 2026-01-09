package com.booking;

public class Booking {
    private String bookingId, packageId, customerName, email, phone, travelDate, accommodationType, transportType, mealPlan, additionalServices, specialRequests, bookingDate;
    private int adults, children;
    private double totalPrice;
    private String userId;
    private String packageID;
    private String fullName;
  
    private int numberOfAdults;
    private int numberOfChildren;
    public Booking(String userId, String packageID, String fullName, String email, String phone, String travelDate,
            int numberOfAdults, int numberOfChildren, String accommodationType, String transportType,
			            String mealPlan, String additionalServices, String specialRequests, double totalPrice) {
			 this.userId = userId;
			 this.packageID = packageID;
			 this.fullName = fullName;
			 this.email = email;
			 this.phone = phone;
			 this.travelDate = travelDate;
			 this.numberOfAdults = numberOfAdults;
			 this.numberOfChildren = numberOfChildren;
			 this.accommodationType = accommodationType;
			 this.transportType = transportType;
			 this.mealPlan = mealPlan;
			 this.additionalServices = additionalServices;
			 this.specialRequests = specialRequests;
			 this.totalPrice = totalPrice;
}
    public Booking(String bookingId, String packageId, String customerName, String email, String phone, String travelDate, int adults, int children, String accommodationType, String transportType, String mealPlan, String additionalServices, String specialRequests, double totalPrice, String bookingDate) {
        this.bookingId = bookingId;
        this.packageId = packageId;
        this.customerName = customerName;
        this.email = email;
        this.phone = phone;
        this.travelDate = travelDate;
        this.adults = adults;
        this.children = children;
        this.accommodationType = accommodationType;
        this.transportType = transportType;
        this.mealPlan = mealPlan;
        this.additionalServices = additionalServices;
        this.specialRequests = specialRequests;
        this.totalPrice = totalPrice;
        this.bookingDate = bookingDate;
    }
    
	public String getBookingId() {
		return bookingId;
	}

	public void setBookingId(String bookingId) {
		this.bookingId = bookingId;
	}

	public String getPackageId() {
		return packageId;
	}

	public void setPackageId(String packageId) {
		this.packageId = packageId;
	}

	public String getCustomerName() {
		return customerName;
	}

	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getTravelDate() {
		return travelDate;
	}

	public void setTravelDate(String travelDate) {
		this.travelDate = travelDate;
	}

	public String getAccommodationType() {
		return accommodationType;
	}

	public void setAccommodationType(String accommodationType) {
		this.accommodationType = accommodationType;
	}

	public String getTransportType() {
		return transportType;
	}

	public void setTransportType(String transportType) {
		this.transportType = transportType;
	}

	public String getMealPlan() {
		return mealPlan;
	}

	public void setMealPlan(String mealPlan) {
		this.mealPlan = mealPlan;
	}

	public String getAdditionalServices() {
		return additionalServices;
	}

	public void setAdditionalServices(String additionalServices) {
		this.additionalServices = additionalServices;
	}

	public String getSpecialRequests() {
		return specialRequests;
	}

	public void setSpecialRequests(String specialRequests) {
		this.specialRequests = specialRequests;
	}

	public String getBookingDate() {
		return bookingDate;
	}

	public void setBookingDate(String bookingDate) {
		this.bookingDate = bookingDate;
	}

	public int getAdults() {
		return adults;
	}

	public void setAdults(int adults) {
		this.adults = adults;
	}

	public int getChildren() {
		return children;
	}

	public void setChildren(int children) {
		this.children = children;
	}

	public double getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}

	public String getUserId() { 
		return userId; 
		}
    public String getPackageID() {
    	return packageID;
    	}
    public String getFullName() {
    	return fullName; 
    	}
   
    public int getNumberOfAdults() { 
    	return numberOfAdults; }
    public int getNumberOfChildren() { return numberOfChildren; }
  
}