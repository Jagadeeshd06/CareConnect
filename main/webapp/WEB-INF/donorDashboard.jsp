<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donor Dashboard</title>
    <style>
        body { font-family: Arial; background:#f9f9f9; padding:20px; }
        .box { background:white; padding:20px; border-radius:6px; }
    </style>
</head>
<body>

<div class="box">
    <h2>Donor Dashboard</h2>
    <p>Welcome, <b>${sessionScope.userEmail}</b></p>

    <ul>
        <li>View Institutions</li>
        <li>Make a Donation</li>
        <li>Donation History</li>
    </ul>

    <a href="logout">Logout</a>
</div>

</body>
</html>
