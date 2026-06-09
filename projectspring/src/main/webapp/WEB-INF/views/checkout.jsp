<%@ page contentType="text/html;charset=UTF-8" %>

<%
if(session.getAttribute("userEmail") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>

<head>

<title>Checkout</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#74ebd5,#acb6e5);
}

.checkout-box{

    width:420px;

    margin:70px auto;

    padding:25px;

    background:white;

    border-radius:18px;

    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

h2{

    text-align:center;

    margin-bottom:20px;

    color:#333;
}

input,
select{

    width:100%;

    padding:12px;

    margin:10px 0;

    border:1px solid #ddd;

    border-radius:10px;

    font-size:14px;

    box-sizing:border-box;
}

input:focus,
select:focus{

    border-color:#4facfe;

    outline:none;

    box-shadow:0 0 8px rgba(79,172,254,0.4);
}

.btn{

    width:100%;

    padding:12px;

    margin-top:15px;

    background:#6c63ff;

    color:white;

    border:none;

    border-radius:10px;

    font-size:16px;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    background:#574bdb;
}

</style>

</head>

<body>

<div class="checkout-box">

    <h2>🛒 Checkout</h2>

    <form action="/user/orderSuccess" method="post">

        <input type="text"
               name="name"
               placeholder="Full Name"
               required>

        <input type="text"
               name="address"
               placeholder="Address"
               required>

        <input type="text"
               name="phone"
               placeholder="Phone Number"
               required>

        <select name="paymentMethod" required>

            <option value="">
                Select Payment Method
            </option>

            <option value="Cash on Delivery">
                Cash on Delivery
            </option>

            <option value="UPI">
                UPI
            </option>

            <option value="Card">
                Card
            </option>

        </select>

        <button type="submit" class="btn">

            Place Order

        </button>

    </form>

</div>

</body>

</html>