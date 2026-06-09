<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
if(session.getAttribute("userEmail") == null){

    response.sendRedirect("login.jsp");
    return;
}

String userEmail =
(String) session.getAttribute("userEmail");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Your Cart | BookBazaar</title>

<link rel="stylesheet" href="style.css">

<style>

/* =========================
   PAGE
========================= */

body{

    margin:0;
    padding:0;
    font-family:Arial, sans-serif;

    background:
    linear-gradient(
    135deg,
    #eef2ff,
    #f8fafc
    );
}

.cart-container{

    width:90%;
    max-width:1300px;

    margin:auto;

    padding:40px 0;
}

.cart-title{

    font-size:42px;

    font-weight:bold;

    color:#111827;

    margin-bottom:35px;
}

/* =========================
   TOP BAR
========================= */

.top-bar{

    background:white;

    padding:20px 25px;

    border-radius:22px;

    margin-bottom:30px;

    display:flex;

    align-items:center;

    gap:15px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.06);
}



/* =========================
   BOOK GRID
========================= */

.book-grid{

    display:flex;

    flex-direction:column;

    gap:25px;
}

/* =========================
   CARD
========================= */

/* =========================
   BOOK GRID
========================= */

.book-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fill,minmax(320px,1fr));

    gap:30px;
}

/* =========================
   MODERN CARD
========================= */

.modern-card{

    background:white;

    border-radius:28px;

    overflow:hidden;

    box-shadow:
    0 12px 30px rgba(0,0,0,0.07);

    transition:0.3s;

    display:flex;

    flex-direction:column;

    height:100%;
}

.modern-card:hover{

    transform:translateY(-8px);
}

/* =========================
   BOOK IMAGE
========================= */

.modern-card img{

    width:100%;

    height:320px;

    object-fit:cover;

    display:block;
}

/* =========================
   CARD CONTENT
========================= */

.card-content{

    padding:24px;

    display:flex;

    flex-direction:column;

    flex:1;
}

/* =========================
   TITLE
========================= */

.card-content h2{

    margin:0;

    font-size:24px;

    color:#111827;

    min-height:60px;

    line-height:1.4;
}

/* =========================
   AUTHOR
========================= */

.author{

    margin-top:10px;

    color:#374151;

    font-size:16px;

    font-weight:600;
}

/* =========================
   DESCRIPTION
========================= */

.desc{

    margin-top:14px;

    color:#4b5563;

    line-height:1.7;

    font-size:15px;

    flex:1;

    overflow:hidden;

    display:-webkit-box;

    -webkit-line-clamp:4;

    -webkit-box-orient:vertical;
}

/* =========================
   PRICE
========================= */

.price{

    margin-top:18px;

    color:#16a34a;

    font-size:28px;

    font-weight:bold;
}

/* =========================
   QUANTITY
========================= */

.quantity{

    margin-top:10px;

    font-size:16px;

    color:#444;
}

/* =========================
   BUTTONS
========================= */

.action-buttons{

    margin-top:20px;
}

