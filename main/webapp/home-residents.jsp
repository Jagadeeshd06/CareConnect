<%@ page import="java.util.*" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
<title>Residents</title>

<style>
body{
    font-family:Arial;
    background:#f4f6f9;
}
.container{
    max-width:1000px;
    margin:40px auto;
}
.resident-card{
    display:flex;
    gap:20px;
    background:white;
    padding:20px;
    border-radius:12px;
    margin-bottom:20px;
    box-shadow:0 6px 16px rgba(0,0,0,0.1);
}
.resident-card img{
    width:160px;
    height:160px;
    object-fit:cover;
    border-radius:12px;
}
.actions{
    margin-top:10px;
}
.view-btn, .adopt-btn{
    padding:8px 16px;
    border-radius:20px;
    text-decoration:none;
    color:white;
    margin-right:10px;
}
.view-btn{ background:#1976d2; }
.adopt-btn{ background:#2e7d32; }
.adopted{
    color:#c62828;
    font-weight:bold;
}
</style>
</head>

<body>

<div class="container">
<h2>Residents</h2>

<%
List<Map<String,Object>> residents =
    (List<Map<String,Object>>) request.getAttribute("residents");

if (residents == null || residents.isEmpty()) {
%>
    <p>No residents available.</p>
<%
} else {
    for (Map<String,Object> r : residents) {
        boolean adopted = (Boolean) r.get("adopted");
%>

<div class="resident-card">
    <img src="UI/images/<%= r.get("photo") %>"
         onerror="this.src='UI/images/default-resident.jpg'">

    <div>
        <h3><%= r.get("name") %></h3>
        <p><b>Age:</b> <%= r.get("age") %></p>
        <p><b>Gender:</b> <%= r.get("gender") %></p>

        <div class="actions">
            <a class="view-btn"
               href="residentProfile?id=<%= r.get("id") %>">
               View Profile
            </a>

            <% if (!adopted) { %>
                <a class="adopt-btn"
                   href="residentProfile?id=<%= r.get("id") %>">
                   Adopt
                </a>
            <% } else { %>
                <span class="adopted">Already Adopted</span>
            <% } %>
        </div>
    </div>
</div>

<%
    }
}
%>

</div>

</body>
</html>