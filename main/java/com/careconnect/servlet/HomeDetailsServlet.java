package com.careconnect.servlet;

import com.careconnect.db.DBConnection;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/homeDetails")
public class HomeDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int homeId = Integer.parseInt(request.getParameter("id"));

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Home basic details
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT * FROM institution_profile WHERE id = ?");
            ps1.setInt(1, homeId);
            ResultSet rs = ps1.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("donorDashboard.jsp");
                return;
            }

            Map<String, String> home = new HashMap<>();
            home.put("id", rs.getString("id"));
            home.put("name", rs.getString("institution_name"));
            home.put("description", rs.getString("description"));
            home.put("city", rs.getString("city"));
            home.put("state", rs.getString("state"));


            request.setAttribute("home", home);

            // 2️⃣ Home photos
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT photo_url FROM home_photos WHERE institution_id = ?");
            ps2.setInt(1, homeId);
            ResultSet photoRs = ps2.executeQuery();

            List<String> photos = new ArrayList<>();
            while (photoRs.next()) {
                photos.add(photoRs.getString("photo_url"));
            }
            request.setAttribute("photos", photos);

            // 3️⃣ Residents
            PreparedStatement ps3 = con.prepareStatement(
                "SELECT r.name, r.age, rp.photo_url " +
                "FROM residents r LEFT JOIN resident_photos rp " +
                "ON r.id = rp.resident_id " +
                "WHERE r.institution_id = ?");
            ps3.setInt(1, homeId);
            ResultSet resRs = ps3.executeQuery();

            List<Map<String, String>> residents = new ArrayList<>();
            while (resRs.next()) {
                Map<String, String> r = new HashMap<>();
                r.put("name", resRs.getString("name"));
                r.put("age", resRs.getString("age"));
                r.put("photo", resRs.getString("photo_url"));
                residents.add(r);
            }
            request.setAttribute("residents", residents);

            request.getRequestDispatcher("homeDetails.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading home details");
        }
    }
}
