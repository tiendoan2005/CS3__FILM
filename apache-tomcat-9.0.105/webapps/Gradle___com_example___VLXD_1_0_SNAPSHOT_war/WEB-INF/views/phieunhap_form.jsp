<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Phiếu nhập</title>
</head>
<body>
<h2><c:choose><c:when test="${pn != null}">Sửa Phiếu Nhập</c:when><c:otherwise>Thêm Phiếu Nhập</c:otherwise></c:choose></h2>

<form action="phieunhap" method="post">
    <label>Mã phiếu nhập:</label>
    <input type="text" name="maPN" value="${pn.maPN}" required><br><br>

    <label>Ngày nhập:</label>
    <input type="date" name="ngayNhap" value="${pn.ngayNhap}" required><br><br>

    <label>Nhà cung cấp:</label>
    <input type="text" name="nhaCungCap" value="${pn.nhaCungCap}" required><br><br>

    <input type="submit" value="Lưu">
</form>

<a href="phieunhap">← Quay lại danh sách</a>
</body>
</html>
