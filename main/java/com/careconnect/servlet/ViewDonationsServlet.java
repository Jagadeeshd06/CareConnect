package com.careconnect.servlet;

import com.careconnect.db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/viewDonations")
public class ViewDonationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        List<String[]> donations = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql =
                "SELECT u.email, d.donation_type, d.amount, d.item_description, d.donation_date " +
                "FROM donations d " +
                "JOIN users u ON d.donor_id = u.id " +
                "JOIN institution_profile i ON d.institution_id = i.id " +
                "WHERE i.user_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] row = new String[5];
                row[0] = rs.getString("email");
                row[1] = rs.getString("donation_type");
                row[2] = rs.getString("amount");
                row[3] = rs.getString("item_description");
                row[4] = rs.getString("donation_date");
                donations.add(row);
            }

            request.setAttribute("donations", donations);
            request.getRequestDispatcher("viewDonations.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading donations");
        }
    }
}
