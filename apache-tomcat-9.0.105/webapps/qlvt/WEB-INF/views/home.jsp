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
            display: flex;
            flex-direction: column;
            min-height: 100vh;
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
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .nav-top {
            margin-bottom: 10px; /* cách dòng “Xin chào” và menu */
        }

        .nav-links {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .nav-links a {
            text-decoration: none;
            color: #1976d2;
            font-weight: bold;
        }

        .nav-links a:hover {
            text-decoration: underline;
        }

        .content {
            padding: 30px;
            flex: 1;
        }

        footer {
            background-color: #1976d2;
            color: white;
            text-align: center;
            padding: 10px 0;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background: white;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: center;
        }

        th {
            background: #f4f4f4;
        }
    </style>
</head>
<body>
<header>
    <h2>Hệ thống quản lý vật tư xây dựng</h2>
</header>

<nav>
    <div class="nav-top">
        <span>Xin chào, <b>${username}</b> (<i>${role}</i>)</span> |
        <a href="login">Đăng xuất</a>
    </div>

    <div class="nav-links">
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
    </div>
</nav>

<div class="content">
    <h3>Danh sách Vật Tư</h3>
    <table border="1" cellpadding="5" cellspacing="0">
        <tr>
            <th>Mã VT</th>
            <th>Tên VT</th>
            <th>Đơn vị</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <c:if test="${role eq 'admin'}">
                <th>Thao tác</th>
            </c:if>
        </tr>
        <c:forEach var="vt" items="${listVatTu}">
            <tr>
                <td>${vt.maVT}</td>
                <td>${vt.tenVT}</td>
                <td>${vt.donVi}</td>
                <td>${vt.gia}</td>
                <td>${vt.soLuongTon}</td>
                <c:if test="${role eq 'admin'}">
                    <td>
                        <a href="vattu?action=edit&id=${vt.maVT}">Sửa</a> |
                        <a href="vattu?action=delete&id=${vt.maVT}">Xóa</a>
                    </td>
                </c:if>
            </tr>
        </c:forEach>
    </table>
</div>

<footer>
    &copy; 2025 Công ty VLXD - Hệ thống quản lý vật tư xây dựng
</footer>

</body>
</html>
