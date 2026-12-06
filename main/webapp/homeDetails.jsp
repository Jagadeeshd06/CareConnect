<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Home Details</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<%
    Map<String,String> home =
        (Map<String,String>) request.getAttribute("home");

    List<String> photos =
        (List<String>) request.getAttribute("photos");

    List<Map<String,String>> residents =
        (List<Map<String,String>>) request.getAttribute("residents");
%>

<!-- HOME NAME -->
<h2 style="margin:20px;"><%= home.get("name") %></h2>

<!-- BANNER -->
<% if (photos != null && !photos.isEmpty()) { %>
    <img src="<%= photos.get(0) %>" width="100%" height="300">
<% } %>

<!-- ABOUT -->
<div style="margin:20px;">
    <h3>About</h3>
    <p><%= home.get("description") %></p>
    <p>
        <b>Location:</b>
        <%= home.get("city") %>, <%= home.get("state") %>
    </p>
</div>

<!-- RESIDENTS -->
<div style="margin:20px;">
    <h3>Our Residents</h3>

    <div style="display:flex; gap:20px; flex-wrap:wrap;">
    <%
        if (residents != null && !residents.isEmpty()) {
            for (Map<String,String> r : residents) {
    %>
        <div style="border:1px solid #ccc; padding:10px; width:150px;">
            <% if (r.get("photo") != null) { %>
                <img src="<%= r.get("photo") %>" width="100%" height="120">
            <% } %>
            <p><b><%= r.get("name") %></b></p>
            <p>Age: <%= r.get("age") %></p>
        </div>
    <%
            }
        } else {
    %>
        <p>No residents data available</p>
    <%
        }
    %>
    </div>
</div>

<!-- DONATE BUTTON -->
<div style="position:fixed; bottom:20px; right:20px;">
    <a href="donate.jsp?institutionId=<%= home.get("id") %>"
       style="padding:15px; background:red; color:white; text-decoration:none;">
        ❤️ Donate
    </a>
</div>

</body>
</html>
