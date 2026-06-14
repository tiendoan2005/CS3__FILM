<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>Thêm / Sửa nhân viên</title>
    <style>
        body {
            font-family: Arial;
            background: #f0f2f5;
            margin: 0;
            padding: 0;
        }

        .form-container {
            background: white;
            padding: 20px;
            width: 400px;
            margin: 50px auto;
            border-radius: 8px;
            box-shadow: 0 0 10px #ccc;
        }

        input, select {
            width: 100%;
            padding: 8px;
            margin: 10px 0;
        }

        button {
            padding: 10px 15px;
            background: #1976d2;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        button:hover {
            background: #115293;
        }

        .error {
            color: red;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h3>${nv != null ? "Sửa nhân viên" : "Thêm nhân viên mới"}</h3>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <form action="nhanvien" method="post">
        <label>Họ và Tên:</label>
        <input type="text" name="hoTen" value="${nv != null ? nv.hoTen : ''}" required/>
        <input type="hidden" name="action" value="${nv != null ? 'edit' : 'add'}"/>

        <label>Username:</label>
        <input type="text" name="username" value="${nv != null ? nv.username : ''}" ${nv != null ? "readonly" : ""}
               required/>

        <label>Password:</label>
        <input type="password" name="password" value="${nv != null ? nv.password : ''}" required/>

        <label>Vai trò:</label>
        <select name="vaitro" required>
            <option value="NhanVien" ${nv != null && nv.vaitro eq 'NhanVien' ? 'selected' : ''}>Nhân viên</option>
            <option value="KeToan" ${nv != null && nv.vaitro eq 'KeToan' ? 'selected' : ''}>Kế toán</option>
            <option value="NhaCungCap" ${nv != null && nv.vaitro eq 'NhaCungCap' ? 'selected' : ''}>Nhà cung cấp
            </option>
            <option value="NhanVienKho" ${nv != null && nv.vaitro eq 'NhanVienKho' ? 'selected' : ''}>Nhân viên kho
            </option>
        </select>

        <button type="submit">${nv != null ? "Cập nhật" : "Thêm"}</button>
    </form>
</div>
</body>
</html>
