<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head><title>Danh sách Phiếu Xuất</title></head>
<body>
<h2>Danh sách Phiếu Xuất</h2>
<a href="phieuxuat?action=new">Thêm mới</a>
<table border="1">
    <tr><th>Mã PX</th><th>Ngày Xuất</th><th>Mã Công Trình</th><th>Thao tác</th></tr>
    <c:forEach var="px" items="${list}">
        <tr>
            <td>${px.maPX}</td>
            <td>${px.ngayXuat}</td>
            <td>${px.maCongTrinh}</td>
            <td>
                <a href="phieuxuat?action=edit&id=${px.maPX}">Sửa</a> |
                <a href="phieuxuat?action=delete&id=${px.maPX}">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
