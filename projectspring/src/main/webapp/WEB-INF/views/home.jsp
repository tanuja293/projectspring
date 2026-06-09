<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%
if(session.getAttribute("userEmail") == null){
    response.sendRedirect("/user/login");
    return;
}

String username = (String) session.getAttribute("username");
if(username == null) username = "User";

String userEmail = (String) session.getAttribute("userEmail");
%>

<html>

<head>

<title>BookBazaar</title>

<link rel="stylesheet" href="style.css">

<style>

/* ================= NAVBAR ================= */

.navbar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:18px 40px;

    background:white;

    box-shadow:0 4px 15px rgba(0,0,0,0.08);

    position:sticky;

    top:0;

    z-index:100;
}

.logo{

    font-size:28px;

    font-weight:bold;

    color:#7c3aed;
}

.nav-links{

    display:flex;

    align-items:center;

    gap:18px;
}

.nav-links a{

    text-decoration:none;

    color:#333;

    font-weight:bold;
}

.welcome-user{

    background:#ede9fe;

    padding:10px 15px;

    border-radius:10px;

    color:#5b21b6;

    font-weight:bold;
}

.logout-btn{

    background:#ff4d6d;

    color:white !important;

    padding:10px 18px;

    border-radius:10px;

    text-decoration:none;
}

.logout-btn:hover{

    background:#e63956;
}

/* ================= SEARCH ================= */

.search-container{

    display:flex;

    justify-content:center;

    margin:30px 0;
}

.search-box input{

    width:350px;

    padding:12px;

    border-radius:10px;

    border:1px solid #ccc;

    font-size:15px;
}

.search-box button{

    padding:12px 18px;

    border:none;

    background:#7c3aed;

    color:white;

    border-radius:10px;

    margin-left:10px;

    cursor:pointer;

    font-weight:bold;
}

/* ================= BOOK GRID ================= */

.book-grid{

    display:grid;

    grid-template-columns:repeat(auto-fill, minmax(260px, 1fr));

    gap:25px;

    padding:30px;
}

.modern-card{

    background:white;

    border-radius:20px;

    overflow:hidden;

    box-shadow:0 10px 25px rgba(0,0,0,0.08);

    display:flex;

    flex-direction:column;

    width:100%;

    height:700px;

    transition:0.3s;
}

.modern-card:hover{

    transform:translateY(-8px);
}

.modern-card img{

    width:100%;

    height:260px;

    object-fit:cover;

    flex-shrink:0;
}

.card-content{

    padding:18px;

    display:flex;

    flex-direction:column;

    flex:1;
}

.card-content h2{

    font-size:20px;

    margin:0;

    color:#222;

    min-height:50px;

    line-height:1.4;

    overflow:hidden;
}

.author{

    font-size:14px;

    color:#555;

    margin-top:8px;

    min-height:20px;
}

.desc{

    font-size:14px;

    color:#666;

    margin-top:12px;

    line-height:1.6;

    height:70px;

    overflow:hidden;

    display:-webkit-box;

    -webkit-line-clamp:3;

    -webkit-box-orient:vertical;
}

.bottom-row{

    margin-top:auto;

    display:flex;

    justify-content:space-between;

    align-items:center;
}

.read-btn{

    margin-top:15px;

    width:100%;

    padding:12px;

    border:none;

    background:#111827;

    color:white;

    border-radius:10px;

    cursor:pointer;

    font-weight:bold;

    flex-shrink:0;
}

.read-btn:hover{

    background:black;
}

.cart-btn{
    background:#7c3aed;
    color:white;
    text-decoration:none;
    padding:10px 18px;
    border-radius:10px;
    font-weight:bold;
    display:inline-block;
    transition:0.3s;
}

.cart-btn:hover{
    background:#6d28d9;
}

/* ================= POPUP ================= */

.popup-overlay{

    position:fixed;

    top:0;
    left:0;

    width:100%;
    height:100%;

    background:rgba(0,0,0,0.7);

    display:none;

    justify-content:center;

    align-items:center;

    z-index:999;
}

.popup-box{

    background:white;

    width:420px;

    padding:25px;

    border-radius:20px;

    position:relative;

    text-align:center;
}

.popup-box img{

    width:220px;

    height:300px;

    object-fit:cover;

    border-radius:12px;
}

.popup-box h2{

    margin-top:15px;
}

.popup-box p{

    margin-top:10px;

    color:#444;
}

.close-btn{

    position:absolute;

    top:15px;
    right:20px;

    font-size:22px;

    cursor:pointer;
}

body{

    background:#f5f5f5;

    margin:0;

    font-family:Arial;
}

</style>

