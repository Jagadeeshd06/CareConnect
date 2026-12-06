<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
/* ===== SESSION CHECK ===== */
String role = (String) session.getAttribute("role");
Integer userId = (Integer) session.getAttribute("userId");

if (role == null || !role.equals("ADMIN")) {
    response.sendRedirect("login.jsp");
    return;
}

/* ===== DB CONNECTION ===== */
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/careconnect",
    "YOUR_DB_USER",
    "YOUR_DB_PASSWORD"
);

/* ===== GET ADMIN HOME ===== */
PreparedStatement ps1 = con.prepareStatement(
    "SELECT id FROM homes WHERE user_id=?"
);
ps1.setInt(1, userId);
ResultSet rs1 = ps1.executeQuery();
rs1.next();
int homeId = rs1.getInt("id");

/* ===== GET RESIDENTS ===== */
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM residents WHERE institution_id=?"
);
ps.setInt(1, homeId);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Manage Residents</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f9;
    padding:20px;
}
table{
    width:100%;
    border-collapse:collapse;
    background:white;
}
th,td{
    padding:10px;
    border-bottom:1px solid #ccc;
}
a,button{
    padding:6px 12px;
    border-radius:6px;
    text-decoration:none;
    border:none;
    cursor:pointer;
}
.edit{ background:#1976d2; color:white; }
.delete{ background:#c62828; color:white; }
.view{ background:#455a64; color:white; }
.add{ background:#2e7d32; color:white; }
</style>
</head>

<body>

<h2>Residents</h2>

<a class="add" href="add-resident.jsp">+ Add Resident</a>

<br><br>

<table>
<tr>
    <th>Name</th>
    <th>Age</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<% while (rs.next()) { %>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getInt("age") %></td>
    <td>
        <%= rs.getBoolean("adopted") ? "Adopted" : "Available" %>
    </td>

    <!-- ✅ ACTION COLUMN -->
    <td>

        <!-- EDIT -->
        <a class="edit"
           href="edit-resident.jsp?id=<%= rs.getInt("id") %>">
           Edit
        </a>

        <!-- DELETE -->
        <form action="deleteResident" method="post" style="display:inline;">
            <input type="hidden" name="residentId"
                   value="<%= rs.getInt("id") %>">
            <button class="delete"
                onclick="return confirm('Delete resident?')">
                Delete
            </button>
        </form>

        <!-- VIEW (THIS IS WHAT YOU ASKED ABOUT) -->
        <a class="view"
           href="/CareConnect/residentProfile?id=<%= rs.getInt("id") %>">
           View
        </a>

    </td>
</tr>
<% } con.close(); %>

</table>

</body>
</html>
