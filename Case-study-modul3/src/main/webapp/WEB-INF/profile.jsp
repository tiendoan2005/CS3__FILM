<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông Tin Cá Nhân - CINE STARS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #1f1c2c 0%, #928dab 100%);
            --accent-color: #ffc107;
            --dark-blue: #1f1c2c;
        }

        html, body {
            height: 100%;
            margin: 0;
            display: flex;
            flex-direction: column;
            background-color: #f8f9fa;
            font-family: 'Inter', sans-serif;
        }

        body {
            padding-top: 75px;
        }

        /* Header Style */
        .fixed-header {
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            background: var(--primary-gradient);
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
        }

        /* Profile Card */
        .profile-card {
            border: none;
            border-radius: 20px;
            background-color: #ffffff;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.04);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .profile-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
        }

        .profile-header-bg {
            background: var(--primary-gradient);
            height: 140px;
            position: relative;
        }

        .avatar-wrapper {
            margin-top: -70px;
            text-align: center;
            position: relative;
            z-index: 2;
        }

        .avatar-icon {
            width: 120px;
            height: 120px;
            background-color: var(--accent-color);
            color: var(--dark-blue);
            font-size: 3.5rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            border: 6px solid #ffffff;
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        }

        /* Info Rows */
        .info-label {
            color: #6c757d;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .info-value {
            color: #212529;
            font-weight: 600;
            font-size: 0.95rem;
        }

        .info-row {
            padding: 14px 0;
            border-bottom: 1px dashed #e9ecef;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        /* Buttons custom */
        .btn-custom {
            padding: 10px 20px;
            border-radius: 12px;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .btn-custom:hover {
            transform: translateY(-1px);
        }

        /* Footer */
        .footer {
            background-color: var(--dark-blue);
            color: #a8aeb4;
            text-align: center;
            padding: 25px 0;
            margin-top: auto;
            font-size: 0.85rem;
            border-top: 1px solid rgba(255,255,255,0.05);
        }
    </style>
</head>
<body>

<header class="fixed-header">
    <div class="container py-3 d-flex justify-content-between align-items-center">
        <h1 class="navbar-brand h4 mb-0">
            <a href="${pageContext.request.contextPath}/movies" class="text-white text-decoration-none d-flex align-items-center fw-bold">
                <i class="bi bi-film me-2 text-warning fs-3"></i>CINE STARS
            </a>
        </h1>
        <nav>
            <a href="${pageContext.request.contextPath}/movies" class="btn btn-sm btn-outline-light px-3 rounded-pill">
                <i class="bi bi-arrow-left me-1"></i> Trang chủ
            </a>
        </nav>
    </div>
</header>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">

            <div class="profile-card mb-4">
                <div class="profile-header-bg"></div>

                <div class="avatar-wrapper">
                    <div class="avatar-icon">
                        <i class="bi bi-person-circle"></i>
                    </div>
                </div>

                <div class="card-body p-4 pt-3">
                    <div class="text-center mb-4">
                        <h3 class="fw-bold text-dark mb-1">${userProfile.username}</h3>
                        <span class="badge bg-light text-secondary border px-3 py-1 rounded-pill small">
                            Thành viên Cine Stars
                        </span>
                    </div>

                    <div class="px-2">
                        <div class="row align-items-center info-row">
                            <div class="col-sm-4 info-label">
                                <i class="bi bi-person-vcard me-2 text-muted"></i>Mã tài khoản
                            </div>
                            <div class="col-sm-8 info-value text-secondary font-monospace">
                                #USER-${userProfile.id}
                            </div>
                        </div>

                        <div class="row align-items-center info-row">
                            <div class="col-sm-4 info-label">
                                <i class="bi bi-envelope me-2 text-muted"></i>Địa chỉ Email
                            </div>
                            <div class="col-sm-8 info-value">
                                ${userProfile.email}
                            </div>
                        </div>

                        <div class="row align-items-center info-row mb-2">
                            <div class="col-sm-4 info-label">
                                <i class="bi bi-wallet2 me-2 text-muted"></i>Số dư ví
                            </div>
                            <div class="col-sm-8 info-value">
                                <span class="text-success fw-bold fs-5">
                                    <fmt:formatNumber value="${userProfile.balance}" type="number" pattern="###,###"/> đ
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-center gap-3 my-4">
                        <a href="${pageContext.request.contextPath}/edit-profile" class="text-decoration-none small text-primary fw-medium">
                            <i class="bi bi-pencil-square me-1"></i>Cập nhật thông tin
                        </a>
                        <span class="text-muted opacity-25">|</span>
                        <a href="${pageContext.request.contextPath}/change-password" class="text-decoration-none small text-danger fw-medium">
                            <i class="bi bi-shield-lock me-1"></i>Đổi mật khẩu
                        </a>
                    </div>
                </div>

                <div class="card-footer bg-light border-0 p-4 row g-2 m-0 text-center">
                    <div class="col-sm-6">
                        <a href="${pageContext.request.contextPath}/booking-history" class="btn btn-outline-dark btn-custom w-100 d-flex align-items-center justify-content-center">
                            <i class="bi bi-clock-history me-2"></i> Lịch sử đặt vé
                        </a>
                    </div>
                    <div class="col-sm-6">
                        <a href="${pageContext.request.contextPath}/movies" class="btn btn-warning btn-custom w-100 d-flex align-items-center justify-content-center fw-bold text-dark">
                            <i class="bi bi-plus-circle-fill me-2"></i> Đặt vé ngay
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p class="mb-1 fw-medium">&copy; 2026 CINE STARS Cinema System.</p>
        <p class="mb-0 small text-muted opacity-75">Dự án Case Study Module 3 - Java Servlet & JSP</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>