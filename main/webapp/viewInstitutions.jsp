<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Institutions List</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">
    <%= request.getAttribute("type") %> List
</h2>

<div style="display:flex; flex-wrap:wrap; gap:20px; margin:20px;">

<%
    List<String[]> list = (List<String[]>) request.getAttribute("institutions");

    if (list != null && !list.isEmpty()) {
        for (String[] row : list) {
%>
    <div style="border:1px solid #ccc; padding:20px; width:250px;">
        <h3>
   			<a href="homeDetails?id=<%= row[0] %>">
       		<%= row[1] %>
   			</a>
		</h3>

        <p><b>City:</b> <%= row[2] %></p>
        <p><b>State:</b> <%= row[3] %></p>
        <p><b>Facilities:</b> <%= row[4] %></p>

        <a href="donate.jsp?institutionId=<%= row[0] %>">
            Donate
        </a>
    </div>
<%
        }
    } else {
%>
    <p style="margin:20px;">No institutions found</p>
<%
    }
%>

</div>

<div style="margin:20px;">
    <a href="donorDashboard.jsp">⬅ Back to Dashboard</a>
</div>

</body>
</html>
