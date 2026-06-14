<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Thêm sản phẩm</title>
</head>
<body>
<h1>Thêm sản phẩm</h1>
<form action="/products?action=create" method="post">
    Name: <input type="text" name="name"><br>
    Price: <input type="number" name="price"><br>
    Description: <input type="text" name="description"><br>
    NXB: <input type="text" name="nxb"><br>
    <button type="submit">Thêm</button>
</form>
<a href="/products">Quay lại</a>
</body>
</html>
