package com.careconnect.servlet;

import com.careconnect.db.DBConnection;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/homeResidents")
public class HomeResidentsServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int homeId = Integer.parseInt(request.getParameter("homeId"));
        List<Map<String,Object>> residents = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps =
                con.prepareStatement(
                    "SELECT * FROM residents WHERE institution_id = ?");
            ps.setInt(1, homeId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String,Object> r = new HashMap<>();
                r.put("id", rs.getInt("id"));
                r.put("name", rs.getString("name"));
                r.put("age", rs.getInt("age"));
                r.put("gender", rs.getString("gender"));
                r.put("photo", rs.getString("photo"));
                r.put("adopted", rs.getBoolean("adopted"));
                residents.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("residents", residents);
        request.getRequestDispatcher("home-residents.jsp")
               .forward(request, response);
    }
}
