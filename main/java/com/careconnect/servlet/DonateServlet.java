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

@WebServlet("/donate")
public class DonateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int donorId = (int) session.getAttribute("userId");

        int institutionId = Integer.parseInt(request.getParameter("institutionId"));
        String donationType = request.getParameter("donationType");
        String amountStr = request.getParameter("amount");
        String itemDescription = request.getParameter("itemDescription");

        Double amount = null;
        if ("MONEY".equals(donationType) && amountStr != null && !amountStr.isEmpty()) {
            amount = Double.parseDouble(amountStr);
        }

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO donations "
                       + "(donor_id, institution_id, donation_type, amount, item_description) "
                       + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);
            ps.setInt(2, institutionId);
            ps.setString(3, donationType);
            ps.setObject(4, amount);
            ps.setString(5, itemDescription);

            ps.executeUpdate();

            response.sendRedirect("donorDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Donation Failed");
        }
    }
}