.remove-btn{

    width:100%;

    border:none;

    padding:14px;

    border-radius:14px;

    background:
    linear-gradient(
    135deg,
    #ef4444,
    #dc2626
    );

    color:white;

    font-size:16px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.remove-btn:hover{

    transform:translateY(-2px);
}


/* =========================
   CARD CHECKBOX
========================= */

.modern-card{

    position:relative;
}

/* checkbox container */

.card-checkbox{

    position:absolute;

    top:18px;

    left:18px;

    z-index:20;
}

/* actual checkbox */

.book-check{

    width:22px;

    height:22px;

    cursor:pointer;

    accent-color:#7c3aed;
}


/* =========================
   EMPTY CART
========================= */

.empty-cart{

    grid-column:1/-1;

    text-align:center;

    padding:100px;

    font-size:42px;

    color:#666;
}

/* =========================
   RESPONSIVE
========================= */

@media(max-width:768px){

    .book-grid{

        grid-template-columns:1fr;
    }

    .modern-card img{

        height:280px;
    }

    .card-content h2{

        font-size:22px;
    }
}
/* =========================
   CONTENT
========================= */

.card-content{

    flex:1;
}

.card-content h2{

    margin:0;

    font-size:32px;

    color:#111827;
}

.author{

    margin-top:10px;

    color:#6b7280;

    font-size:18px;
}

.desc{

    margin-top:15px;

    color:#4b5563;

    line-height:1.7;
}

.price{

    margin-top:20px;

    color:#16a34a;

    font-size:32px;

    font-weight:bold;
}

.quantity{

    margin-top:12px;

    font-size:18px;

    color:#444;
}

/* =========================
   BUTTONS
========================= */

.action-buttons{

    margin-top:20px;
}

.remove-btn{

    background:#ef4444;

    border:none;

    padding:12px 22px;

    border-radius:12px;

    color:white;

    font-size:16px;

    cursor:pointer;

    transition:0.3s;
}

.remove-btn:hover{

    background:#dc2626;
}

/* =========================
   EMPTY CART
========================= */

.empty-cart{

    text-align:center;

    padding:100px;

    font-size:42px;

    color:#666;
}

/* =========================
   SUMMARY
========================= */

.checkout-summary{

    margin-top:50px;

    background:#ffffff;

    border-radius:30px;

    padding:35px;

    box-shadow:
    0 12px 35px rgba(0,0,0,0.08);
}

/* TOP */

.summary-top{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:30px;
}

.summary-heading{

    margin:0;

    font-size:34px;

    color:#111;
}

.summary-text{

    margin-top:8px;

    color:#777;

    font-size:15px;
}

.summary-badge{

    width:75px;

    height:75px;

    border-radius:24px;

    background:linear-gradient(
    135deg,
    #7f5af0,
    #2cb67d
    );

    display:flex;

    align-items:center;

    justify-content:center;

    font-size:32px;

    color:white;
}

/* DETAILS */

.summary-details{

    display:flex;

    flex-direction:column;

    gap:16px;

    margin-bottom:30px;
}

.summary-item{

    display:flex;

    justify-content:space-between;

    align-items:center;

    background:#f7f8fc;

    padding:18px 22px;

    border-radius:18px;

    transition:0.3s;
}

.summary-item:hover{

    background:#eef2ff;
}

.summary-left{

    display:flex;

    align-items:center;

    gap:14px;

    font-size:17px;

    color:#333;
}

.summary-price{

    font-size:18px;

    font-weight:700;
}

/* SAVINGS */

.savings-row{

    background:#effff3;
}

.savings-price{

    color:#16a34a;

    font-weight:bold;

    font-size:18px;
}

/* GRAND TOTAL */

.grand-total-box{

    background:linear-gradient(
    135deg,
    #111827,
    #1f2937
    );

    color:white;

    border-radius:24px;

    padding:28px;

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:28px;
}

.grand-total-price{

    font-size:36px;

    font-weight:bold;
}

/* FEATURES */

.delivery-features{

    display:flex;

    gap:14px;

    flex-wrap:wrap;

    margin-bottom:30px;
}

.feature-pill{

    background:#f4f4f4;

    padding:14px 18px;

    border-radius:50px;

    font-size:15px;

    color:#444;
}

/* BUTTON */

.modern-checkout-btn{

    width:100%;

    border:none;

    padding:20px;

    border-radius:20px;

    background:linear-gradient(
    135deg,
    #ff6b6b,
    #ff8e53
    );

    color:white;

    font-size:22px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.modern-checkout-btn:hover{

    transform:translateY(-4px);
}

</style>

<script>

function toggleSelectAll(source){

    let checkboxes =
    document.getElementsByName("selectedBooks");

    for(let i=0; i<checkboxes.length; i++){

        checkboxes[i].checked =
        source.checked;
    }

    calculateTotal();
}

function calculateTotal(){

    let checkboxes =
    document.getElementsByName("selectedBooks");

    let itemsTotal = 0;

    for(let i=0; i<checkboxes.length; i++){

        if(checkboxes[i].checked){

            itemsTotal += parseFloat(
            checkboxes[i].dataset.price
            );
        }
    }

    let deliveryFee = 49;

    let packagingFee = 20;

    let gst = itemsTotal * 0.10;

    let discount = 0;

    if(itemsTotal > 1000){

        discount = 100;
    }

    let finalTotal =

    itemsTotal +

    deliveryFee +

    packagingFee +

    gst -

    discount;

    if(itemsTotal === 0){

        deliveryFee = 0;
        packagingFee = 0;
        gst = 0;
        finalTotal = 0;
    }

    document.getElementById("itemsTotal")
    .innerHTML =
    "₹ " + itemsTotal.toFixed(2);

    document.getElementById("deliveryFee")
    .innerHTML =
    "₹ " + deliveryFee.toFixed(2);

    document.getElementById("packagingFee")
    .innerHTML =
    "₹ " + packagingFee.toFixed(2);

    document.getElementById("gstAmount")
    .innerHTML =
    "₹ " + gst.toFixed(2);

    document.getElementById("discount")
    .innerHTML =
    "- ₹ " + discount.toFixed(2);

    document.getElementById("grandTotal")
    .innerHTML =
    "₹ " + finalTotal.toFixed(2);
}

window.onload = function(){

    let checkboxes =
    document.getElementsByName("selectedBooks");

    for(let i=0; i<checkboxes.length; i++){

        checkboxes[i].checked = true;
    }

    document.getElementById("selectAll")
    .checked = true;

    calculateTotal();
}

</script>

</head>

<body>

<div class="cart-container">

<h1 class="cart-title">

    🛒 Your Shopping Cart

</h1>

<form action="checkout.jsp"
      method="post">

<div class="top-bar">

    <input type="checkbox"

           id="selectAll"

           onclick="toggleSelectAll(this)"

           class="checkbox"

           checked>

    <b>Select All Items</b>

</div>

<div class="book-grid">

<%
boolean isEmpty = true;

try {

    Connection con =
    DBConnection.getConnection();

    PreparedStatement cartPs =

    con.prepareStatement(

    "SELECT c.quantity, b.* " +

    "FROM cart c " +

    "JOIN books b " +

    "ON c.book_id = b.id " +

    "WHERE c.user_email=?"
    );

    cartPs.setString(1, userEmail);

    ResultSet rs =
    cartPs.executeQuery();

    while(rs.next()){

        isEmpty = false;

        double price =
        rs.getDouble("price");

        int quantity =
        rs.getInt("quantity");
%>

<div class="modern-card">

    <!-- SINGLE CHECKBOX -->

    <div class="card-checkbox">

        <input type="checkbox"

               name="selectedBooks"

               value="<%= rs.getInt("id") %>"

               data-price="<%= price * quantity %>"

               onclick="calculateTotal()"

               class="book-check"

               checked>

    </div>

    <img src="<%= rs.getString("cover_url") != null

    ? rs.getString("cover_url")

    : "https://via.placeholder.com/300x400?text=No+Image" %>">

    <div class="card-content">

        <h2>
            <%= rs.getString("title") %>
        </h2>

        <p class="author">
            by <%= rs.getString("author") %>
        </p>

        <p class="desc">
            <%= rs.getString("description") %>
        </p>

        <div class="price">
            ₹ <%= price %>
        </div>

        <p class="quantity">
            Quantity:
            <b><%= quantity %></b>
        </p>

        <div class="action-buttons">

            <a href="RemoveFromCartController?id=<%= rs.getInt("id") %>">

                <button type="button"
                        class="remove-btn">

                    ❌ Remove

                </button>

            </a>

        </div>

    </div>

</div>

<%
    }

    rs.close();
    cartPs.close();
    con.close();

} catch(Exception e){

    out.println(e.getMessage());
}

if(isEmpty){
%>

<div class="empty-cart">

    🛒 Your Cart is Empty

</div>

<%
}
%>

</div>

<!-- SUMMARY -->

<div class="checkout-summary">

    <div class="summary-top">

        <div>

            <h2 class="summary-heading">
                Order Summary
            </h2>

            <p class="summary-text">
                Review your final payment
            </p>

        </div>

        <div class="summary-badge">

            🛍️

        </div>

    </div>

    <div class="summary-details">

        <div class="summary-item">

            <div class="summary-left">

                📚 Items Total

            </div>

            <span id="itemsTotal"
                  class="summary-price">

                ₹ 0.00

            </span>

        </div>

        <div class="summary-item">

            <div class="summary-left">

                🚚 Delivery Fee

            </div>

            <span id="deliveryFee"
                  class="summary-price">

                ₹ 0.00

            </span>

        </div>

        <div class="summary-item">

            <div class="summary-left">

                📦 Packaging Fee

            </div>

            <span id="packagingFee"
                  class="summary-price">

                ₹ 0.00

            </span>

        </div>

        <div class="summary-item">

            <div class="summary-left">

                🧾 GST (10%)

            </div>

            <span id="gstAmount"
                  class="summary-price">

                ₹ 0.00

            </span>

        </div>

        <div class="summary-item savings-row">

            <div class="summary-left">

                🎉 Discount

            </div>

            <span id="discount"
                  class="savings-price">

                - ₹ 0.00

            </span>

        </div>

    </div>

    <div class="grand-total-box">

        <div>

            <div>
                Grand Total
            </div>

            <small>
                Inclusive of all taxes
            </small>

        </div>

        <div id="grandTotal"
             class="grand-total-price">

            ₹ 0.00

        </div>

    </div>

    <div class="delivery-features">

        <div class="feature-pill">
            🚚 Fast Delivery
        </div>

        <div class="feature-pill">
            🔒 Secure Payment
        </div>

        <div class="feature-pill">
            💳 COD Available
        </div>

    </div>

    <button class="modern-checkout-btn">

        Place Order →

    </button>

</div>

</form>

</div>

</body>

</html>