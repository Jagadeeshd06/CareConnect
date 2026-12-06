package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.careconnect.db.DBConnection;
import com.mysql.cj.xdevapi.Statement;

@WebServlet("/adminDonations")
public class AdminDonationReportServlet extends HttpServlet {

/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    List<String[]> list = new ArrayList<>();

    try(Connection con = DBConnection.getConnection()){

        Statement<?, ?> st = (Statement<?, ?>) con.createStatement();
        ResultSet rs = ((java.sql.Statement) st).executeQuery("SELECT * FROM donations ORDER BY donated_at DESC");

        while(rs.next()){
            list.add(new String[]{
                rs.getString("donor_name"),
                rs.getString("phone"),
                rs.getString("amount"),
                rs.getString("utr"),
                rs.getString("donated_at")
            });
        }

        request.setAttribute("donations", list);
        request.getRequestDispatcher("admin-donations.jsp").forward(request, response);

    } catch(Exception e){
        e.printStackTrace();
    }
}
}