</head>

<body class="home-page">

<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">📚 BookBazaar</div>

    <div class="nav-links">
    

        <a href="/user/home">Home</a>

        <a href="/user/addBook">Sell</a>

        <a href="/user/profile">Profile</a>

        <a href="/user/cart">Cart</a>
        <a href="/user/myOrders">My Orders</a>

        <span class="welcome-user">

            👋 Welcome, <%= username %>

        </span>

        <a href="LogoutController" class="logout-btn">

            Logout

        </a>

    </div>

</div>

<%
String added = request.getParameter("added");
if("true".equals(added)){
%>

<div style="
width:80%;
margin:20px auto;
padding:15px;
background:#dcfce7;
color:#166534;
border-radius:10px;
text-align:center;
font-weight:bold;">
    ✅ Book added to cart successfully!
</div>

<%
}
%>

<!-- TAGLINE -->

<div style="text-align:center;margin-top:25px;">

    <h2>

        Buy, Sell & Discover Second-Hand Books 📚✨

    </h2>

</div>

<!-- SEARCH -->

<div class="search-container">

    <form class="search-box">

        <input type="text"
               id="searchInput"
               placeholder="Search books by title or author...">

        <button type="button" onclick="filterBooks()">

            Search

        </button>

    </form>

</div>

<!-- BOOK GRID -->

<div class="book-grid">

<%

try{

    Connection con = DBConnection.getConnection();

    PreparedStatement ps =
    con.prepareStatement("SELECT * FROM books ORDER BY id DESC");

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        int id = rs.getInt("id");

        String title = rs.getString("title");

        String author = rs.getString("author");

        String desc = rs.getString("description");

        String img = rs.getString("cover_url");

        if(img == null || img.equals("")){

            img = "https://via.placeholder.com/300x400?text=No+Image";
        }

%>

<div class="modern-card book-card"
     data-title="<%= title.toLowerCase() %>"
     data-author="<%= author.toLowerCase() %>">

    <img src="<%= img %>">

    <div class="card-content">

        <h2><%= title %></h2>

        <p class="author">

            by <%= author %>

        </p>

        <p class="desc">

            <%= desc %>

        </p>

        <div class="bottom-row">

    <div class="price">
        ₹ <%= rs.getDouble("price") %>
    </div>

    <a href="${pageContext.request.contextPath}/user/AddToCartController?id=<%= id %>"
       class="cart-btn">
        🛒 Add
    </a>

</div>

        <button class="read-btn"

            onclick="openPopup(
                '<%= title.replace("'", "\\'") %>',
                '<%= author.replace("'", "\\'") %>',
                '<%= desc.replace("'", "\\'") %>',
                '<%= img %>',
                '<%= rs.getDouble("price") %>'
            )">

            Read More

        </button>

    </div>

</div>

<%

    }

    rs.close();

    ps.close();

    con.close();

}catch(Exception e){

    out.println(e.getMessage());
}

%>

</div>

<!-- POPUP -->

<div id="bookPopup" class="popup-overlay">

    <div class="popup-box">

        <span class="close-btn"

              onclick="closePopup()">

              ✖

        </span>

        <img id="popupImg">

        <h2 id="popupTitle"></h2>

        <p id="popupAuthor"></p>

        <p id="popupDesc"></p>

        <h3 id="popupPrice"></h3>

    </div>

</div>

<script>

/* ================= SEARCH ================= */

function filterBooks(){

    let input =
    document.getElementById("searchInput")
    .value
    .toLowerCase()
    .trim();

    let cards =
    document.getElementsByClassName("book-card");

    for(let i=0;i<cards.length;i++){

        let title = cards[i].dataset.title;

        let author = cards[i].dataset.author;

        if(title.includes(input) ||
           author.includes(input)){

            cards[i].style.display = "flex";

        }else{

            cards[i].style.display = "none";
        }
    }
}

/* LIVE SEARCH */

document.addEventListener("DOMContentLoaded", function(){

    document.getElementById("searchInput")
    .addEventListener("input", filterBooks);

});

/* ================= POPUP ================= */

function openPopup(title, author, desc, img, price){

    document.getElementById("bookPopup")
    .style.display = "flex";

    document.getElementById("popupTitle")
    .innerText = title;

    document.getElementById("popupAuthor")
    .innerText = "by " + author;

    document.getElementById("popupDesc")
    .innerText = desc;

    document.getElementById("popupImg")
    .src = img;

    document.getElementById("popupPrice")
    .innerText = "₹ " + price;
}

function closePopup(){

    document.getElementById("bookPopup")
    .style.display = "none";
}

</script>

</body>

</html>