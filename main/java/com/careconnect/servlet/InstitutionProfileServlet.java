package com.careconnect.servlet;

import com.careconnect.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/institutionProfile")
public class InstitutionProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String role = (String) session.getAttribute("role");

        String institutionName = request.getParameter("institutionName");
        String registrationNumber = request.getParameter("registrationNumber");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String capacity = request.getParameter("capacity");
        String facilities = request.getParameter("facilities");
        String description = request.getParameter("description");

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO institution_profile "
                    + "(user_id, institution_type, institution_name, registration_number, "
                    + "address, city, state, total_capacity, facilities, description) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, role);
            ps.setString(3, institutionName);
            ps.setString(4, registrationNumber);
            ps.setString(5, address);
            ps.setString(6, city);
            ps.setString(7, state);
            ps.setInt(8, capacity == null || capacity.isEmpty() ? 0 : Integer.parseInt(capacity));
            ps.setString(9, facilities);
            ps.setString(10, description);

            ps.executeUpdate();

            response.sendRedirect("adminDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Institution Profile Save Failed");
        }
    }
}
