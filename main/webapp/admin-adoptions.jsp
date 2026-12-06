<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
/* ===== SESSION CHECK ===== */
String role = (String) session.getAttribute("role");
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

/* ===== FETCH ADOPTION REQUESTS ===== */
String sql =
    "SELECT ar.id, ar.status, ar.request_date, ar.admin_remark, " +
    "r.name AS resident_name, h.name AS home_name " +
    "FROM adoption_requests ar " +
    "JOIN residents r ON ar.resident_id = r.id " +
    "JOIN homes h ON ar.home_id = h.id " +
    "ORDER BY ar.request_date DESC";

PreparedStatement ps = con.prepareStatement(sql);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin | Adoption Requests</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f9;
    margin:0;
    padding:20px;
}
table{
    width:100%;
    border-collapse:collapse;
    background:white;
}
th,td{
    padding:12px;
    border-bottom:1px solid #ddd;
    text-align:left;
}
th{
    background:#f1f1f1;
}
.approve{
    background:#2e7d32;
    color:white;
}
.reject{
    background:#c62828;
    color:white;
}
button{
    padding:6px 14px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
input[type=text]{
    padding:5px;
    width:140px;
}
.status-approved{ color:#2e7d32; font-weight:bold; }
.status-rejected{ color:#c62828; font-weight:bold; }
.status-pending{ color:#f57c00; font-weight:bold; }
</style>
</head>

<body>

<h2>Adoption Requests</h2>

<table>
<tr>
    <th>Resident</th>
    <th>Home</th>
    <th>Status</th>
    <th>Requested On</th>
    <th>Admin Remark</th>
    <th>Action</th>
</tr>

<%
while (rs.next()) {

    String status = rs.getString("status");
    String statusClass = "status-pending";

    if ("APPROVED".equals(status)) statusClass = "status-approved";
    if ("REJECTED".equals(status)) statusClass = "status-rejected";
%>

<tr>
    <td><%= rs.getString("resident_name") %></td>
    <td><%= rs.getString("home_name") %></td>

    <td class="<%= statusClass %>">
        <%= status %>
    </td>

    <td><%= rs.getTimestamp("request_date") %></td>

    <td>
        <%= rs.getString("admin_remark") == null ? "-" : rs.getString("admin_remark") %>
    </td>

    <td>
    <% if ("PENDING".equals(status)) { %>

        <!-- APPROVE FORM -->
        <form action="approveAdoption" method="post" style="display:inline;">
            <input type="hidden" name="requestId"
                   value="<%= rs.getInt("id") %>">
            <input type="text" name="remark"
                   placeholder="Approval remark">
            <button class="approve">Approve</button>
        </form>

        <!-- REJECT FORM -->
        <form action="rejectAdoption" method="post" style="display:inline;">
            <input type="hidden" name="requestId"
                   value="<%= rs.getInt("id") %>">
            <input type="text" name="remark"
                   placeholder="Rejection reason">
            <button class="reject">Reject</button>
        </form>

    <% } else { %>
        —
    <% } %>
    </td>
</tr>

<%
}
con.close();
%>

</table>

</body>
</html>
