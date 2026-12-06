<!DOCTYPE html>
<html>
<head>
    <title>Register - CareConnect</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f4f7;
        }

        .container {
            width: 600px;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        h3 {
            margin-top: 20px;
            color: #2980b9;
        }

        .row {
            display: flex;
            gap: 15px;
        }

        .row input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #2980b9;
            color: white;
            border: none;
            font-size: 16px;
            margin-top: 15px;
            cursor: pointer;
        }

        button:hover {
            background: #1f6391;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>CareConnect Registration</h2>

    <form action="register" method="post">

        <!-- BASIC DETAILS -->
        <h3>Basic Details</h3>
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>

        <div class="row">
            <input type="password" name="password" placeholder="Password" required>
            <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
        </div>

       <select name="role" required>
    <option value="">Select Role</option>
    <option value="ADMIN">Admin</option>
    <option value="OLDAGE_HOME">Old Age Home</option>
    <option value="ORPHANAGE">Orphanage</option>
    <option value="DONOR">Donor</option>
</select>


        <!-- CONTACT DETAILS -->
        <h3>Contact and Location</h3>
        <input type="text" name="mobile" placeholder="Mobile Number" required>
        <input type="text" name="address" placeholder="Address">

        <div class="row">
            <input type="text" name="city" placeholder="City">
            <input type="text" name="district" placeholder="District">
        </div>

        <div class="row">
            <input type="text" name="state" placeholder="State">
            <input type="text" name="pincode" placeholder="Pincode">
        </div>

        <!-- PERSONAL INFO -->
        <h3>Personal Information</h3>

        <div class="row">
            <select name="gender">
                <option value="">Gender</option>
                <option>Male</option>
                <option>Female</option>
                <option>Other</option>
            </select>

            <input type="date" name="dob">
        </div>

        <button type="submit">Register</button>

    </form>
</div>

</body>
</html>
