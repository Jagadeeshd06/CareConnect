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

@WebServlet("/addResident")

public class AddResidentServlet extends HttpServlet {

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

        String name = request.getParameter("name");
        String age = request.getParameter("age");
        String gender = request.getParameter("gender");

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Get institution id
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT id FROM institution_profile WHERE user_id = ?");
            ps1.setInt(1, userId);
            ResultSet rs = ps1.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("adminDashboard.jsp");
                return;
            }

            int institutionId = rs.getInt("id");

            // 2️⃣ Insert resident
            PreparedStatement ps2 = con.prepareStatement(
                "INSERT INTO residents (institution_id, name, age, gender) VALUES (?, ?, ?, ?)");
            ps2.setInt(1, institutionId);
            ps2.setString(2, name);
            ps2.setInt(3, Integer.parseInt(age));
            ps2.setString(4, gender);

            ps2.executeUpdate();

            response.sendRedirect("viewResidents");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Add resident failed");
        }
    }
}
