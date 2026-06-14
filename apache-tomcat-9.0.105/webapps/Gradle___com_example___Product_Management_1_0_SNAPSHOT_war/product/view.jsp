<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>View Product</title>
</head>
<body>
<h1>Product</h1>
<p>
<a href="products">Quay lại danh sách sản phẩm</a>
</p>
<table>
    <tr>
        <td>Name:</td>
        <td>${product.name}</td>
    </tr>
    <tr>
        <td>Price:</td>
        <td>${product.price}</td>
    </tr>
    <tr>
        <td>Description:</td>
        <td>${product.description}</td>
    </tr>
    <tr>
        <td>NXB:</td>
        <td>${product.nxb}</td>
    </tr>
</table>
</body>
</html>
