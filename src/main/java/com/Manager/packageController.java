//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package com.Manager;
import com.customer.DBConnect;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class packageController {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    public packageController() {
    }

    public static boolean insertdata(String PackageName, String Destination, String ImagePath, int DurationDays, String PackageType, int nop, String transportType, long PricePerPerson, String Description, String AvailableFrom, String AvailableTo) {
        boolean isSuccess = false;

        try {
        	con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "Insert into packages values (0,'" + PackageName + "','" + Destination + "','" + ImagePath + "','" + DurationDays + "','" + PackageType + "','" + nop + "','" + transportType + "','" + PricePerPerson + "','" + Description + "','" + AvailableFrom + "','" + AvailableTo + "')";
            int rs = stmt.executeUpdate(sql);
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    public static List<Package> getById(int Id) {
        int convertedID = Id;
        ArrayList<Package> package1 = new ArrayList();

        try {
        	con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * from packages where PackageID ='" + convertedID + "'";
            rs = stmt.executeQuery(sql);

            while(rs.next()) {
                int PackageID = rs.getInt(1);
                String PackageName = rs.getString(2);
                String Destination = rs.getString(3);
                String ImagePath = rs.getString(4);
                int DurationDays = rs.getInt(5);
                String PackageType = rs.getString(6);
                int nop = rs.getInt(7);
                String transportType = rs.getString(8);
                long PricePerPerson = rs.getLong(9);
                String Description = rs.getString(10);
                String AvailableFrom = rs.getString(11);
                String AvailableTo = rs.getString(12);
                Package pk1 = new Package(PackageID, PackageName, Destination, ImagePath, DurationDays, PackageType, nop, transportType, PricePerPerson, Description, AvailableFrom, AvailableTo);
                package1.add(pk1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return package1;
    }

    public static List<Package> getAllPackages() {
        ArrayList<Package> package1 = new ArrayList();

        try {
        	con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * from packages";
            rs = stmt.executeQuery(sql);

            while(rs.next()) {
                int PackageID = rs.getInt(1);
                String PackageName = rs.getString(2);
                String Destination = rs.getString(3);
                String ImagePath = rs.getString(4);
                int DurationDays = rs.getInt(5);
                String PackageType = rs.getString(6);
                int nop = rs.getInt(7);
                String transportType = rs.getString(8);
                long PricePerPerson = rs.getLong(9);
                String Description = rs.getString(10);
                String AvailableFrom = rs.getString(11);
                String AvailableTo = rs.getString(12);
                Package pk1 = new Package(PackageID, PackageName, Destination, ImagePath, DurationDays, PackageType, nop, transportType, PricePerPerson, Description, AvailableFrom, AvailableTo);
                package1.add(pk1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return package1;
    }

    public static boolean updatedata(int PackageID, String PackageName, String Destination, String ImagePath, int DurationDays, String PackageType, int nop, String transportType, long PricePerPerson, String Description, String AvailableFrom, String AvailableTo) {
        try {
        	con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "UPDATE packages set PackageID='" + PackageID + "',PackageName='" + PackageName + "', Destination='" + Destination + "', ImagePath='" + ImagePath + "', DurationDays='" + DurationDays + "', PackageType='" + PackageType + "', nop='" + nop + "', transportType='" + transportType + "', PricePerPerson='" + PricePerPerson + "', Description='" + Description + "', Availablefrom='" + AvailableFrom + "', AvailableTo='" + AvailableTo + "' where PackageID=" + PackageID;
            int rs = stmt.executeUpdate(sql);
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    public static boolean deletedata(int id) {
        int conID = id;

        try {
        	con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "DELETE FROM packages where PackageID='" + conID + "'";
            int rs = stmt.executeUpdate(sql);
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }
}
