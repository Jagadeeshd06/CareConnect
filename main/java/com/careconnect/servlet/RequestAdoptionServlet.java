package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.careconnect.db.DBConnection;

@WebServlet("/requestAdoption")
public class RequestAdoptionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("/CareConnect/login.jsp");
            return;
        }

        Integer donorId = (Integer) session.getAttribute("userId");
        if (donorId == null) {
            response.sendRedirect("/CareConnect/login.jsp");
            return;
        }

        int residentId = Integer.parseInt(request.getParameter("residentId"));
        int homeId = Integer.parseInt(request.getParameter("homeId"));

        try (Connection con = DBConnection.getConnection()) {

            String sql =
                "INSERT INTO adoption_requests " +
                "(donor_id, resident_id, home_id, status) " +
                "VALUES (?,?,?, 'PENDING')";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);
            ps.setInt(2, residentId);
            ps.setInt(3, homeId);
            ps.executeUpdate();

            response.sendRedirect("/CareConnect/donorDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("DB ERROR: " + e.getMessage());
        }
    }

    // 🔹 TEMPORARY – remove after fixing HTML
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        doPost(request, response);
    }
}
