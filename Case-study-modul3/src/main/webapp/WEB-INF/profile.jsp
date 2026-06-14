<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông Tin Cá Nhân - CINE STARS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%; margin: 0; display: flex; flex-direction: column; background-color: #f4f6f9;
        }
        body { padding-top: 85px; }
        .fixed-header {
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            background: linear-gradient(135deg, #1f1c2c 0%, #928dab 100%);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .profile-card {
            border: none; border-radius: 16px; background-color: #ffffff;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06); overflow: hidden;
        }
        .profile-header-bg {
            background: linear-gradient(135deg, #928dab 0%, #1f1c2c 100%);
            height: 120px;
        }
        .avatar-wrapper {
            margin-top: -60px; text-align: center;
        }
        .avatar-icon {
            width: 110px; height: 110px; background-color: #ffc107;
            color: #1f1c2c; font-size: 3rem; display: inline-flex;
            align-items: center; justify-content: center;
            border-radius: 50%; border: 5px solid #ffffff; shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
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
            <a href="${pageContext.request.contextPath}/movies" class="btn btn-sm btn-outline-light px-3 rounded-3">
                <i class="bi bi-arrow-left me-1"></i> Quay lại trang chủ
            </a>
        </nav>
    </div>
</header>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">

            <div class="profile-card mb-4">
                <div class="profile-header-bg"></div>
                <div class="avatar-wrapper">
                    <div class="avatar-icon shadow-sm">
                        <i class="bi bi-person-fill"></i>
                    </div>
                </div>

                <div class="card-body p-4 pt-3">
                    <h3 class="text-center fw-bold text-dark mb-1">${userProfile.username}</h3>
                    <p class="text-center text-muted small mb-4">Thành viên hệ thống Cine Stars</p>

                    <hr class="text-muted opacity-25">

                    <div class="row g-3 py-2">
                        <div class="col-sm-4 text-secondary fw-semibold">
                            <i class="bi bi-person-vcard me-2"></i>Mã tài khoản:
                        </div>
                        <div class="col-sm-8 text-dark font-monospace fw-bold">
                            #USER-${userProfile.id}
                        </div>
                    </div>

                    <div class="row g-3 py-2 border-top border-light">
                        <div class="col-sm-4 text-secondary fw-semibold">
                            <i class="bi bi-envelope me-2"></i>Địa chỉ Email:
                        </div>
                        <div class="col-sm-8 text-dark">
                            ${userProfile.email}
                        </div>
                    </div>

                    <div class="row g-3 py-2 border-top border-light mb-3">
                        <div class="col-sm-4 text-secondary fw-semibold">
                            <i class="bi bi-wallet2 me-2"></i>Số dư ví điện tử:
                        </div>
                        <div class="col-sm-8">
                            <span class="badge bg-success px-3 py-2 rounded-3 fs-6 fw-bold">
                                <fmt:formatNumber value="${userProfile.balance}" type="number" pattern="###,###"/> đ
                            </span>
                        </div>
                    </div>
                </div>

                <div class="card-footer bg-light border-0 p-3 text-center">
                    <a href="${pageContext.request.contextPath}/booking-history" class="btn btn-primary btn-sm rounded-3 px-3 me-2">
                        <i class="bi bi-clock-history me-1"></i> Lịch sử đặt vé
                    </a>
                    <a href="${pageContext.request.contextPath}/change-password" class="btn btn-outline-danger btn-sm rounded-3 px-3 me-2">
                        <i class="bi bi-shield-lock me-1"></i> Đổi mật khẩu
                    </a>
                    <a href="${pageContext.request.contextPath}/movies" class="btn btn-warning btn-sm rounded-3 px-3 fw-semibold">
                        <i class="bi bi-plus-circle me-1"></i> Đặt vé ngay
                    </a>
                </div>
            </div>

        </div>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p class="mb-1">&copy; 2026 CINE STARS Cinema System.</p>
        <p class="mb-0 small text-muted">Dự án Case Study Module 3 - Java Servlet & JSP</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>