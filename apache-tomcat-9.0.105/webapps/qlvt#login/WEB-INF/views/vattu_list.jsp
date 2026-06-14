<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Danh sách vật tư</title>
</head>
<body>
<h2>Danh sách Vật Tư</h2>
<a href="vattu?action=new">Thêm mới vật tư</a>
<table border="1">
    <tr>
        <th>Mã VT</th>
        <th>Tên VT</th>
        <th>Đơn vị</th>
        <th>Giá</th>
        <th>Số lượng</th>
        <th>Thao tác</th>
    </tr>
    <c:forEach var="vt" items="${listVatTu}">
        <tr>
            <td>${vt.maVT}</td>
            <td>${vt.tenVT}</td>
            <td>${vt.donVi}</td>
            <td>${vt.gia}</td>
            <td>${vt.soLuongTon}</td>
            <td>
                <a href="vattu?action=delete&id=${vt.maVT}">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
