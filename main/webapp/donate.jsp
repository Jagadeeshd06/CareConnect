<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donate</title>
</head>
<body>

<jsp:include page="navbar.jsp" />

<h2 style="margin:20px;">Make a Donation</h2>

<form action="donate" method="post" style="margin:20px; width:300px;">

    <input type="hidden" name="institutionId"
           value="<%= request.getParameter("institutionId") %>" />

    <label>Donation Type</label><br>
    <select name="donationType" style="width:100%;" required>
        <option value="MONEY">Money</option>
        <option value="ITEMS">Items</option>
    </select><br><br>

    <label>Amount (if money)</label><br>
    <input type="number" name="amount" step="0.01" style="width:100%;"><br><br>

    <label>Item Description (if items)</label><br>
    <input type="text" name="itemDescription" style="width:100%;"><br><br>

    <button type="submit">Donate</button>
</form>

</body>
</html>