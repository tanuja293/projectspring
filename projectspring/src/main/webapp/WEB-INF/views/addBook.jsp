<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%
if (session.getAttribute("userEmail") == null) {
    response.sendRedirect("/user/login");
    return;
}
%>

<html>

<head>
    <title>Sell Book</title>
    <link rel="stylesheet" href="style.css">
</head>

<body class="addbook-page">

<div class="navbar">
    <div class="logo">📚 BookBazaar</div>
</div>

<div class="form-container">

    <h2>Sell Your Book ✨</h2>

    <form action="/user/addBook" method="post">

        <label>Title</label>
        <input type="text" name="title" required>

        <label>Author</label>
        <input type="text" name="author" required>

        <label>Price</label>
        <input type="number" step="0.01" name="price" required>

        <label>Description</label>
        <textarea name="description"></textarea>

        <label>Image URL</label>
        <input type="text" name="cover_url" placeholder="Enter Image URL">

        <button class="btn" type="submit">
            Add Book
        </button>

    </form>

</div>

<div class="footer">
    Made with 💖 for book lovers | BookBazaar © 2026
</div>

</body>
</html>