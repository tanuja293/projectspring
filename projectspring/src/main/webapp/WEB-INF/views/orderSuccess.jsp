<%@ page contentType="text/html;charset=UTF-8" %>

<%
if(session.getAttribute("userEmail") == null){
    response.sendRedirect("/user/login");
    return;
}
%>

<html>

<head>

<title>Order Success</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#dbeafe,#f0fdf4);
    overflow:hidden;
}

.success-container{
    background:white;
    padding:50px;
    width:500px;
    text-align:center;
    border-radius:25px;
    box-shadow:0 8px 25px rgba(0,0,0,0.12);
    animation:pop 0.6s ease;
}

@keyframes pop{

    from{
        transform:scale(0.7);
        opacity:0;
    }

    to{
        transform:scale(1);
        opacity:1;
    }
}

.checkmark{
    font-size:90px;
    color:#22c55e;
    margin-bottom:20px;
}

.success-title{
    font-size:38px;
    color:#222;
    margin-bottom:15px;
}

.success-text{
    color:#666;
    font-size:18px;
    line-height:1.7;
    margin-bottom:30px;
}

.order-box{
    background:#f8fafc;
    padding:18px;
    border-radius:15px;
    margin-bottom:30px;
    color:#444;
    line-height:1.8;
}

.btn-group{
    display:flex;
    gap:20px;
    justify-content:center;
}

.btn{
    padding:15px 28px;
    border:none;
    border-radius:12px;
    font-size:17px;
    cursor:pointer;
    transition:0.3s;
    text-decoration:none;
    color:white;
}

.home-btn{
    background:#3b82f6;
}

.home-btn:hover{
    background:#2563eb;
}

.shop-btn{
    background:#22c55e;
}

.shop-btn:hover{
    background:#16a34a;
}

</style>

</head>

<body>

<div class="success-container">

    <div class="checkmark">
        ✅
    </div>

    <div class="success-title">
        Order Placed Successfully!
    </div>

    <div class="success-text">

        Thank you for shopping with us.
        Your books will be delivered soon.

    </div>

    <div class="order-box">

        📦 Estimated Delivery:
        <b>3 - 5 Business Days</b>

        <br>

        💳 Payment Method:
        <b>Cash on Delivery</b>

        <br>

        📚 Happy Reading!

    </div>

    <div class="btn-group">

        <a href="/user/home" class="btn home-btn">

            🏠 Go To Home

        </a>


    </div>

</div>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
String email = (String) session.getAttribute("userEmail");

String name = request.getParameter("name");
String address = request.getParameter("address");
String phone = request.getParameter("phone");
String paymentMethod = request.getParameter("paymentMethod");

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"INSERT INTO orders(user_email,name,address,phone,payment_method,status) VALUES(?,?,?,?,?,?)"
);

ps.setString(1, email);
ps.setString(2, name);
ps.setString(3, address);
ps.setString(4, phone);
ps.setString(5, paymentMethod);
ps.setString(6, "Order Placed");

ps.executeUpdate();
%>

</body>

</html>