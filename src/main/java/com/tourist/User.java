

package com.tourist;

//represent users in the system
public class User {
    private String userId;
    private String displayName;
    private String email;
    private String phoneNumber;
    private String password;

    public User(String userId, String displayName, String email, String phoneNumber, String password) {
        this.userId = userId;
        this.displayName = displayName;
        this.email = email;
        this.phoneNumber = phoneNumber;
        this.password = password;
    }
    
    
    //access the variables
    public String getUserId() {
        return this.userId;
    }

    public String getDisplayName() {
        return this.displayName;
    }

    public String getEmail() {
        return this.email;
    }

    public String getPhoneNumber() {
        return this.phoneNumber;
    }

    public String getPassword() {
        return this.password;
    }
}
