<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Product</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Include Homepage -->
<jsp:include page="HomePage.jsp" />

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5"> <!-- form width restricted -->
            <div class="card shadow-lg rounded-3">
                <div class="card-header bg-dark text-white text-center">
                    <h2 class="mb-0">Add Product</h2>
                </div>
                <div class="card-body">
                    <!-- Spring MVC form binding to 'product' model -->
                    <form:form action="save" method="post" modelAttribute="product">
                        
                        <div class="mb-3">
                            <form:label path="name" class="form-label">Product Name</form:label>
                            <form:input path="name" class="form-control" placeholder="Enter product name" required="true"/>
                        </div>

                        <div class="mb-3">
                            <form:label path="price" class="form-label">Price</form:label>
                            <form:input path="price" class="form-control" placeholder="Enter price" required="true"/>
                        </div>

                        <div class="text-end">
                            <button type="submit" class="btn btn-primary">Add Product</button>
                             <a href="/MVCProductCRUD/" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
