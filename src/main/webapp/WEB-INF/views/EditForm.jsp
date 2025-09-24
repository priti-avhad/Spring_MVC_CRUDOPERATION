<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Product</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<jsp:include page="HomePage.jsp" />

    <div class="container mt-5">
        <h2>Edit Product</h2>
        <form action="update" method="post">
            <input type="hidden" name="id" value="${product.id}"/>
            
            <div class="mb-3">
                <label for="name" class="form-label">Product Name:</label>
                <input type="text" class="form-control" id="name" name="name" value="${product.name}">
            </div>
            
            <div class="mb-3">
                <label for="price" class="form-label">Price:</label>
                <input type="text" class="form-control" id="price" name="price" value="${product.price}">
            </div>
            
            <button type="submit" class="btn btn-primary">Update Product</button>
            <a href="/MVCProductCRUD/view" class="btn btn-secondary">Cancel</a>
        </form>
    </div>
</body>
</html>