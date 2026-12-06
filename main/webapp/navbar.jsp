<%@ page session="true" %>
<div style="background:#2c3e50; padding:12px; color:white;">
    <span style="font-weight:bold; font-size:18px;">
        CareConnect
    </span>

    <span style="margin-left:30px;">
        Welcome: ${sessionScope.userEmail}
    </span>

    <span style="float:right;">
        <a href="logout" style="color:white; margin-right:15px;">Logout</a>
    </span>
</div>
