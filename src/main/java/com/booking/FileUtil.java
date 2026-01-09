package com.booking;

import java.io.File;

public class FileUtil {
   
    public static boolean deleteFile(String directoryPath, String fileName) {
        try {
            // Extract just the filename if a path was stored
            String actualFileName = new File(fileName).getName();
            
            // Create a file object pointing to the actual file
            File fileToDelete = new File(directoryPath + File.separator + actualFileName);
            
            System.out.println("Attempting to delete file: " + fileToDelete.getAbsolutePath());
            
            if (fileToDelete.exists()) {
                boolean result = fileToDelete.delete();
                System.out.println("File exists, delete result: " + result);
                return result;
            } else {
                System.out.println("File does not exist at: " + fileToDelete.getAbsolutePath());
                return false;
            }
        } catch (Exception e) {
            System.out.println("Error in FileUtil.deleteFile: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}