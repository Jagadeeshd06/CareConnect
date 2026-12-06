<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donor Profile</title>
    <style>
        body { font-family: Arial; background:#f2f2f2; }
        .container { width:500px; margin:40px auto; background:white; padding:20px; }
        select, input, button { width:100%; padding:10px; margin:8px 0; }
    </style>
</head>
<body>

<div class="container">
    <h2>Donor Profile Setup</h2>

    <form action="donorProfile" method="post">
        <select name="donorType" required>
            <option value="">Donor Type</option>
            <option value="INDIVIDUAL">Individual</option>
            <option value="ORGANIZATION">Organization</option>
        </select>

        <select name="preferredDonation">
            <option value="">Preferred Donation</option>
            <option value="MONEY">Money</option>
            <option value="FOOD">Food</option>
            <option value="CLOTHES">Clothes</option>
            <option value="MEDICINE">Medicine</option>
        </select>

        <input type="text" name="city" placeholder="City">

        <button type="submit">Save Profile</button>
    </form>
</div>

</body>
</html>
