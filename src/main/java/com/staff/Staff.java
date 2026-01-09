package com.staff;

public class Staff {
    private int staffId;
    private String name;
    private String position;
    private String email;
    private String phone;
    private String hireDate;
    private double salary;
    private String password;
    // Constructor
    public Staff(int staffId, String name, String position, String email, 
                String phone, String hireDate, double salary) {
        this.staffId = staffId;
        this.name = name;
        this.position = position;
        this.email = email;
        this.phone = phone;
        this.hireDate = hireDate;
        this.salary = salary;
    }
    public Staff(int staffId, String name, String position, String email, 
            String phone) {
    	
    this.staffId = staffId;
    this.name = name;
    this.position = position;
    this.email = email;
    this.phone = phone;
   
}

    public Staff(int i, String name2, String position2, String email2, String phone2, String hireDate2, double salary2,
			String password2) {
    	this.staffId = i;
        this.name = name2;
        this.position = position2;
        this.email = email2;
        this.phone = phone2;
        this.hireDate = hireDate2;
        this.salary = salary2;
        this.password = password2;
}

	// Getters and Setters
    public int getStaffId() 
    {
    	return staffId;
    	}
    public String getName() {
    	return name; 
    	}
    public String getPosition() {
    	return position;
    	}
    public String getEmail() {
    	return email; 
    	}
    public String getPhone() { 
    	return phone; 
    	}
    public String getHireDate() {
    	return hireDate; 
    	}
    public double getSalary() { 
    	return salary; 
    	}
    public String getPassword() {
        return password;
    }
}
