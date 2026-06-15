<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi Mật Khẩu - CINE STARS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body{
            background:#f4f6f9;
            min-height:100vh;
        }

        .navbar-custom{
            background:linear-gradient(135deg,#1f1c2c 0%,#928dab 100%);
            box-shadow:0 4px 15px rgba(0,0,0,.15);
        }

        .password-card{
            border:none;
            border-radius:20px;
            overflow:hidden;
            box-shadow:0 10px 30px rgba(0,0,0,.08);
        }

        .card-header-custom{
            background:linear-gradient(135deg,#dc3545,#ff6b6b);
            color:white;
            padding:30px;
            text-align:center;
        }

        .form-control{
            border-radius:12px;
            padding:12px;
        }

        .btn-save{
            border-radius:12px;
            padding:12px;
            font-weight:600;
        }

        .footer{
            background:#1f1c2c;
            color:#adb5bd;
            text-align:center;
            padding:20px;
            margin-top:50px;
        }
    </style>
</head>
<body>

<!-- HEADER -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/movies">
            <i class="bi bi-film text-warning me-2"></i>
            CINE STARS
        </a>

        <a href="${pageContext.request.contextPath}/profile"
           class="btn btn-outline-light btn-sm">
            <i class="bi bi-arrow-left"></i>
            Quay lại hồ sơ
        </a>
    </div>
</nav>

<div class="container py-5">

    <div class="row justify-content-center">
        <div class="col-lg-6">

            <div class="card password-card">

                <div class="card-header-custom">
                    <i class="bi bi-shield-lock-fill fs-1"></i>
                    <h3 class="mt-3 mb-0 fw-bold">
                        Đổi Mật Khẩu
                    </h3>
                    <small>
                        Bảo vệ tài khoản Cine Stars của bạn
                    </small>
                </div>

                <div class="card-body p-4">

                    <!-- THÔNG BÁO THÀNH CÔNG -->
                    <c:if test="${not empty success}">
                        <div class="alert alert-success">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            ${success}
                        </div>
                    </c:if>

                    <!-- THÔNG BÁO LỖI -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            ${error}
                        </div>
                    </c:if>

                    <form method="post">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-lock-fill me-1"></i>
                                Mật khẩu hiện tại
                            </label>

                            <input type="password"
                                   name="oldPassword"
                                   class="form-control"
                                   placeholder="Nhập mật khẩu hiện tại"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-key-fill me-1"></i>
                                Mật khẩu mới
                            </label>

                            <input type="password"
                                   name="newPassword"
                                   class="form-control"
                                   placeholder="Nhập mật khẩu mới"
                                   required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-check2-circle me-1"></i>
                                Xác nhận mật khẩu mới
                            </label>

                            <input type="password"
                                   name="confirmPassword"
                                   class="form-control"
                                   placeholder="Nhập lại mật khẩu mới"
                                   required>
                        </div>

                        <div class="d-grid">
                            <button type="submit"
                                    class="btn btn-danger btn-save">
                                <i class="bi bi-shield-check me-2"></i>
                                ĐỔI MẬT KHẨU
                            </button>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>

</div>

<footer class="footer">
    <div class="container">
        <p class="mb-1">
            © 2026 CINE STARS Cinema System
        </p>
        <small>
            Hệ thống đặt vé xem phim trực tuyến
        </small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
document.querySelector("form").addEventListener("submit", function(e){

    const newPass =
        document.querySelector("[name='newPassword']").value;

    const confirmPass =
        document.querySelector("[name='confirmPassword']").value;

    if(newPass.length < 6){
        alert("Mật khẩu mới phải có ít nhất 6 ký tự!");
        e.preventDefault();
        return;
    }

    if(newPass !== confirmPass){
        alert("Xác nhận mật khẩu không khớp!");
        e.preventDefault();
    }
});
</script>
</body>
</html>