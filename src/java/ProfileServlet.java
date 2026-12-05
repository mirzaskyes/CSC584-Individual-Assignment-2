/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import com.profile.model.ProfileBean;
import com.profile.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet(urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            String deleteId = request.getParameter("studentID");
            deleteProfile(deleteId);
            request.setAttribute("message", "Profile (" + deleteId + ") deleted successfully.");
        }

        String searchQuery = request.getParameter("search");
        List<ProfileBean> profileList = getProfiles(searchQuery);

        request.setAttribute("profileList", profileList);
        request.setAttribute("searchQuery", searchQuery);
        RequestDispatcher dispatcher = request.getRequestDispatcher("viewProfiles.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        ProfileBean profile = new ProfileBean();
        profile.setName(request.getParameter("name"));
        profile.setStudentID(request.getParameter("studentId"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("bio"));

        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();

            request.setAttribute("profile", profile);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/profile.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException | ClassNotFoundException e) {
            request.setAttribute("errorMessage", "Database Error: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/profile.jsp");
            dispatcher.forward(request, response);
        }
    }

    private List<ProfileBean> getProfiles(String searchQuery) {
        List<ProfileBean> list = new ArrayList<>();
        boolean hasSearch = (searchQuery != null && !searchQuery.trim().isEmpty());
        String sql = hasSearch
                ? "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ? ORDER BY name ASC"
                : "SELECT * FROM Profile ORDER BY name ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            if (hasSearch) {
                String pattern = "%" + searchQuery.trim().toLowerCase() + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProfileBean p = new ProfileBean(
                            rs.getString("studentID"),
                            rs.getString("name"),
                            rs.getString("programme"),
                            rs.getString("email"),
                            rs.getString("hobbies"),
                            rs.getString("introduction")
                    );
                    list.add(p);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
        }
        return list;
    }

    private void deleteProfile(String studentID) {
        if (studentID == null || studentID.trim().isEmpty()) return;
        String sql = "DELETE FROM Profile WHERE studentID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentID);
            ps.executeUpdate();
        } catch (SQLException | ClassNotFoundException e) {
        }
    }
}