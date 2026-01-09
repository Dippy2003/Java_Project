package com.booking;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.customer.DBConnect; // Assuming DBConnect is in this package

public class PackageDBUtil {

    // This method fetches all packages
	public static List<Package> getPackages() {
	    List<Package> packageList = new ArrayList<>();
	    try {
	        Connection connection = DBConnect.getConnection();
	        String query = "SELECT * FROM packages";  // Query to fetch all packages
	        PreparedStatement statement = connection.prepareStatement(query);
	        ResultSet resultSet = statement.executeQuery();

	        while (resultSet.next()) {
	            int packageID = resultSet.getInt("PackageID");
	            String packageName = resultSet.getString("PackageName");
	            String destination = resultSet.getString("Destination");
	            String imagePath = resultSet.getString("ImagePath");  // Fetch ImagePath
	            int durationDays = resultSet.getInt("DurationDays");
	            String packageType = resultSet.getString("PackageType");
	            int nop = resultSet.getInt("nop");
	            String transportType = resultSet.getString("transportType");
	            double pricePerPerson = resultSet.getDouble("PricePerPerson");
	            String description = resultSet.getString("Description");
	            String availableFrom = resultSet.getString("AvailableFrom");
	            String availableTo = resultSet.getString("AvailableTo");

	            Package pkg = new Package(packageID, packageName, destination, imagePath, durationDays, 
                                          packageType, nop, transportType, pricePerPerson, description, 
                                          availableFrom, availableTo);
	            packageList.add(pkg);
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return packageList;
	}
	public static Package getPackageById(int packageId) {
	    try {
	        Connection connection = DBConnect.getConnection();
	        String query = "SELECT * FROM packages WHERE PackageID = ?";
	        PreparedStatement statement = connection.prepareStatement(query);
	        statement.setInt(1, packageId);
	        ResultSet resultSet = statement.executeQuery();

	        if (resultSet.next()) {
	            int packageID = resultSet.getInt("PackageID");
	            String packageName = resultSet.getString("PackageName");
	            String destination = resultSet.getString("Destination");
	            String imagePath = resultSet.getString("ImagePath");
	            int durationDays = resultSet.getInt("DurationDays");
	            String packageType = resultSet.getString("PackageType");
	            int nop = resultSet.getInt("nop");
	            String transportType = resultSet.getString("transportType");
	            double pricePerPerson = resultSet.getDouble("PricePerPerson");
	            String description = resultSet.getString("Description");
	            String availableFrom = resultSet.getString("AvailableFrom");
	            String availableTo = resultSet.getString("AvailableTo");

	            return new Package(packageID, packageName, destination, imagePath, durationDays, 
	                               packageType, nop, transportType, pricePerPerson, description, 
	                               availableFrom, availableTo);
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return null;
	}
}
