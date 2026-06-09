<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%
if(session.getAttribute("userEmail") == null){
    response.sendRedirect("/user/login");
    return;
}

String email = (String) session.getAttribute("userEmail");

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"SELECT * FROM orders WHERE user_email=? ORDER BY order_date DESC"
);

ps.setString(1, email);

ResultSet rs = ps.executeQuery();
%>

<html>

<head>

<title>My Orders</title>

<style>

body{
    font-family: Arial;
    background: #f5f5f5;
    margin: 0;
}

.container{
    width: 90%;
    margin: auto;
    margin-top: 40px;
}

.page-title{
    text-align: center;
    margin-bottom: 30px;
    color: #333;
}

.order-card{

    background: white;

    padding: 25px;

    margin-bottom: 25px;

    border-radius: 18px;

    box-shadow: 0 4px 15px rgba(0,0,0,0.08);

    display: flex;

    gap: 25px;

    align-items: center;

    transition: 0.3s;
}

.order-card:hover{
    transform: translateY(-3px);
}

.book-image img{

    width: 130px;

    height: 180px;

    object-fit: cover;

    border-radius: 12px;
}

.order-details{
    flex: 1;
}

.book-title{

    margin-top: 0;

    margin-bottom: 12px;

    color: #222;

    font-size: 24px;
}

.price{

    color: #ff4d4d;

    font-size: 18px;

    font-weight: bold;
}

.status{

    color: green;

    font-weight: bold;
}

.track-btn{

    display: inline-block;

    margin-top: 15px;

    padding: 10px 18px;

    background: #6c63ff;

    color: white;

    text-decoration: none;

    border-radius: 8px;

    transition: 0.3s;
}

.track-btn:hover{
    background: #574bdb;
}

.no-orders{

    text-align: center;

    font-size: 20px;

    color: gray;

    margin-top: 100px;
}

.cover-url{

    color: #555;

    font-size: 13px;

    word-break: break-all;

    margin-top: 8px;
}

</style>

</head>

<body>

<div class="container">

<h1 class="page-title">📦 My Orders</h1>

<%
boolean hasOrders = false;

while(rs.next()){

hasOrders = true;
%>

<div class="order-card">

    <div class="book-image">

        <img src="<%= rs.getString("book_image") %>"
             alt="Book Image">

    </div>

    <div class="order-details">

        <h2 class="book-title">

            <%= rs.getString("book_name") %>

        </h2>

        <p class="price">

            ₹<%= rs.getDouble("book_price") %>

        </p>

      

        <p>

            <b>Order ID:</b>
            <%= rs.getInt("id") %>

        </p>

        <p>

            <b>Name:</b>
            <%= rs.getString("name") %>

        </p>

        <p>

            <b>Address:</b>
            <%= rs.getString("address") %>

        </p>

        <p>

            <b>Phone:</b>
            <%= rs.getString("phone") %>

        </p>

        <p>

            <b>Payment:</b>
            <%= rs.getString("payment_method") %>

        </p>

        <p>

            <b>Order Date:</b>
            <%= rs.getTimestamp("order_date") %>

        </p>

        <p class="status">

            Status:
            <%= rs.getString("status") %>

        </p>

        <a class="track-btn"
           href="/user/trackOrder?id=<%= rs.getInt("id") %>">

           Track Order

        </a>

    </div>

</div>

<%
}

if(!hasOrders){
%>

<div class="no-orders">

😔 No orders found

</div>

<%
}
%>

</div>

</body>

</html>