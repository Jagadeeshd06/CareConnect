package com.careconnect.servlet;

import com.careconnect.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/residentProfile")
public class ResidentProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.getWriter().println("Resident ID missing");
            return;
        }

        int residentId = Integer.parseInt(idParam);

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Fetch resident details
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM residents WHERE id=?");
            ps.setInt(1, residentId);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                response.getWriter().println("Resident not found in DB");
                return;
            }

            // 2️⃣ Set resident attributes (NO ResultSet in JSP)
            request.setAttribute("id", rs.getInt("id"));
            request.setAttribute("name", rs.getString("name"));
            request.setAttribute("age", rs.getInt("age"));
            request.setAttribute("photo", rs.getString("photo"));
            request.setAttribute("story", rs.getString("bio"));
            request.setAttribute("medical", rs.getString("medical_needs"));
            request.setAttribute("adopted", rs.getBoolean("adopted"));
            request.setAttribute("institutionId", rs.getInt("institution_id"));

            // 3️⃣ Check if donor already requested adoption
            boolean alreadyRequested = false;
            HttpSession session = request.getSession(false);

            if (session != null) {
                Integer donorId = (Integer) session.getAttribute("userId");
                if (donorId != null) {
                    PreparedStatement ps2 = con.prepareStatement(
                        "SELECT id FROM adoption_requests WHERE donor_id=? AND resident_id=?");
                    ps2.setInt(1, donorId);
                    ps2.setInt(2, residentId);
                    ResultSet rs2 = ps2.executeQuery();
                    alreadyRequested = rs2.next();
                }
            }

            request.setAttribute("alreadyRequested", alreadyRequested);

            // 4️⃣ Forward to JSP
            request.getRequestDispatcher("resident-profile.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Server error");
        }
    }
}
