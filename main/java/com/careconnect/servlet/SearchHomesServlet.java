package com.careconnect.servlet;

import com.careconnect.db.DBConnection;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/searchHomes")
public class SearchHomesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String city = request.getParameter("city");

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT id, institution_name, city, state, facilities " +
                         "FROM institution_profile WHERE city = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, city);

            ResultSet rs = ps.executeQuery();

            List<String[]> homes = new ArrayList<>();
            while (rs.next()) {
                homes.add(new String[] {
                    rs.getString("id"),
                    rs.getString("institution_name"),
                    rs.getString("city"),
                    rs.getString("state"),
                    rs.getString("facilities")
                });
            }

            request.setAttribute("institutions", homes);
            request.setAttribute("type", "Homes in " + city);

            request.getRequestDispatcher("viewInstitutions.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error searching homes");
        }
    }
}
