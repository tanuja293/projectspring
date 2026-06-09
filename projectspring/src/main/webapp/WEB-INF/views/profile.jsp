<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
if(session.getAttribute("userEmail") == null){
    response.sendRedirect("/user/login");
    return;
}

String email =
(String) session.getAttribute("userEmail");

String name = "";
String college = "";

try{

    Connection con =
    DBConnection.getConnection();

    PreparedStatement ps =
    con.prepareStatement(

    "SELECT * FROM users WHERE email=?"
    );

    ps.setString(1, email);

    ResultSet rs =
    ps.executeQuery();

    if(rs.next()){

        name =
        rs.getString("name");

        college =
        rs.getString("college");
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){

    out.println(e.getMessage());
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Profile | BookBazaar</title>

<link rel="stylesheet" href="style.css">

<style>

/* =========================
   PROFILE PAGE
========================= */

.profile-page{

    margin:0;
    padding:0;
    font-family:Arial,sans-serif;

    background:
    linear-gradient(
    135deg,
    #eef2ff,
    #f8fafc
    );

    min-height:100vh;
}

/* =========================
   NAVBAR
========================= */

.navbar{

    display:flex;
    justify-content:space-between;
    align-items:center;

    padding:20px 60px;

    background:white;

    box-shadow:
    0 4px 15px rgba(0,0,0,0.05);

    position:sticky;
    top:0;
    z-index:100;
}

.logo{

    font-size:28px;
    font-weight:bold;
    color:#111827;
}

.nav-links{

    display:flex;
    gap:25px;
}

.nav-links a{

    text-decoration:none;
    color:#111827;
    font-weight:600;
    transition:0.3s;
}

.nav-links a:hover{

    color:#7c3aed;
}

/* =========================
   CONTAINER
========================= */

.profile-container{

    width:92%;
    max-width:1400px;

    margin:40px auto;

    display:grid;

    grid-template-columns:300px 1fr;

    gap:35px;
}

/* =========================
   SIDEBAR
========================= */

.profile-sidebar{

    background:white;

    border-radius:28px;

    padding:35px 25px;

    text-align:center;

    height:fit-content;

    box-shadow:
    0 10px 30px rgba(0,0,0,0.07);
}

.profile-img{

    width:140px;
    height:140px;

    object-fit:cover;

    border-radius:50%;

    border:5px solid #ede9fe;
}

.profile-sidebar h2{

    margin-top:18px;
    color:#111827;
}

.profile-sidebar p{

    color:#4b5563;
    line-height:1.6;
}

.edit-btn{

    display:inline-block;

    margin-top:18px;

    padding:12px 24px;

    background:
    linear-gradient(
    135deg,
    #7c3aed,
    #a855f7
    );

    color:white;

    text-decoration:none;

    border-radius:14px;

    font-weight:bold;

    transition:0.3s;
}

.edit-btn:hover{

    transform:translateY(-3px);
}

/* =========================
   MAIN
========================= */

.profile-main{

    display:flex;
    flex-direction:column;
    gap:30px;
}

/* =========================
   INFO CARD
========================= */

.info-card,
.books-card{

    background:white;

    border-radius:28px;

    padding:30px;

    box-shadow:
    0 10px 30px rgba(0,0,0,0.07);
}

.section-header{

    display:flex;
    justify-content:space-between;
    align-items:center;

    margin-bottom:25px;
}

.section-header h2{

    margin:0;
    color:#111827;
}

.profile-badge,
.book-count{

    background:#ede9fe;

    color:#6d28d9;

    padding:10px 18px;

    border-radius:50px;

    font-size:14px;
    font-weight:bold;
}

/* =========================
   INFO GRID
========================= */

.info-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(220px,1fr));

    gap:20px;
}

.info-item{

    background:#f8fafc;

    padding:20px;

    border-radius:18px;
}

.info-item label{

    display:block;

    color:#6b7280;

    margin-bottom:8px;

    font-size:14px;
}

.info-item span{

    color:#111827;

    font-weight:bold;

    font-size:17px;
}

/* =========================
   BOOK GRID
========================= */

.book-list{

    display:grid;

    grid-template-columns:
    repeat(auto-fill,minmax(280px,1fr));

    gap:30px;

    align-items:stretch;
}

/* =========================
   SAME SIZE BOOK CARDS
========================= */

.profile-book-card{

    background:white;

    border-radius:24px;

    overflow:hidden;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.08);

    transition:0.3s;

    display:flex;

    flex-direction:column;

    height:100%;

    min-height:620px;
}

.profile-book-card:hover{

    transform:translateY(-8px);
}

/* =========================
   IMAGE
========================= */

.profile-book-image{

    width:100%;

    height:320px;

    object-fit:cover;

    flex-shrink:0;
}

/* =========================
   CONTENT
========================= */

.profile-book-content{

    padding:22px;

    display:flex;

    flex-direction:column;

    flex:1;
}

/* TITLE */

.profile-book-title{

    margin:0;

    font-size:24px;

    color:#000;

    min-height:60px;

    overflow:hidden;

    line-height:1.3;
}

/* AUTHOR */

.profile-book-author{

    margin-top:10px;

    color:#000;

    font-size:15px;

    font-weight:600;

    min-height:24px;
}

/* DESCRIPTION */

