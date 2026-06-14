<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Danh Sách Phim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        html, body {
            height: 100%;
            margin: 0;
            display: flex;
            flex-direction: column;
            background-color: #f4f6f9;
        }
        body { padding-top: 85px; }
        .fixed-header {
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            background: linear-gradient(135deg, #1f1c2c 0%, #928dab 100%);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .navbar-brand { font-weight: 700; letter-spacing: 0.5px; }

        /* Movie Card Nâng Cấp */
        .movie-card {
            flex: 1; display: flex; flex-direction: column;
            border: none; border-radius: 16px; overflow: hidden;
            background-color: #ffffff; box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            margin-bottom: 30px; position: relative;
        }
        .movie-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
        }

        /* Khung ảnh Poster */
        .poster-wrapper {
            position: relative; width: 100%; height: 340px; overflow: hidden;
            background-color: #e9ecef;
        }
        .movie-poster {
            width: 100%; height: 100%; object-fit: cover;
            transition: transform 0.5s ease;
        }
        .movie-card:hover .movie-poster { transform: scale(1.08); }

        /* Nhãn độ tuổi đè lên ảnh */
        .age-badge {
            position: absolute; top: 12px; left: 12px;
            padding: 4px 8px; border-radius: 6px; font-weight: bold; font-size: 12px; color: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }
        .badge-p { background-color: #28a745; } /* Mọi lứa tuổi */
        .badge-t13 { background-color: #ffc107; color: #212529; }
        .badge-t16 { background-color: #fd7e14; }
        .badge-t18 { background-color: #dc3545; }

        .movie-body { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; justify-content: space-between; }
        .movie-title { font-weight: 700; font-size: 1.25rem; color: #212529; line-height: 1.4; margin-bottom: 8px; }
        .movie-info { font-size: 0.9rem; color: #6c757d; margin-bottom: 4px; }
        .movie-info i { width: 20px; color: #495057; }

        main { flex: 1; }
        .footer { background-color: #1f1c2c; color: #adb5bd; text-align: center; padding: 20px 0; margin-top: auto; font-size: 0.9rem; }
        .carousel img { height: 380px; object-fit: cover; }

        /* Thanh danh mục phim dưới Slide */
        .nav-underline-custom { gap: 20px; border-bottom: 2px solid #dee2e6; padding-bottom: 0; }
        .nav-link-custom {
            position: relative; font-size: 1.1rem; font-weight: 600; color: #6c757d;
            text-decoration: none; padding: 10px 5px; transition: all 0.2s ease;
        }
        .nav-link-custom::after {
            content: ""; position: absolute; left: 0; bottom: -2px; height: 3px; width: 0;
            background-color: #0d6efd; transition: width 0.2s ease;
        }
        .nav-link-custom:hover { color: #0d6efd; }
        .nav-link-custom:hover::after { width: 100%; }
        .nav-link-custom.active { color: #0d6efd; }
        .nav-link-custom.active::after { width: 100%; }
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

        <form action="${pageContext.request.contextPath}/movies" method="get" class="d-flex" style="width: 350px;">
            <input type="hidden" name="action" value="search">
            <div class="input-group">
                <input class="form-control" type="search" name="keyword" value="${param.keyword}" placeholder="Tìm tên phim, thể loại..." aria-label="Search" required>
                <button class="btn btn-warning" type="submit"><i class="bi bi-search"></i></button>
            </div>
        </form>

        <nav>
            <ul class="nav align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">

                            <a class="nav-link dropdown-toggle text-warning fw-bold small d-flex align-items-center gap-2"
                               href="#" id="userDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">

                                <span class="badge bg-success text-white px-2 py-1.5 rounded-3 d-flex align-items-center gap-1 shadow-sm fw-bold">
                                    <i class="bi bi-wallet2 text-white-50"></i>
                                    <fmt:formatNumber value="${sessionScope.user.balance}" type="number" pattern="###,###"/> đ
                                </span>

                                <span class="text-white border-start ps-2 border-secondary d-none d-sm-inline">
                                        ${sessionScope.user.username}
                                </span>
                            </a>

                            <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2" aria-labelledby="userDropdown" style="min-width: 230px;">

                                <li>
                                    <a class="dropdown-item py-2 fw-semibold text-primary" href="#" data-bs-toggle="modal" data-bs-target="#depositModal">
                                        <i class="bi bi-database-fill-add me-2"></i>Nạp thêm tiền vào ví
                                    </a>
                                </li>

                                <li><hr class="dropdown-divider"></li>

                                <li>
                                    <a class="dropdown-item py-2" href="${pageContext.request.contextPath}/profile">
                                        <i class="bi bi-person-vcard text-secondary me-2"></i>Thông tin cá nhân
                                    </a>
                                </li>
                                <li>
                                    <a class="dropdown-item py-2" href="${pageContext.request.contextPath}/booking-history">
                                        <i class="bi bi-clock-history text-success me-2"></i>Lịch sử đặt vé
                                    </a>
                                </li>

                                <c:if test="${sessionScope.user.role eq 'admin'}">
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <a class="dropdown-item py-2 text-danger fw-semibold" href="${pageContext.request.contextPath}/admin-movies?action=list">
                                            <i class="bi bi-gear-fill me-2"></i>Trang quản trị Rạp
                                        </a>
                                    </li>
                                </c:if>

                                <li><hr class="dropdown-divider"></li>
                                <li>
                                    <a class="dropdown-item py-2 text-secondary" href="${pageContext.request.contextPath}/logout">
                                        <i class="bi bi-box-arrow-right me-2"></i>Đăng xuất
                                    </a>
                                </li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item me-2">
                            <a class="btn btn-sm btn-outline-light px-3" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-sm btn-warning px-3 fw-semibold" href="${pageContext.request.contextPath}/register">Đăng ký</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </nav>
    </div>
</header>

<div class="modal fade" id="depositModal" tabindex="-1" aria-labelledby="depositModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered text-dark">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 16px;">
            <div class="modal-header bg-warning text-dark border-0 py-3" style="border-top-left-radius: 16px; border-top-right-radius: 16px;">
                <h5 class="modal-title fw-bold" id="depositModalLabel"><i class="bi bi-database-fill-add me-2"></i>NẠP TIỀN HỆ THỐNG</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/deposit" method="post">
                <div class="modal-body p-4">
                    <input type="hidden" name="userId" value="${sessionScope.user.id}">
                    <p class="text-muted small mb-3">Nhập số tiền ảo bạn muốn nạp vào ví hệ thống Cine Stars để test chức năng trừ tiền đặt vé.</p>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Số tiền nạp (đ):</label>
                        <div class="input-group input-group-lg">
                            <span class="input-group-text bg-light fw-bold text-success">VND</span>
                            <input type="number" class="form-control text-success fw-bold" name="amount" min="10000" step="10000" value="200000" required>
                        </div>
                        <div class="form-text mt-2 text-danger font-monospace">* Tối thiểu 10.000đ mỗi lượt giao dịch.</div>
                    </div>
                </div>
                <div class="modal-footer border-0 p-3 bg-light" style="border-bottom-left-radius: 16px; border-bottom-right-radius: 16px;">
                    <button type="button" class="btn btn-secondary px-3" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn btn-success px-4 fw-bold">XÁC NHẬN NẠP <i class="bi bi-caret-right-fill"></i></button>
                </div>
            </form>
        </div>
    </div>
</div>

<main class="container py-4">
    <c:if test="${not empty sessionScope.message}">
        <div class="alert alert-info alert-dismissible fade show text-center rounded-3 mb-4 shadow-sm" role="alert">
            <i class="bi bi-info-circle-fill me-2"></i> ${sessionScope.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="message" scope="session" />
    </c:if>

    <div id="movieCarousel" class="carousel slide mb-5 shadow-sm rounded-4 overflow-hidden" data-bs-ride="carousel">
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=1200&auto=format&fit=crop" class="d-block w-100" alt="Slide 1">
            </div>
            <div class="carousel-item">
                <img src="https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=1200&auto=format&fit=crop" class="d-block w-100" alt="Slide 2">
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#movieCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#movieCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
        </button>
    </div>

    <div class="d-flex justify-content-start mb-4 nav nav-underline-custom">
        <a href="#" class="nav-link-custom active">Phim đang chiếu</a>
        <a href="#" class="nav-link-custom">Phim sắp chiếu</a>
        <a href="#" class="nav-link-custom">Suất chiếu đặc biệt</a>
    </div>

    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-4">
            <c:forEach var="movie" items="${movieList}">
                <div class="col d-flex">
                    <div class="movie-card">

                        <a href="${pageContext.request.contextPath}/movies?action=detail&id=${movie.id}" class="text-decoration-none">
                            <div class="poster-wrapper">

                                <c:choose>
                                    <c:when test="${empty movie.posterUrl}">
                                        <img src="https://images.unsplash.com/photo-1485846234645-a62644f84728?q=80&w=500" class="movie-poster" alt="${movie.title}">
                                    </c:when>

                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${movie.posterUrl.startsWith('http://') || movie.posterUrl.startsWith('https://')}">
                                                <img src="${movie.posterUrl}" class="movie-poster" alt="${movie.title}">
                                            </c:when>

                                            <c:otherwise>
                                                <img src="${pageContext.request.contextPath}/${movie.posterUrl}" class="movie-poster" alt="${movie.title}">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>

                                <span class="age-badge badge-t16">T16</span>
                            </div>
                        </a>

                        <div class="movie-body">
                            <div>
                                <a href="${pageContext.request.contextPath}/movies?action=detail&id=${movie.id}" class="text-decoration-none text-dark">
                                    <div class="movie-title text-truncate-2" title="${movie.title}">${movie.title}</div>
                                </a>

                                <div class="movie-info mt-2">
                                    <i class="bi bi-tags-fill"></i> <strong>Thể loại:</strong> ${movie.genre}
                                </div>
                                <div class="movie-info">
                                    <i class="bi bi-clock-fill"></i> <strong>Thời lượng:</strong> ${movie.duration} phút
                                </div>
                            </div>
                            <div class="mt-4 pt-3 border-top d-flex justify-content-end">
                                <a href="${pageContext.request.contextPath}/book-ticket?movieId=${movie.id}" class="btn btn-primary px-4 fw-semibold rounded-3">
                                    <i class="bi bi-ticket-perforated me-1"></i> Đặt vé
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
</main>
<footer class="footer">
    <div class="container">
        <p class="mb-1">&copy; 2026 CINE STARS Cinema System.</p>
        <p class="mb-0 small text-muted">Dự án Case Study Module 3 - Java Servlet & JSP</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 1. Tab active switcher (Giữ nguyên code cũ của bạn)
    document.querySelectorAll('.nav-link-custom').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelectorAll('.nav-link-custom').forEach(el => el.classList.remove('active'));
            this.classList.add('active');
        });
    });

    // 2. TỰ ĐỘNG ẨN THÔNG BÁO NẠP TIỀN SAU 5 GIÂY
    document.addEventListener("DOMContentLoaded", function () {
        // Tìm thẻ alert hiển thị thông báo
        const alertElement = document.querySelector('.main .alert, main .alert');

        if (alertElement) {
            setTimeout(function () {
                const bsAlert = new bootstrap.Alert(alertElement);
                bsAlert.close();
            }, 5000);
        }
    });
</script>
</body>
</html>