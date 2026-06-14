<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Danh sách phiếu nhập</title>
</head>
<body>
<h2>Danh sách Phiếu Nhập</h2>
<a href="phieunhap?action=new">Thêm phiếu nhập</a>
<table border="1" cellpadding="5">
    <tr>
        <th>Mã PN</th>
        <th>Ngày Nhập</th>
        <th>Nhà Cung Cấp</th>
        <th>Hành động</th>
    </tr>
    <c:forEach var="pn" items="${list}">
        <tr>
            <td>${pn.maPN}</td>
            <td>${pn.ngayNhap}</td>
            <td>${pn.nhaCungCap}</td>
            <td>
                <a href="phieunhap?action=edit&id=${pn.maPN}">Sửa</a> |
                <a href="phieunhap?action=delete&id=${pn.maPN}" onclick="return confirm('Xóa phiếu này?')">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
