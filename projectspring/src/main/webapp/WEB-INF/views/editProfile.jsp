<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String email = (String) session.getAttribute("userEmail");

if(email == null){
    response.sendRedirect("/user/profile");
    return;
}

String name = "";
String college = "";

try{

    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM users WHERE email=?"
    );

    ps.setString(1, email);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

        name = rs.getString("name");
        college = rs.getString("college");
    }

}catch(Exception e){

    out.println(e.getMessage());
}
%>

<html>

<head>

<title>Edit Profile</title>

<link rel="stylesheet" href="style.css">

</head>

<body class="editprofile-page">

    <div class="glass-form-box">

        <h2>Edit Profile ✨</h2>

        <form action="/user/editProfile" method="post">

            <input type="hidden" name="email" value="<%= email %>">

            <label>Name</label>
            <input type="text" name="name" value="<%= name %>">

            <label>College</label>
            <input type="text" name="college" value="<%= college %>">

            <button class="btn" type="submit">
                Update Profile
            </button>

        </form>

    </div>

    <div class="blob blob1"></div>
    <div class="blob blob2"></div>
    <div class="blob blob3"></div>

</body>

</html>