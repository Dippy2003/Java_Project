//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package GuidePackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.customer.DBConnect;

public class GuideController {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    public GuideController() {
    }

    public static boolean insertdata(String name, String address, String c_number, String gender, String email, String sltda, String route, String description) {
        boolean isSuccess = false;

        try {
            con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "insert into guide_form values (0,'" + name + "' , '" + address + "', '" + c_number + "', '" + gender + "', '" + email + "', '" + sltda + "', '" + route + "' , '" + description + "' ) ";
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

    public static List<FormDataModel> getById(String Id) {
        int convertedID = Integer.parseInt(Id);
        ArrayList<FormDataModel> GuideForm = new ArrayList();

        try {
            con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "select *from guide_form where id '" + convertedID + "' ";
            rs = stmt.executeQuery(sql);

            while(rs.next()) {
                int id = rs.getInt(1);
                String name = rs.getString(2);
                String address = rs.getString(3);
                String c_number = rs.getString(4);
                String gender = rs.getString(5);
                String email = rs.getString(6);
                String sltda = rs.getString(7);
                String route = rs.getString(8);
                String description = rs.getString(9);
                FormDataModel fdm = new FormDataModel(id, name, address, c_number, gender, email, sltda, route, description);
                GuideForm.add(fdm);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return GuideForm;
    }

    public static List<FormDataModel> getAllGuideForm() {
        ArrayList<FormDataModel> GuideForm_ss = new ArrayList();

        try {
            con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "select *from guide_form ";
            rs = stmt.executeQuery(sql);

            while(rs.next()) {
                int id = rs.getInt(1);
                String name = rs.getString(2);
                String address = rs.getString(3);
                String c_number = rs.getString(4);
                String gender = rs.getString(5);
                String email = rs.getString(6);
                String sltda = rs.getString(7);
                String route = rs.getString(8);
                String description = rs.getString(9);
                FormDataModel fdm = new FormDataModel(id, name, address, c_number, gender, email, sltda, route, description);
                GuideForm_ss.add(fdm);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return GuideForm_ss;
    }

    public static boolean updatedata1(String id, String name, String address, String c_number, String gender, String email, String sltda, String route, String description) {
        try {
            con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "update guide_form set name='" + name + "' , address ='" + address + "', c_number='" + c_number + "', gender ='" + gender + "', email ='" + email + "', sltda ='" + sltda + "', route ='" + route + "' , description ='" + description + "'where id = '" + id + "' ";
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

    public static boolean deletedata(String id) {
        int convid = Integer.parseInt(id);

        try {
            con = DBConnect.getConnection();
            stmt = con.createStatement();
            String sql = "delete from guide_form where id = '" + convid + "' ";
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
