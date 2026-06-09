<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<html>

<head>

<title>Register</title>

<link rel="stylesheet" href="style.css">

</head>

<body class="register-page">

<div class="main-container">

    <div class="circle circle1"></div>
    <div class="circle circle2"></div>
    <div class="circle circle3"></div>
    <div class="circle circle4"></div>

    <div class="form-box">

        <h1>🌸 Join BookBazaar</h1>

        <p>
            Create your account and explore books
        </p>

        <form action="/user/register" method="post">

            <div class="input-group">

                <input type="text"
                       name="name"
                       placeholder="Full Name">

            </div>

            <div class="input-group">

                <input type="email"
                       name="email"
                       placeholder="Email Address">

            </div>

            <div class="input-group">

                <input type="password"
                       name="password"
                       placeholder="Password">

            </div>

            <button class="main-btn" type="submit">

                Create Account

            </button>

        </form>

        <div class="bottom-text">

            Already have an account?

            <a href="/user/login">
                Login
            </a>

        </div>

    </div>

</div>

</body>

</html>