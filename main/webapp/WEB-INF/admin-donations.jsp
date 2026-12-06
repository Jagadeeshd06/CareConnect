<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Donation Report</title>
<style>
table{border-collapse:collapse;width:90%;margin:40px auto;}
th,td{border:1px solid #ccc;padding:10px;text-align:center;}
th{background:#1976d2;color:white;}
</style>
</head>
<body>

<h2 style="text-align:center;">Donation Report</h2>

<table>
<tr>
<th>Donor</th>
<th>Phone</th>
<th>Amount</th>
<th>UTR</th>
<th>Date</th>
</tr>

<%
List<String[]> list = (List<String[]>)request.getAttribute("donations");
for(String[] d : list){
%>
<tr>
<td><%=d[0]%></td>
<td><%=d[1]%></td>
<td>₹<%=d[2]%></td>
<td><%=d[3]%></td>
<td><%=d[4]%></td>
</tr>
<% } %>

</table>

</body>
</html>
