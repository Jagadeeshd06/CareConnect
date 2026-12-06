<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donations Received</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">Donations Received</h2>

<table border="1" cellpadding="10" style="margin:20px;">
    <tr>
        <th>Donor Email</th>
        <th>Type</th>
        <th>Amount</th>
        <th>Items</th>
        <th>Date</th>
    </tr>

<%
    List<String[]> list = (List<String[]>) request.getAttribute("donations");

    if (list != null && !list.isEmpty()) {
        for (String[] row : list) {
%>
    <tr>
        <td><%= row[0] %></td>
        <td><%= row[1] %></td>
        <td><%= row[2] != null ? row[2] : "-" %></td>
        <td><%= row[3] != null ? row[3] : "-" %></td>
        <td><%= row[4] %></td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="5">No donations received yet</td>
    </tr>
<%
    }
%>

</table>

<div style="margin:20px;">
    <a href="adminDashboard.jsp">⬅ Back to Dashboard</a>
</div>

</body>
</html>
