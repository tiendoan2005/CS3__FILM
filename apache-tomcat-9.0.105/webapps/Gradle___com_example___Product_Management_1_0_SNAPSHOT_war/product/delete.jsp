<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Xóa sản phẩm</title>
</head>
<body>
<h1>Bạn có chắc muốn xóa sản phẩm này?</h1>
<p>Name: ${product.name}</p>
<p>Price: ${product.price}</p>
<p>Description: ${product.description}</p>
<p>NXB: ${product.nxb}</p>
<form action="/products?action=delete" method="post">
    <input type="hidden" name="id" value="${product.id}">
    <button type="submit">Xóa</button>
</form>
<a href="/products">Hủy</a>
</body>
</html>
