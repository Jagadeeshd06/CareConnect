package com.careconnect.servlet;

import com.careconnect.db.DBConnection;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/donorDashboard")
public class DonorDashboardServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer donorId = (Integer) session.getAttribute("userId");

        if (donorId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, Object>> requests = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql =
                "SELECT ar.status, ar.request_date, " +
                "r.name AS resident_name, " +
                "h.name AS home_name " +
                "FROM adoption_requests ar " +
                "JOIN residents r ON ar.resident_id = r.id " +
                "JOIN homes h ON ar.home_id = h.id " +
                "WHERE ar.donor_id = ? " +
                "ORDER BY ar.request_date DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("resident", rs.getString("resident_name"));
                row.put("home", rs.getString("home_name"));
                row.put("status", rs.getString("status"));
                row.put("date", rs.getTimestamp("request_date"));
                requests.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("requests", requests);
        request.getRequestDispatcher("donor-dashboard.jsp")
               .forward(request, response);
    }
}
