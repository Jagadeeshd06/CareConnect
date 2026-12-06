<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <style>
        body { font-family: Arial; background:#eef; padding:20px; }
        .box { background:white; padding:20px; border-radius:6px; }
    </style>
</head>
<body>

<div class="box">
    <h2>User Dashboard</h2>
    <p>Welcome, <b>${sessionScope.userEmail}</b></p>

    <ul>
        <li>Browse Old Age Homes</li>
        <li>Browse Orphanages</li>
        <li>Contact / Apply</li>
    </ul>

    <a href="logout">Logout</a>
</div>

</body>
</html>
