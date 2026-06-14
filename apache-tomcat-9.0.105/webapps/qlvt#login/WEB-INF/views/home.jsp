<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Trang chủ - Quản lý vật tư</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #1976d2;
            color: white;
            padding: 15px;
            text-align: center;
        }
        nav {
            background: white;
            padding: 10px 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        nav a {
            margin-right: 20px;
            text-decoration: none;
            color: #1976d2;
            font-weight: bold;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .content {
            padding: 30px;
        }
    </style>
</head>
<body>
<header>
    <h2>Hệ thống quản lý vật tư xây dựng</h2>
</header>

<nav>
    <span>Xin chào, <b>${username}</b> (<i>${role}</i>)</span> |
    <a href="logout">Đăng xuất</a>
    <br><br>

    <c:choose>
        <c:when test="${role eq 'admin'}">
            <a href="nhanvien">Quản lý nhân viên</a>
            <a href="vattu">Quản lý vật tư</a>
            <a href="loaivt">Loại vật tư</a>
            <a href="nhacungcap">Nhà cung cấp</a>
            <a href="phieunhap">Phiếu nhập</a>
            <a href="phieuxuat">Phiếu xuất</a>
            <a href="thongke">Thống kê</a>
        </c:when>

        <c:otherwise>
            <a href="phieunhap">Phiếu nhập</a>
            <a href="phieuxuat">Phiếu xuất</a>
            <a href="tonkho">Xem tồn kho</a>
            <a href="thongke">Thống kê</a>
        </c:otherwise>
    </c:choose>
</nav>

<div class="content">
    <h3>Chào mừng bạn đến với hệ thống quản lý vật tư</h3>
    <p>Hãy chọn một chức năng ở trên để bắt đầu làm việc.</p>
</div>

</body>
</html>
