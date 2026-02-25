package ExaminationPakage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ExamController {

    // Insert data
    public static boolean insertdata(String fullname, String email, int year, String semester, String course, int phonenumber) {
        boolean isSuccess = false;

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(
                     "INSERT INTO student (fullname, email, year, semester, course, phonenumber) VALUES (?, ?, ?, ?, ?, ?)")) {

            pstmt.setString(1, fullname);
            pstmt.setString(2, email);
            pstmt.setInt(3, year);
            pstmt.setString(4, semester);
            pstmt.setString(5, course);
            pstmt.setInt(6, phonenumber);

            int rows = pstmt.executeUpdate();
            isSuccess = rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    // Get student by ID
    public static List<ExamModel> getById(String studentid) {
        List<ExamModel> examList = new ArrayList<>();

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement("SELECT * FROM student WHERE studentid = ?")) {

            pstmt.setInt(1, Integer.parseInt(studentid));
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("studentid");
                String fullname = rs.getString("fullname");
                String email = rs.getString("email");
                int year = rs.getInt("year");
                String semester = rs.getString("semester");
                String course = rs.getString("course");
                int phonenumber = rs.getInt("phonenumber");

                ExamModel ex = new ExamModel(id, fullname, email, year, semester, course, phonenumber);
                examList.add(ex);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return examList;
    }

    // Get all students
    public static List<ExamModel> getAllExam() {
        List<ExamModel> exams = new ArrayList<>();

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement("SELECT * FROM student");
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                int studentid = rs.getInt("studentid");
                String fullname = rs.getString("fullname");
                String email = rs.getString("email");
                int year = rs.getInt("year");
                String semester = rs.getString("semester");
                String course = rs.getString("course");
                int phonenumber = rs.getInt("phonenumber");

                ExamModel ex = new ExamModel(studentid, fullname, email, year, semester, course, phonenumber);
                exams.add(ex);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exams;
    }

    // Update student data
    public static boolean updatedata(String studentid, String fullname, String email, int year, String semester, String course, int phonenumber) {
        boolean isSuccess = false;

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(
                     "UPDATE student SET fullname = ?, email = ?, year = ?, semester = ?, course = ?, phonenumber = ? WHERE studentid = ?")) {

            pstmt.setString(1, fullname);
            pstmt.setString(2, email);
            pstmt.setInt(3, year);
            pstmt.setString(4, semester);
            pstmt.setString(5, course);
            pstmt.setInt(6, phonenumber);
            pstmt.setInt(7, Integer.parseInt(studentid));

            int rows = pstmt.executeUpdate();
            isSuccess = rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }
    //delete data
    public static boolean deletedata(String studentid) {
        boolean isSuccess = false;

        try (Connection con = DBconnection.getConnection();
             java.sql.Statement stmt = con.createStatement()) {

            int convID = Integer.parseInt(studentid);
            String sql = "DELETE FROM student WHERE studentid = " + convID;
            int rows = stmt.executeUpdate(sql);
            isSuccess = rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    }
    

