package com.tourist.registration;

public class UserRegistrationResponse {
    private final boolean successful;
    private final String error;

    /** Successful response */
    public UserRegistrationResponse() {
        this(true, null);
    }

    /** Unsuccessful — carries an error message */
    public UserRegistrationResponse(String error) {
        this(false, error);
    }

    private UserRegistrationResponse(boolean successful, String error) {
        this.successful = successful;
        this.error = error;
    }

    public boolean isSuccessful() {
        return successful;
    }

    public String getError() {
        return error;
    }
}