.profile-book-desc{

    margin-top:14px;

    color:#000;

    line-height:1.6;

    font-size:15px;

    flex:1;

    min-height:90px;

    max-height:90px;

    overflow:hidden;
}

/* =========================
   BOTTOM
========================= */

.profile-book-bottom{

    margin-top:auto;

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding-top:18px;
}

/* PRICE */

.profile-book-price{

    font-size:24px;

    font-weight:bold;

    color:#16a34a;
}

/* =========================
   DELETE BUTTON
========================= */

.profile-delete-btn{

    border:none;

    padding:12px 18px;

    border-radius:12px;

    background:
    linear-gradient(
    135deg,
    #ef4444,
    #dc2626
    );

    color:white;

    cursor:pointer;

    font-weight:bold;

    transition:0.3s;
}

.profile-delete-btn:hover{

    transform:scale(1.05);
}

/* =========================
   EMPTY
========================= */

.empty-books{

    grid-column:1/-1;

    text-align:center;

    padding:80px 20px;

    font-size:28px;

    color:#6b7280;
}

.sell-now-btn{

    display:inline-block;

    margin-top:18px;

    padding:14px 24px;

    border-radius:14px;

    text-decoration:none;

    background:
    linear-gradient(
    135deg,
    #7c3aed,
    #a855f7
    );

    color:white;

    font-weight:bold;
}

/* =========================
   RESPONSIVE
========================= */

@media(max-width:900px){

    .profile-container{

        grid-template-columns:1fr;
    }

    .navbar{

        padding:20px;
        flex-direction:column;
        gap:15px;
    }

    .book-list{

        grid-template-columns:1fr;
    }
}

</style>

</head>

<body class="profile-page">

<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">

        📚 BookBazaar

    </div>

    <div class="nav-links">

        <a href="/user/home">Home</a>

        <a href="/user/addBook">Sell</a>

        <a href="/user/cart">Cart</a>

        <a href="/user/profile">Profile</a>

    </div>

</div>

<!-- PROFILE -->

<div class="profile-container">

    <!-- SIDEBAR -->

    <div class="profile-sidebar">

        <img class="profile-img"

        src="https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1200&auto=format&fit=crop">

        <h2>

            <%= name %>

        </h2>

        <p>

            Book Lover • Student Seller ✨

        </p>

        <a href="/user/editProfile"
           class="edit-btn">

            Edit Profile

        </a>

    </div>

    <!-- MAIN -->

    <div class="profile-main">

        <!-- INFO -->

        <div class="info-card">

            <div class="section-header">

                <h2>
                    👤 Profile Information
                </h2>

                <span class="profile-badge">

                    Active User

                </span>

            </div>

            <div class="info-grid">

                <div class="info-item">

                    <label>Name</label>

                    <span>

                        <%= name %>

                    </span>

                </div>

                <div class="info-item">

                    <label>Email</label>

                    <span>

                        <%= email %>

                    </span>

                </div>

                <div class="info-item">

                    <label>College</label>

                    <span>

                        <%= college %>

                    </span>

                </div>

                <div class="info-item">

                    <label>Role</label>

                    <span>

                        Student Seller

                    </span>

                </div>

            </div>

        </div>

        <!-- BOOKS -->

        <div class="books-card">

            <div class="section-header">

                <h2>

                    📚 My Listed Books

                </h2>

                <span class="book-count">

                    Your Collection

                </span>

            </div>

            <div class="book-list">

<%
try {

    Connection con2 =
    DBConnection.getConnection();

    PreparedStatement ps2 =
    con2.prepareStatement(

    "SELECT * FROM books " +
    "WHERE user_email=? " +
    "ORDER BY id DESC"
    );

    ps2.setString(1, email);

    ResultSet rs2 =
    ps2.executeQuery();

    boolean hasBooks = false;

    while(rs2.next()) {

        hasBooks = true;
%>

                <div class="profile-book-card">

                    <img class="profile-book-image"

                    src="<%= rs2.getString("cover_url") != null

                    ? rs2.getString("cover_url")

                    : "https://via.placeholder.com/300x400?text=No+Image" %>"

                    onerror="this.src='https://via.placeholder.com/300x400?text=No+Image'">

                    <div class="profile-book-content">

                        <h3 class="profile-book-title">

                            <%= rs2.getString("title") %>

                        </h3>

                        <p class="profile-book-author">

                            ✍️ <%= rs2.getString("author") %>

                        </p>

                        <p class="profile-book-desc">

                            <%= rs2.getString("description") %>

                        </p>

                        <div class="profile-book-bottom">

                            <div class="profile-book-price">

                                ₹ <%= rs2.getString("price") %>

                            </div>

                            <form action="DeleteBookController"
                                  method="post">

                                <input type="hidden"

                                       name="bookId"

                                       value="<%= rs2.getInt("id") %>">

                                <button type="submit"
                                        class="profile-delete-btn">

                                    🗑 Delete

                                </button>

                            </form>

                        </div>

                    </div>

                </div>

<%
    }

    if(!hasBooks){
%>

                <div class="empty-books">

                    📚 No books added yet

                    <br><br>

                    <a href="/user/addBook"
                       class="sell-now-btn">

                        + Sell Your First Book

                    </a>

                </div>

<%
    }

    rs2.close();
    ps2.close();
    con2.close();

} catch(Exception e) {

    out.println("Error: " + e.getMessage());
}
%>

            </div>

        </div>

    </div>

</div>

</body>

</html>