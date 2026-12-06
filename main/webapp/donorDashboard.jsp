<%@ page session="true" %>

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
    <title>Donor Dashboard</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">Donor Dashboard</h2>

<!-- 🔍 LOCATION BASED SEARCH -->
<form action="searchHomes" method="get" style="margin:20px;">
    <input type="text" name="city"
           placeholder="Enter city (e.g. Tirupati)"
           style="padding:8px; width:200px;"
           required>
    <button type="submit" style="padding:8px;">Search Homes</button>
</form>

<div style="display:flex; gap:20px; margin:20px;">

    <div style="border:1px solid #ccc; padding:20px; width:220px;">
        <h3>Old Age Homes</h3>
        <p>View and donate</p>
        <a href="UI/All_Oldage_homes.html">View</a>
    </div>

    <div style="border:1px solid #ccc; padding:20px; width:220px;">
        <h3>Orphanages</h3>
        <p>Support children</p>
        <a href="UI/All_Orphanages.html">View</a>
    </div>

</div>

</body>
</html>
