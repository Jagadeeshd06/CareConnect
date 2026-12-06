<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Donation Confirmation</title>
<style>
body{font-family:Arial;background:#f5f5f5;}
.box{
    background:white;
    width:400px;
    margin:80px auto;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
}
input,button{
    width:100%;
    padding:12px;
    margin-top:10px;
}
button{
    background:#1976d2;
    color:white;
    border:none;
    border-radius:20px;
}
</style>
</head>
<body>

<div class="box">
<h2>Confirm Your Donation</h2>

<form action="SaveDonationServlet" method="post">
    <input type="text" name="donorName" placeholder="Your Name" required>
    <input type="text" name="phone" placeholder="Phone Number" required>
    <input type="number" name="amount" placeholder="Amount Donated" required>
    <input type="text" name="utr" placeholder="Transaction / UTR ID" required>

    <button type="submit">Submit Donation</button>
</form>
</div>

</body>
</html>
