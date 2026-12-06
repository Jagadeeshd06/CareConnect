package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.careconnect.db.DBConnection;

@WebServlet("/approveAdoption")
public class ApproveAdoptionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        // 1️⃣ Get request parameters
        int requestId = Integer.parseInt(req.getParameter("requestId"));
        String remark = req.getParameter("remark");

        try (Connection con = DBConnection.getConnection()) {

            // 2️⃣ Get resident ID from adoption request
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT resident_id FROM adoption_requests WHERE id=?"
            );
            ps1.setInt(1, requestId);
            ResultSet rs = ps1.executeQuery();

            if (!rs.next()) {
                res.sendRedirect("error.jsp");
                return;
            }

            int residentId = rs.getInt("resident_id");

            // 3️⃣ Approve adoption + save admin remark
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE adoption_requests " +
                "SET status='APPROVED', admin_remark=? " +
                "WHERE id=?"
            );
            ps2.setString(1, remark);
            ps2.setInt(2, requestId);
            ps2.executeUpdate();

            // 4️⃣ Mark resident as adopted
            PreparedStatement ps3 = con.prepareStatement(
                "UPDATE residents SET adopted=TRUE WHERE id=?"
            );
            ps3.setInt(1, residentId);
            ps3.executeUpdate();

            // 5️⃣ Redirect back to admin adoption list
            res.sendRedirect("admin-adoptions.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("error.jsp");
        }
    }
}
