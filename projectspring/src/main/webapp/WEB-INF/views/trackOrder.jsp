<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
String id = request.getParameter("id");

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"SELECT * FROM orders WHERE id=?"
);

ps.setInt(1, Integer.parseInt(id));

ResultSet rs = ps.executeQuery();

if(rs.next()){

String status = rs.getString("status");
%>

<html>

<head>

<title>Track Order</title>

<style>

body{
    font-family:Arial;
    background:#f5f5f5;
}

.container{
    width:600px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.step{
    padding:15px;
    margin:15px 0;
    border-radius:10px;
    background:#e8f5e9;
    font-weight:bold;
}

.active{
    background:#6c63ff;
    color:white;
}

</style>

</head>

<body>

<div class="container">

<h1>🚚 Track Your Order</h1>

<h2>Order ID: <%= rs.getInt("id") %></h2>

<div class="step <%= status.equals("Order Placed") ? "active" : "" %>">
    ✅ Order Placed
</div>

<div class="step <%= status.equals("Packed") ? "active" : "" %>">
    📦 Packed
</div>

<div class="step <%= status.equals("Shipped") ? "active" : "" %>">
    🚚 Shipped
</div>

<div class="step <%= status.equals("Out for Delivery") ? "active" : "" %>">
    🏠 Out for Delivery
</div>

<div class="step <%= status.equals("Delivered") ? "active" : "" %>">
    🎉 Delivered
</div>

<h3>
Current Status:
<%= status %>
</h3>

</div>

</body>

</html>

<%
}
%>