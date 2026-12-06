<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Institution Profile</title>
    <style>
        body { font-family: Arial; background:#eef2f3; }
        .container { width:600px; margin:30px auto; background:white; padding:20px; }
        input, textarea, button { width:100%; padding:10px; margin:8px 0; }
    </style>
</head>
<body>

<div class="container">
    <h2>Complete Institution Profile</h2>

    <form action="institutionProfile" method="post">
        <input type="text" name="institutionName" placeholder="Institution Name" required>
        <input type="text" name="registrationNumber" placeholder="Registration Number">
        <input type="text" name="address" placeholder="Address">
        <input type="text" name="city" placeholder="City">
        <input type="text" name="state" placeholder="State">
        <input type="number" name="capacity" placeholder="Total Capacity">
        <textarea name="facilities" placeholder="Facilities"></textarea>

        <button type="submit">Save Profile</button>
    </form>
</div>

</body>
</html>
