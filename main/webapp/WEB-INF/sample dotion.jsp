donate.jsp
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<title>Donate | CareConnect</title>

<style>
body{
    font-family: Arial;
    background:#f5f5f5;
}
.container{
    max-width:500px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 16px rgba(0,0,0,0.15);
}
input{
    width:100%;
    padding:12px;
    margin:15px 0;
    border-radius:6px;
    border:1px solid #ccc;
}
button{
    background:#2e7d32;
    color:white;
    border:none;
    padding:12px 24px;
    border-radius:30px;
    cursor:pointer;
    width:100%;
}
.qr-box{
    text-align:center;
    margin-top:25px;
    display:none;
}
.qr-box img{
    width:220px;
}
</style>
</head>

<body>

<div class="container">
    <h2>Donate to <%= request.getParameter("homeName") %></h2>

    <form onsubmit="showQR(); return false;">
        <input type="number" id="amount"
               placeholder="Enter donation amount"
               required>

        <button type="submit">Donate</button>
    </form>

    <!-- QR SECTION -->
    <div class="qr-box" id="qrBox">
        <h3>Scan & Pay</h3>
        <img id="qrImage">
        <p id="upiText"></p>
    </div>
</div>

<script>
function showQR(){
    let amount = document.getElementById("amount").value;
    let qr = document.getElementById("qrImage");
    let text = document.getElementById("upiText");

    let upi = "";

    if(amount <= 10000){
        upi = "8019401692-2@ybl";
    }else if(amount <= 100000){
        upi = "8019401692-6@ybl";
    }else{
        upi = "8019401692-4@ybl";
    }

    qr.src =
      "https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=upi://pay?pa="
      + upi + "&am=" + amount;

    text.innerHTML = "<b>UPI ID:</b> " + upi;

    document.getElementById("qrBox").style.display = "block";
}
</script>

</body>
</html>
