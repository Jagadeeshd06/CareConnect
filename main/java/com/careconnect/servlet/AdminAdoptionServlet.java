package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.careconnect.db.DBConnection;

@WebServlet("/adminAdoptions")
public class AdminAdoptionServlet extends HttpServlet {

/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws IOException, ServletException {

    HttpSession session = request.getSession(false);
    String role = (String) session.getAttribute("role");

    if (role == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String,Object>> list = new ArrayList<>();

    try (Connection con = DBConnection.getConnection()) {

        String sql =
          "SELECT ar.id, ar.status, " +
          "u.email AS donor, r.name AS resident, h.name AS home " +
          "FROM adoption_requests ar " +
          "JOIN users u ON ar.donor_id = u.id " +
          "JOIN residents r ON ar.resident_id = r.id " +
          "JOIN homes h ON ar.home_id = h.id";

        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while(rs.next()){
            Map<String,Object> row = new HashMap<>();
            row.put("id", rs.getInt("id"));
            row.put("status", rs.getString("status"));
            row.put("donor", rs.getString("donor"));
            row.put("resident", rs.getString("resident"));
            row.put("home", rs.getString("home"));
            list.add(row);
        }
    } catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}

    request.setAttribute("requests", list);
    request.getRequestDispatcher("admin-adoptions.jsp")
           .forward(request, response);
}
}
