<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Cập nhật sản phẩm</title>
</head>
<body>
<h1>Cập nhật sản phẩm</h1>
<form action="${pageContext.request.contextPath}/products?action=update" method="post">
    <input type="hidden" name="id" value="${product.id}">
    Name: <input type="text" name="name" value="${product.name}"><br>
    Price: <input type="number" name="price" value="${product.price}"><br>
    Description: <input type="text" name="description" value="${product.description}"><br>
    NXB: <input type="text" name="nxb" value="${product.nxb}"><br>
    <button type="submit">Cập nhật</button>
</form>
<a href="${pageContext.request.contextPath}/products">Quay lại</a>
</body>
</html>
