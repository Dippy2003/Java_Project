package com.booking;

public class TourGuideApplication {
    private String fullName;
    private String email;
    private String phone;
    private String languagesSpoken;
    private String experienceLevel;
    private String specialties;
    private String about;
    private String resumePath;

    public TourGuideApplication(String fullName, String email, String phone, String languagesSpoken, 
                                String experienceLevel, String specialties, String about, String resumePath) {
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.languagesSpoken = languagesSpoken;
        this.experienceLevel = experienceLevel;
        this.specialties = specialties;
        this.about = about;
        this.resumePath = resumePath;
    }

    // Getters 
    public String getFullName() {
    	return fullName; 
    	}
    public String getEmail() {
    	return email; }
    public String getPhone() {
    	return phone; 
    	
    }
    public String getLanguagesSpoken() {
    	return languagesSpoken; 
    	}
    public String getExperienceLevel() { 
    	return experienceLevel; 
    	}
    public String getSpecialties() { 
    	return specialties;
    	}
    public String getAbout() { 
    	return about;
    	}
    public String getResumePath() { 
    	return resumePath; 
    	}
}
