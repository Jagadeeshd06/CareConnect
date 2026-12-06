package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.careconnect.db.DBConnection;

@WebServlet("/SaveDonationServlet")
public class SaveDonationServlet extends HttpServlet {

/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String name = request.getParameter("donorName");
    String phone = request.getParameter("phone");
    int amount = Integer.parseInt(request.getParameter("amount"));
    String utr = request.getParameter("utr");

    try(Connection con = DBConnection.getConnection()){

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO donations(donor_name, phone, amount, utr) VALUES (?,?,?,?)"
        );

        ps.setString(1, name);
        ps.setString(2, phone);
        ps.setInt(3, amount);
        ps.setString(4, utr);
        ps.executeUpdate();

        response.sendRedirect("donation-success.jsp");

    } catch(Exception e){
        e.printStackTrace();
        response.getWriter().println("Donation failed");
    }
}
}
