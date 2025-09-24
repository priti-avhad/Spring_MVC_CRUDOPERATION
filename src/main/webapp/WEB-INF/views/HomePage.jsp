<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Simple Navbar</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        overflow-x: hidden; 
        margin: 0;
    }

    .navbar {
        height: 100px;
        width: 100%;
        background-color: black;
        display: flex;
        align-items: center;        
        justify-content: center;  /* Center the content */
        position: relative;       /* For absolute positioning of links */
        padding: 0 30px;            
    }

    .navbar h1 {
        color: white;
        font-size: 28px;
        font-weight: bold;
        text-align: center;
    }

    .nav-links {
        position: absolute;
        right: 30px;
        display: flex;
        align-items: center;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        margin-left: 25px;   
        font-size: 18px;
        font-weight: 500;
        transition: color 0.3s ease;
    }

    .navbar a:hover {
        color: #f39c12;
    }
</style>
</head>
<body>

<div class="navbar">
    <h1>Product Management System</h1>
    <div class="nav-links">
        <a href="/MVCProductCRUD">Home</a>
        <a href="/MVCProductCRUD/add">Add Product</a>
        <a href="/MVCProductCRUD/view">View Products</a>
    </div>
</div>

</body>
</html>