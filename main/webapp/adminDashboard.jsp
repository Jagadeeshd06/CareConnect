<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">Institution Admin Dashboard</h2>
<div style="border:1px solid #ccc; padding:20px; width:220px;">
    <h3>Residents</h3>
    <p>Manage people in home</p>
    <a href="viewResidents">Manage</a>
</div>
<div style="display:flex; gap:20px; margin:20px;">
    <div style="border:1px solid #ccc; padding:20px; width:220px;">
        <h3>Institution Profile</h3>
        <p>View institution details</p>
    </div>
    <div style="border:1px solid #ccc; padding:20px; width:220px;">
        <h3>Donations</h3>
        <p>View donations received</p>
        <a href="viewDonations">View</a>
    </div>
    <div style="border:1px solid #ccc; padding:20px; width:220px;">
        <h3>Residents</h3>
        <p>Manage residents</p>
    </div>
</div>

</body>
</html>
