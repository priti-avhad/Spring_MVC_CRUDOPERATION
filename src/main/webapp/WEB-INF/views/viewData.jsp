<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Product List</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Include Homepage -->
<jsp:include page="HomePage.jsp" />

<div class="container mt-5">
    <h2 class="mb-4 text-center">Product List</h2>

    <div class="mb-3 text-end">
        <a href="add" class="btn btn-primary">Add New Product</a>
    </div>

    <table class="table table-bordered table-striped table-hover shadow-sm">
        <thead class="table-dark">
            <tr>
                <th>Sr. No.</th>
                <th>Name</th>
                <th>Price</th>
                <th>Update</th>
                <th>Delete</th>
            </tr>
        </thead>
        <tbody>
            <!-- Iterate over the list of products -->
            <c:forEach var="prod" items="${product}" varStatus="status">
                <tr>
                    <td>${status.index + 1}</td>
                    <td>${prod.name}</td>
                    <td>₹${prod.price}</td>
                   <td><a href="edit/${prod.id}" class="btn btn-sm" style="background-color: black; color: white; border: 1px solid black;">Update</a></td>
<td><a href="delete/${prod.id}" class="btn btn-sm" style="background-color: black; color: white; border: 1px solid black;" onclick="return confirm('Are you sure?')">Delete</a></td>
                </tr>
            </c:forEach>

            <!-- Show message if list is empty -->
            <c:if test="${empty product}">
                <tr>
                    <td colspan="4" class="text-center text-muted">No products found.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
