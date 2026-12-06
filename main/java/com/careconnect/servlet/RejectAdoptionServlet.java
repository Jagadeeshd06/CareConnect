package com.careconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.careconnect.db.DBConnection;

@WebServlet("/rejectAdoption")
public class RejectAdoptionServlet extends HttpServlet {

/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

protected void doPost(HttpServletRequest req, HttpServletResponse res)
throws IOException {

int requestId = Integer.parseInt(req.getParameter("requestId"));

try(Connection con = DBConnection.getConnection()){

PreparedStatement ps =
con.prepareStatement(
"UPDATE adoption_requests SET status='REJECTED' WHERE id=?");
ps.setInt(1, requestId);
ps.executeUpdate();

res.sendRedirect("admin-adoptions.jsp");

}catch(Exception e){
e.printStackTrace();
res.sendRedirect("error.jsp");
}
}
}
