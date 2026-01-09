package com.staff;

public class StaffUpdateException extends Exception {
    public StaffUpdateException(String message) {
        super(message);
    }
    public StaffUpdateException(String message, Throwable cause) {
        super(message, cause);
    }
}
