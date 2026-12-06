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

@WebServlet("/donorProfile")
public class DonorProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        String donorType = request.getParameter("donorType");
        String preferredDonation = request.getParameter("preferredDonation");
        String city = request.getParameter("city");

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO donor_profile "
                       + "(user_id, donor_type, preferred_donation, city) "
                       + "VALUES (?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, donorType);
            ps.setString(3, preferredDonation);
            ps.setString(4, city);

            ps.executeUpdate();

            // AFTER SUCCESS
            response.sendRedirect("donorDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Donor Profile Save Failed");
        }
    }
}
