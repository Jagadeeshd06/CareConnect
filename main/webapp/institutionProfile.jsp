<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Institution Profile</title>
</head>
<body>

<h2>Institution Profile Setup</h2>

<form action="institutionProfile" method="post">
    <input type="text" name="institutionName" placeholder="Institution Name" required><br><br>
    <input type="text" name="registrationNumber" placeholder="Registration Number"><br><br>
    <input type="text" name="address" placeholder="Address"><br><br>
    <input type="text" name="city" placeholder="City"><br><br>
    <input type="text" name="state" placeholder="State"><br><br>
    <input type="number" name="capacity" placeholder="Total Capacity"><br><br>
    <textarea name="facilities" placeholder="Facilities"></textarea><br><br>

    <button type="submit">Save Profile</button>
</form>

</body>
</html>
