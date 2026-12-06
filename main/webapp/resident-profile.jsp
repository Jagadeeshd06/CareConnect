<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
<title>Resident Profile</title>

<style>
body{ font-family:Arial; background:#f4f6f9; }
.container{
    max-width:900px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:12px;
}
img{ width:220px; border-radius:10px; }
.adopt-btn{
    padding:12px 26px;
    background:#2e7d32;
    color:white;
    border:none;
    border-radius:25px;
    cursor:pointer;
}
.locked{
    color:#c62828;
    font-weight:bold;
}
.contact-box{
    margin-top:20px;
    padding:15px;
    background:#e8f5e9;
    border-radius:10px;
}
</style>
</head>

<body>

<div class="container">

<h2>${name}</h2>

<img src="UI/images/${photo}"
     onerror="this.src='UI/images/default-resident.jpg'">

<p><b>Age:</b> ${age}</p>
<p><b>Medical Needs:</b> ${medical}</p>

<p><b>About:</b><br>${story}</p>

<hr>

<%
Boolean adopted = (Boolean) request.getAttribute("adopted");
Integer donorId = (Integer) session.getAttribute("userId");
Boolean alreadyRequested = (Boolean) request.getAttribute("alreadyRequested");
%>

<% if(adopted != null && adopted){ %>

    <p class="locked">❤️ Already Adopted</p>

    <div class="contact-box">
        <h4>Contact Home Owner</h4>
        <p>📞 Phone: +91 98765 43210</p>
        <p>💬 WhatsApp: +91 98765 43210</p>
        <p>📧 Email: careconnect@gmail.com</p>
    </div>

<% } else if(alreadyRequested != null && alreadyRequested){ %>

    <p class="locked">⏳ Adoption request already sent</p>

<% } else if(donorId != null){ %>

    <form action="/CareConnect/requestAdoption" method="post">
        <input type="hidden" name="residentId" value="${id}">
        <input type="hidden" name="homeId" value="${institutionId}">
        <button class="adopt-btn">Adopt</button>
    </form>

<% } else { %>

    <p>Please <a href="/CareConnect/login.jsp">login</a> to adopt</p>

<% } %>

</div>

</body>
</html>
