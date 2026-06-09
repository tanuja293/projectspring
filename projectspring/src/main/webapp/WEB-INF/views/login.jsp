<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="style.css">
</head>
<body class="login-page">
	<div class="main-container">
		<div class="circle circle1"></div>
		<div class="circle circle2"></div>
		<div class="circle circle3"></div>
		<div class="circle circle4"></div>
		<div class="form-box">
			<h1>📚 Welcome Back</h1>
			<p>Login to continue your book journey ✨</p>
			<form action="/user/login" method="post">
				<div class="input-group">
					<input type="email" name="email" placeholder="Enter Email">
				</div>
				<div class="input-group">
					<input type="password" name="password" placeholder="Enter Password">
				</div>
				<button class="main-btn" type="submit">Login</button>
			</form>
			<div class="bottom-text">
				Don't have an account? <a href="register.jsp"> Register </a>
			</div>
		</div>
	</div>
</body>

</html>