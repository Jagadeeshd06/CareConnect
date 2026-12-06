package com.careconnect.servlet;

import com.careconnect.db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewInstitutions")
public class ViewInstitutionsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String type = request.getParameter("type"); // OLDAGE_HOME / ORPHANAGE

        List<String[]> institutions = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT id, institution_name, city, state, facilities "
                       + "FROM institution_profile WHERE institution_type = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, type);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] row = new String[5];
                row[0] = rs.getString("id");
                row[1] = rs.getString("institution_name");
                row[2] = rs.getString("city");
                row[3] = rs.getString("state");
                row[4] = rs.getString("facilities");
                institutions.add(row);
            }

            request.setAttribute("institutions", institutions);
            request.setAttribute("type", type);

            request.getRequestDispatcher("viewInstitutions.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading institutions");
        }
    }
}
