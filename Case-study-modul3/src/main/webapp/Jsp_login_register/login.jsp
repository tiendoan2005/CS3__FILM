<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Đăng nhập hệ thống</title>
    <!-- Bootstrap 5.3.0 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons (Thêm thư viện icon để làm nút ẩn/hiện mật khẩu) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #e0eafc 0%, #cfdef3 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-card {
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
        }
        .form-control {
            border-radius: 8px;
            padding: 12px 16px;
            border: 1px solid #ced4da;
        }
        .form-control:focus {
            box-shadow: 0 0 0 4px rgba(13, 110, 253, 0.15);
        }
        .btn-login {
            border-radius: 8px;
            padding: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-login:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(13, 110, 253, 0.3);
        }
        .input-group-text {
            cursor: pointer;
            background-color: transparent;
            border-left: none;
            border-radius: 0 8px 8px 0;
        }
        .password-field {
            border-right: none;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">

            <div class="card login-card p-4 p-sm-5">
                <div class="text-center mb-4">
                    <!-- Bạn có thể thay bằng thẻ <img> logo của dự án xem phim nếu có -->
                    <div class="display-5 text-primary mb-2"><i class="bi bi-film"></i></div>
                    <h3 class="fw-bold text-dark">Chào mừng trở lại</h3>
                    <p class="text-muted small">Vui lòng đăng nhập để tiếp tục</p>
                </div>

                <!-- FORM GỬI ĐẾN LOGIN SERVLET -->
                <form action="${pageContext.request.contextPath}/login" method="post" autocomplete="off">

                    <!-- Thông báo lỗi nếu có -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger d-flex align-items-center small py-2 mb-4" role="alert">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            <div>${error}</div>
                        </div>
                    </c:if>

                    <!-- Ô Nhập Tài Khoản -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-secondary">Tên đăng nhập</label>
                        <input type="text" name="username" class="form-control" placeholder="Nhập username của bạn" required>
                    </div>

                    <!-- Ô Nhập Mật Khẩu (Có nút ẩn/hiện) -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-secondary">Mật khẩu</label>
                        <div class="input-group">
                            <input type="password" name="password" id="passwordInput" class="form-control password-field" placeholder="••••••••" required>
                            <span class="input-group-text text-muted" id="togglePassword">
                                <i class="bi bi-eye" id="eyeIcon"></i>
                            </span>
                        </div>
                    </div>

                    <!-- Ghi nhớ đăng nhập & Quên mật khẩu (UX Nâng cấp) -->
                    <div class="d-flex justify-content-between align-items-center mb-4 small">
                        <div class="form-check">
                            <input type="checkbox" name="rememberMe" class="form-check-input" id="rememberMe">
                            <label class="form-check-label text-secondary" for="rememberMe">Ghi nhớ tôi</label>
                        </div>
                        <a href="#" class="text-decoration-none">Quên mật khẩu?</a>
                    </div>

                    <!-- Nút Đăng Nhập -->
                    <button type="submit" class="btn btn-primary btn-login w-100 mb-3">Đăng nhập</button>
                </form>

                <!-- Chuyển hướng sang đăng ký -->
                <div class="text-center mt-3 small">
                    <span class="text-secondary">Chưa có tài khoản?</span>
                    <a href="register" class="fw-semibold text-decoration-none">Đăng ký ngay</a>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- JS Xử lý Ẩn/Hiện mật khẩu -->
<script>
    const passwordInput = document.getElementById('passwordInput');
    const togglePassword = document.getElementById('togglePassword');
    const eyeIcon = document.getElementById('eyeIcon');

    togglePassword.addEventListener('click', function () {
        // Chuyển đổi qua lại giữa type password và text
        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        passwordInput.setAttribute('type', type);

        // Đổi icon mắt mở / mắt đóng
        eyeIcon.classList.toggle('bi-eye');
        eyeIcon.classList.toggle('bi-eye-slash');
    });
</script>
</body>
</html>