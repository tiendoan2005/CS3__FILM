<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Danh sách sản phẩm</title>
</head>
<body>
<h1>Danh sách sản phẩm</h1>
<form action="products" method="get">
    <input type="hidden" name="action" value="search">
    <input type="text" name="keyword" placeholder="Nhập tên sản phẩm cần tìm kiếm...">
    <button type="submit">Tìm kiếm</button>
</form>
<a href="/products?action=create">+ Thêm sản phẩm</a>
<br><br>
<table border="1" cellpadding="5" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Price</th>
        <th>Description</th>
        <th>NXB</th>
        <th>Action</th>
    </tr>
    <c:forEach var="p" items="${products}">
        <tr>
            <td>${p.id}</td>
            <td><a href="products?action=list&id=${p.id}">${p.name}</a></td>
            <td>${p.price}</td>
            <td>${p.description}</td>
            <td>${p.nxb}</td>
            <td>
                <a href="${pageContext.request.contextPath}/products?action=update&id=${p.id}">Update</a>
                <a href="${pageContext.request.contextPath}/products?action=delete&id=${p.id}">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
