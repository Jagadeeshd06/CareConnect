package com.careconnect.servlet;

import com.careconnect.db.DBConnection;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/viewResidents")

public class ViewResidentsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Get institution id
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT id FROM institution_profile WHERE user_id = ?");
            ps1.setInt(1, userId);
            ResultSet rs1 = ps1.executeQuery();

            if (!rs1.next()) {
                response.sendRedirect("adminDashboard.jsp");
                return;
            }

            int institutionId = rs1.getInt("id");

            // 2️⃣ Get residents
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT id, name, age, gender FROM residents WHERE institution_id = ?");
            ps2.setInt(1, institutionId);
            ResultSet rs2 = ps2.executeQuery();

            List<String[]> residents = new ArrayList<>();
            while (rs2.next()) {
                residents.add(new String[] {
                    rs2.getString("id"),
                    rs2.getString("name"),
                    rs2.getString("age"),
                    rs2.getString("gender")
                });
            }

            request.setAttribute("residents", residents);
            request.getRequestDispatcher("viewResidents.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading residents");
        }
    }
}
