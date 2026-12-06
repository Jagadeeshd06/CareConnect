<!DOCTYPE html>
<html>
<head>
    <title>Add Resident</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">Add Resident</h2>

<form action="addResident" method="post" style="margin:20px; width:300px;">

    <label>Name</label><br>
    <input type="text" name="name" required><br><br>

    <label>Age</label><br>
    <input type="number" name="age" required><br><br>

    <label>Gender</label><br>
    <select name="gender">
        <option>Male</option>
        <option>Female</option>
    </select><br><br>

    <button type="submit">Save</button>
</form>

</body>
</html>
