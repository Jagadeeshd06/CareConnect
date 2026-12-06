package com.careconnect.servlet;

import com.careconnect.db.DBConnection;
import com.careconnect.util.PasswordUtil;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("signup.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        /* =======================
           STEP 1: READ FORM DATA
           ======================= */

        String name = request.getParameter("name");
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();
        String confirmPassword = request.getParameter("confirmPassword").trim();

        String role = request.getParameter("role");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String district = request.getParameter("district");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");

        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob"); // yyyy-mm-dd

        /* =======================
           STEP 2: BASIC VALIDATION
           ======================= */

        if (!password.equals(confirmPassword)) {
            response.getWriter().println("Password and Confirm Password do not match");
            return;
        }

        if (role == null || role.isEmpty()) {
            response.getWriter().println("Please select a role");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            /* =======================
               STEP 3: EMAIL DUPLICATE CHECK
               ======================= */

            String checkSql = "SELECT id FROM users WHERE email = ?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setString(1, email);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                response.getWriter().println("Email already exists. Please login.");
                return;
            }

            /* =======================
               STEP 4: PASSWORD HASHING
               ======================= */

            String hashedPassword = PasswordUtil.hashPassword(password);

            /* =======================
               STEP 5: INSERT USER
               ======================= */

            String sql = "INSERT INTO users "
                    + "(name, email, password, role, mobile, address, city, district, state, pincode, gender, dob) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, hashedPassword);
            ps.setString(4, role);
            ps.setString(5, mobile);
            ps.setString(6, address);
            ps.setString(7, city);
            ps.setString(8, district);
            ps.setString(9, state);
            ps.setString(10, pincode);
            ps.setString(11, gender);

            // DOB SAFE HANDLING
            if (dob == null || dob.isEmpty()) {
                ps.setNull(12, Types.DATE);
            } else {
                ps.setString(12, dob);
            }

            ps.executeUpdate();

            /* =======================
               STEP 6: SUCCESS
               ======================= */

            response.sendRedirect("login.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Registration Failed");
        }
    }
}
