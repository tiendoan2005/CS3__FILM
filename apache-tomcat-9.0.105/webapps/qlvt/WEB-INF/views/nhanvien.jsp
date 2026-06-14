<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Danh sách nhân viên</title>
  <style>
    body { font-family: Arial; background:#f0f2f5; margin:0; padding:0; }
    header { background:#1976d2; color:white; padding:15px; text-align:center; }
    nav { background:white; padding:10px 20px; box-shadow:0 2px 5px rgba(0,0,0,0.1); }
    nav a { margin-right:20px; text-decoration:none; color:#1976d2; font-weight:bold; }
    nav a:hover { text-decoration:underline; }
    .content { padding:30px; }
    table { border-collapse:collapse; width:100%; background:white; }
    th, td { border:1px solid #ccc; padding:8px; text-align:center; }
    th { background:#f4f4f4; }
    a.button { background:#1976d2; color:white; padding:5px 10px; text-decoration:none; border-radius:4px; }
    a.button:hover { background:#115293; }
  </style>
</head>
<body>
<header>
  <h2>Danh sách nhân viên</h2>
</header>

<nav>
  <a href="home">Trang chủ</a>
  <a href="vattu">Quản lý vật tư</a>
  <a href="logout">Đăng xuất</a>
</nav>

<div class="content">
  <a href="nhanvien?action=new" class="button">Thêm nhân viên mới</a>
  <br><br>
  <table>
    <tr>
      <th>Tên</th>
      <th>Username</th>
      <th>Vai trò</th>
      <th>Thao tác</th>
    </tr>
    <c:forEach var="nv" items="${listNhanVien}">
      <tr>
        <td>${nv.hoTen}</td>
        <td>${nv.username}</td>
        <td>${nv.vaitro}</td>
        <td>
          <a href="nhanvien?action=edit&username=${nv.username}" class="button">Sửa</a>
          <a href="nhanvien?action=delete&username=${nv.username}" class="button">Xóa</a>
        </td>
      </tr>
    </c:forEach>
  </table>
</div>
</body>
</html>
