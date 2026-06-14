<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Phim - ${movie.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        html, body { height: 100%; display: flex; flex-direction: column; background-color: #f8f9fa; }
        body { padding-top: 85px; }
        .fixed-header {
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            background: linear-gradient(135deg, #1f1c2c 0%, #928dab 100%);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .movie-banner-bg {
            background: linear-gradient(rgba(0, 0, 0, 0.75), rgba(0, 0, 0, 0.85)),
            url('${movie.posterUrl}') center/cover no-repeat;
            color: white; padding: 60px 0; border-radius: 0 0 24px 24px;
        }
        .detail-poster {
            border-radius: 16px; box-shadow: 0 8px 24px rgba(0,0,0,0.3);
            width: 100%; max-height: 420px; object-fit: cover;
        }
        .info-item { margin-bottom: 12px; font-size: 1.05rem; }
        .footer { background-color: #1f1c2c; color: #adb5bd; text-align: center; padding: 20px 0; margin-top: auto; }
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
            <ul class="nav align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item me-3">
                            <span class="text-light small">Xin chào,</span>
                            <a class="fw-bold text-warning text-decoration-none d-block small" href="#"><i class="bi bi-person-circle me-1"></i>${sessionScope.user.username}</a>
                        </li>
                        <li class="nav-item"><a class="btn btn-sm btn-outline-light px-3" href="${pageContext.request.contextPath}/logout">Đăng xuất</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item me-2"><a class="btn btn-sm btn-outline-light px-3" href="${pageContext.request.contextPath}/login">Đăng nhập</a></li>
                        <li class="nav-item"><a class="btn btn-sm btn-warning px-3 fw-semibold" href="${pageContext.request.contextPath}/register">Đăng ký</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </nav>
    </div>
</header>

<main class="mb-5">
    <div class="movie-banner-bg mb-4">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-4 col-lg-3 mb-4 mb-md-0 text-center">
                    <img src="${not empty movie.posterUrl ? movie.posterUrl : 'https://images.unsplash.com/photo-1485846234645-a62644f84728?q=80&w=500&auto=format&fit=crop'}"
                         class="detail-poster" alt="${movie.title}">
                </div>
                <div class="col-md-8 col-lg-9 ps-md-4">
                    <span class="badge bg-danger mb-2 px-3 py-2 fw-bold">T16</span>
                    <h2 class="display-6 fw-bold mb-3">${movie.title}</h2>

                    <div class="info-item"><i class="bi bi-tags-fill text-warning me-2"></i><strong>Thể loại:</strong> ${movie.genre}</div>
                    <div class="info-item"><i class="bi bi-clock-fill text-warning me-2"></i><strong>Thời lượng:</strong> ${movie.duration} phút</div>
                    <div class="info-item"><i class="bi bi-calendar-event-fill text-warning me-2"></i><strong>Khởi chiếu:</strong> ${movie.startDate}</div>
                    <div class="info-item"><i class="bi bi-calendar-x-fill text-warning me-2"></i><strong>Kết thúc:</strong> ${movie.endDate}</div>

                    <div class="mt-4">
                        <a href="${pageContext.request.contextPath}/book-ticket?movieId=${movie.id}" class="btn btn-warning btn-lg px-5 fw-bold shadow">
                            <i class="bi bi-ticket-perforated-fill me-2"></i> ĐẶT VÉ NGAY
                        </a>
                        <a href="${pageContext.request.contextPath}/movies" class="btn btn-outline-light btn-lg ms-3 px-4">
                            <i class="bi bi-arrow-left me-2"></i>Quay lại
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="row">
            <div class="col-lg-8 bg-white p-4 rounded-3 shadow-sm">
                <h4 class="fw-bold text-dark border-bottom pb-2 mb-3"><i class="bi bi-file-earmark-text me-2 text-primary"></i>Nội dung phim</h4>
                <p class="text-secondary lh-lg" style="text-align: justify;">
                    ${not empty movie.description ? movie.description : 'Nội dung cốt truyện của bộ phim hiện đang được cập nhật hệ thống...'}
                </p>
            </div>
        </div>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p class="mb-1">&copy; 2026 CINE STARS Cinema System.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>