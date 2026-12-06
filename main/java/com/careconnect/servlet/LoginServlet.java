package com.careconnect.servlet;

import com.careconnect.db.DBConnection;
import com.careconnect.util.PasswordUtil;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔹 READ + TRIM INPUTS (IMPORTANT)
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();

        try (Connection con = DBConnection.getConnection()) {

            // 🔹 LOGIN CHECK (HASHED PASSWORD)
            String sql = "SELECT id, email, role FROM users WHERE email = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, PasswordUtil.hashPassword(password));

            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                response.getWriter().println("<h3>Invalid Email or Password</h3>");
                return;
            }

            // 🔹 USER FOUND
            int userId = rs.getInt("id");
            String role = rs.getString("role");

            // 🔹 SESSION SET (VERY IMPORTANT)
            HttpSession session = request.getSession(true);
            session.setAttribute("userId", userId);
            session.setAttribute("userEmail", email);
            session.setAttribute("role", role);

            /* =========================
               ROLE BASED REDIRECT LOGIC
               ========================= */

            // 🏢 OLDAGE_HOME / ORPHANAGE
            if ("OLDAGE_HOME".equalsIgnoreCase(role) || "ORPHANAGE".equalsIgnoreCase(role)) {

                String checkSql = "SELECT id FROM institution_profile WHERE user_id = ?";
                try (PreparedStatement ps2 = con.prepareStatement(checkSql)) {
                    ps2.setInt(1, userId);
                    ResultSet rs2 = ps2.executeQuery();

                    if (rs2.next()) {
                        response.sendRedirect("adminDashboard.jsp");
                    } else {
                        response.sendRedirect("institutionProfile.jsp");
                    }
                }

            }
            // 🤝 DONOR
            else if ("DONOR".equalsIgnoreCase(role)) {

                String checkSql = "SELECT id FROM donor_profile WHERE user_id = ?";
                try (PreparedStatement ps2 = con.prepareStatement(checkSql)) {
                    ps2.setInt(1, userId);
                    ResultSet rs2 = ps2.executeQuery();

                    if (rs2.next()) {
                        response.sendRedirect("donorDashboard.jsp");
                    } else {
                        response.sendRedirect("donorProfile.jsp");
                    }
                }

            }
            // 👤 NORMAL USER
            else {
                response.sendRedirect("dashboard.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Login Error</h3>");
        }
    }
}
