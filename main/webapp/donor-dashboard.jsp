<%@ page session="true" %>
<%@ page import="java.util.*" %>

<%
Integer userId = (Integer) session.getAttribute("userId");
if (userId == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Donor Dashboard | CareConnect</title>

    <style>
        body{
            font-family: Arial;
            background:#f4f6f9;
            margin:0;
        }
        .container{
            max-width:900px;
            margin:40px auto;
            background:white;
            padding:30px;
            border-radius:12px;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);
        }
        table{
            width:100%;
            border-collapse:collapse;
            margin-top:20px;
        }
        th, td{
            padding:12px;
            border-bottom:1px solid #ddd;
        }
        th{ background:#f1f1f1; }
        .pending{ color:#f57c00; font-weight:bold; }
        .approved{ color:#2e7d32; font-weight:bold; }
        .rejected{ color:#d32f2f; font-weight:bold; }
    </style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<div class="container">

    <h2>My Adoption Requests</h2>

    <table>
        <tr>
            <th>Resident</th>
            <th>Home</th>
            <th>Status</th>
            <th>Requested On</th>
        </tr>

        <%
        List<Map<String,Object>> requests =
            (List<Map<String,Object>>) request.getAttribute("requests");

        if (requests == null || requests.isEmpty()) {
        %>
            <tr>
                <td colspan="4">No adoption requests yet.</td>
            </tr>
        <%
        } else {
            for (Map<String,Object> row : requests) {
                String status = (String) row.get("status");
        %>
            <tr>
                <td><%= row.get("resident") %></td>
                <td><%= row.get("home") %></td>
                <td class="<%= status.toLowerCase() %>">
                    <%= status %>
                </td>
                <td><%= row.get("date") %></td>
            </tr>
        <%
            }
        }
        %>

    </table>

</div>

</body>
</html>
