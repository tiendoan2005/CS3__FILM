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
        html, body { height: 100%; margin: 0; display: flex; flex-direction: column; background-color: #f4f6f9; }
        body { padding-top: 85px; }
        .fixed-header {
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            background: linear-gradient(135deg, #1f1c2c 0%, #928dab 100%);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .card-custom { border: none; border-radius: 16px; box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06); }
        .footer { background-color: #1f1c2c; color: #adb5bd; text-align: center; padding: 20px 0; margin-top: auto; font-size: 0.9rem; }
    </style>
</head>
<body>

<header class="fixed-header">
    <div class="container py-2 d-flex justify-content-between align-items-center">
        <h1 class="navbar-brand h4 mb-0">
            <a href="${pageContext.request.contextPath}/movies" class="text-white text-decoration-none">
                <i class="bi bi-film me-2 text-warning"></i>CINE STARS
            </a>
        </h1>
        <nav>
            <a href="${pageContext.request.contextPath}/profile" class="btn btn-sm btn-outline-light px-3 rounded-3">
                <i class="bi bi-arrow-left me-1"></i> Quay lại hồ sơ
            </a>
        </nav>
    </div>
</header>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card card-custom p-4">
                <h3 class="fw-bold text-center text-dark mb-4"><i class="bi bi-shield-lock-fill text-warning me-2"></i>ĐỔI MẬT KHẨU</h3>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger text-center small rounded-3 mb-3">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/change-password" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold text-secondary">Mật khẩu hiện tại:</label>
                        <input type="password" class="form-control" name="currentPassword" required placeholder="Nhập mật khẩu cũ">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold text-secondary">Mật khẩu mới:</label>
                        <input type="password" class="form-control" name="newPassword" minlength="6" required placeholder="Tối thiểu 6 ký tự">
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold text-secondary">Xác nhận mật khẩu mới:</label>
                        <input type="password" class="form-control" name="confirmPassword" minlength="6" required placeholder="Nhập lại mật khẩu mới">
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-warning fw-bold py-2 rounded-3 text-dark">
                            XÁC NHẬN THAY ĐỔI <i class="bi bi-check-circle-fill ms-1"></i>
                        </button>
                        <a href="${pageContext.request.contextPath}/profile" class="btn btn-light py-2 rounded-3 border">Hủy bỏ</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p class="mb-1">&copy; 2026 CINE STARS Cinema System.</p>
    </div>
</footer>

</body>
</html>