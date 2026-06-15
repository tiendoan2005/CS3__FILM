<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cập Nhật Thông Tin - CINE STARS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body{
            background:#f4f6f9;
            padding-top:80px;
        }

        .navbar-custom{
            background:linear-gradient(135deg,#1f1c2c 0%,#928dab 100%);
            box-shadow:0 4px 12px rgba(0,0,0,0.15);
        }

        .profile-card{
            border:none;
            border-radius:20px;
            overflow:hidden;
            box-shadow:0 10px 30px rgba(0,0,0,0.08);
        }

        .card-header-custom{
            background:linear-gradient(135deg,#928dab 0%,#1f1c2c 100%);
            height:120px;
        }

        .avatar-wrapper{
            margin-top:-55px;
            text-align:center;
        }

        .avatar-icon{
            width:110px;
            height:110px;
            border-radius:50%;
            background:#ffc107;
            color:#1f1c2c;
            display:inline-flex;
            align-items:center;
            justify-content:center;
            font-size:3rem;
            border:5px solid white;
        }

        .form-control{
            border-radius:12px;
            padding:12px;
        }

        .btn-save{
            border-radius:12px;
            padding:12px;
            font-weight:bold;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom fixed-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/movies">
            <i class="bi bi-film me-2 text-warning"></i>
            CINE STARS
        </a>

        <a href="${pageContext.request.contextPath}/profile"
           class="btn btn-outline-light">
            <i class="bi bi-arrow-left"></i>
            Quay lại hồ sơ
        </a>
    </div>
</nav>

<div class="container">

    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">

            <div class="card profile-card">

                <div class="card-header-custom"></div>

                <div class="avatar-wrapper">
                    <div class="avatar-icon shadow">
                        <i class="bi bi-person-fill"></i>
                    </div>
                </div>

                <div class="card-body p-4">

                    <h3 class="text-center fw-bold">
                        Cập Nhật Thông Tin Cá Nhân
                    </h3>

                    <p class="text-center text-muted mb-4">
                        Chỉnh sửa thông tin tài khoản Cine Stars
                    </p>

                    <c:if test="${not empty success}">
                        <div class="alert alert-success">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            ${success}
                        </div>
                    </c:if>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                            <i class="bi bi-exclamation-circle-fill me-2"></i>
                            ${error}
                        </div>
                    </c:if>

                    <form method="post">

                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                <i class="bi bi-person me-2"></i>
                                Tên đăng nhập
                            </label>

                            <input
                                    type="text"
                                    name="username"
                                    class="form-control"
                                    value="${userProfile.username}"
                                    required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold">
                                <i class="bi bi-envelope me-2"></i>
                                Địa chỉ Email
                            </label>

                            <input
                                    type="email"
                                    name="email"
                                    class="form-control"
                                    value="${userProfile.email}"
                                    required>
                        </div>

                        <div class="d-grid">
                            <button type="submit"
                                    class="btn btn-primary btn-save">

                                <i class="bi bi-save me-2"></i>
                                LƯU THAY ĐỔI
                            </button>
                        </div>

                    </form>

                </div>

            </div>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>