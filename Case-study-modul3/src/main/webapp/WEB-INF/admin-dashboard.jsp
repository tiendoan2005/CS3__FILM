<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bảng Điều Khiển Quản Trị - CINE STARS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f4f6f9; color: #333; overflow-x: hidden; }

        /* Cấu trúc Layout Sidebar + Main Content */
        .wrapper { display: flex; align-items: stretch; }
        #sidebar { min-width: 260px; max-width: 260px; background: #1e1e2f; color: #fff; min-height: 100vh; transition: all 0.3s; }
        #sidebar .sidebar-header { padding: 20px; background: #141423; text-align: center; border-bottom: 1px solid #2b2b40; }
        #sidebar ul.components { padding: 20px 0; }
        #sidebar ul li a { padding: 12px 25px; font-size: 1.1rem; display: block; color: #b3b3cc; text-decoration: none; transition: 0.2s; }
        #sidebar ul li a:hover, #sidebar ul li.active > a { color: #fff; background: #34344d; border-left: 4px solid #ff4757; }

        #content { width: 100%; padding: 30px; min-height: 100vh; }

        /* Thẻ thống kê */
        .stat-card { border: none; border-radius: 14px; padding: 20px; background: #fff; box-shadow: 0 5px 15px rgba(0,0,0,0.02); transition: 0.3s; }
        .stat-card:hover { transform: translateY(-4px); box-shadow: 0 8px 25px rgba(0,0,0,0.06); }
        .icon-box { width: 52px; height: 52px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 24px; }

        /* Bảng phim chuyên nghiệp */
        .custom-card { background: #white; border: none; border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.03); }
        .table-modern thead th { background-color: #f8f9fa; color: #6c757d; font-weight: 600; text-transform: uppercase; font-size: 0.75rem; letter-spacing: 0.5px; border-bottom: 1px solid #ebeef2; padding: 15px; }
        .table-modern tbody td { padding: 15px; border-bottom: 1px solid #ebeef2; vertical-align: middle; }
        .table-poster { width: 50px; height: 68px; object-fit: cover; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }

        /* Định dạng Badge và Nút thao tác */
        .badge-genre { background-color: #e1e7ff; color: #3b5998; font-weight: 500; padding: 6px 12px; border-radius: 8px; }
        .btn-action { width: 36px; height: 36px; border-radius: 10px; display: inline-flex; align-items: center; justify-content: center; transition: 0.2s; }
    </style>
</head>
<body>

<div class="wrapper">
    <nav id="sidebar">
        <div class="sidebar-header">
            <h4 class="mb-0 text-danger fw-bold"><i class="bi bi-film me-2"></i>CINE STARS</h4>
            <small class="text-muted text-uppercase tracking-wider" style="font-size: 10px">Hệ thống quản trị</small>
        </div>
        <ul class="list-unstyled components">
            <li><a href="${pageContext.request.contextPath}/admin-movies"><i class="bi bi-collection-play-fill me-3"></i>Quản lý phim</a></li>
            <li><a href="${pageContext.request.contextPath}/admin-showtimes"><i class="bi bi-calendar2-event-fill me-3"></i>Quản lý suất chiếu</a></li>
            <li><a href="${pageContext.request.contextPath}/admin-bookings"><i class="bi bi-ticket-perforated-fill me-3"></i>Quản lý đặt vé</a></li>
            <li class="mt-5"><a href="${pageContext.request.contextPath}/movies" class="text-info"><i class="bi bi-box-arrow-up-right me-3"></i>Vào trang User</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4 pb-3 border-bottom">
            <div>
                <h3 class="fw-bold mb-0 text-dark">Danh Sách Phim</h3>
                <p class="text-muted mb-0 small">Quản lý, thêm, sửa đổi thông tin phim hiển thị trên rạp.</p>
            </div>
            <div class="d-flex align-items-center">
                <div class="text-end me-3">
                    <span class="d-block fw-semibold text-dark">${sessionScope.user.username}</span>
                    <span class="badge bg-danger-subtle text-danger px-2 py-1 rounded small">Quản trị viên</span>
                </div>
                <div class="icon-box bg-dark text-white rounded-circle"><i class="bi bi-person-fill-gear"></i></div>
            </div>
        </div>

        <div class="row g-4 mb-4">
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="stat-card d-flex align-items-center">
                    <div class="icon-box bg-primary-subtle text-primary me-3"><i class="bi bi-camera-reels"></i></div>
                    <div>
                        <span class="text-muted small d-block">Tổng số phim</span>
                        <h4 class="fw-bold mb-0">12 bộ phim</h4>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="stat-card d-flex align-items-center">
                    <div class="icon-box bg-success-subtle text-success me-3"><i class="bi bi-currency-dollar"></i></div>
                    <div>
                        <span class="text-muted small d-block">Doanh thu tháng</span>
                        <h4 class="fw-bold mb-0">45.2M ₫</h4>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="stat-card d-flex align-items-center">
                    <div class="icon-box bg-warning-subtle text-warning me-3"><i class="bi bi-ticket"></i></div>
                    <div>
                        <span class="text-muted small d-block">Vé bán ra ngày</span>
                        <h4 class="fw-bold mb-0">1,420 vé</h4>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="stat-card d-flex align-items-center">
                    <div class="icon-box bg-danger-subtle text-danger me-3"><i class="bi bi-heart-fill"></i></div>
                    <div>
                        <span class="text-muted small d-block">Đánh giá tốt</span>
                        <h4 class="fw-bold mb-0">94%</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <div class="search-box position-relative" style="width: 300px;">
                <i class="bi bi-search position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                <input type="text" class="form-control ps-5 rounded-pill border-0 shadow-sm" placeholder="Tìm tên phim nhanh...">
            </div>
            <a href="${pageContext.request.contextPath}/admin-movies?action=add" class="btn btn-danger fw-semibold px-4 py-2 rounded-pill shadow-sm">
                <i class="bi bi-plus-circle me-2"></i>Thêm phim mới
            </a>
        </div>

        <div class="card custom-card p-4">
            <div class="table-responsive">
                <table class="table table-modern align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col" style="width: 80px;">Mã Phim</th>
                            <th scope="col">Hình ảnh</th>
                            <th scope="col">Tên phim / Thể loại</th>
                            <th scope="col">Thời lượng</th>
                            <th scope="col">Ngày Khởi Chiếu</th>
                            <th scope="col" class="text-end">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="movie" items="${movieList}">
                            <tr>
                                <td class="text-secondary font-monospace fw-bold">#${movie.id}</td>
                                <td>
                                    <img src="${movie.posterUrl.startsWith('http') ? movie.posterUrl : pageContext.request.contextPath.concat('/images/').concat(movie.posterUrl)}"
                                         class="table-poster"
                                         alt="${movie.title}">
                                </td>
                                <td>
                                    <div class="fw-bold text-dark mb-1" style="font-size: 1.05rem;">${movie.title}</div>
                                    <span class="badge badge-genre">${movie.genre}</span>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <i class="bi bi-clock text-muted me-2"></i>
                                        <span class="fw-medium">${movie.duration} phút</span>
                                    </div>
                                </td>
                                <td class="text-secondary fw-medium">${movie.startDate}</td>
                                <td class="text-end">
                                    <a href="${pageContext.request.contextPath}/admin-movies?action=edit&id=${movie.id}"
                                       class="btn btn-action btn-outline-warning border-0 me-1" title="Sửa thông tin">
                                        <i class="bi bi-pencil-fill"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin-movies?action=delete&id=${movie.id}"
                                       class="btn btn-action btn-outline-danger border-0" title="Xóa phim"
                                       onclick="return confirm('Hành động này sẽ xóa phim vĩnh viễn khỏi rạp. Xác nhận xóa?')">
                                        <i class="bi bi-trash3-fill"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>