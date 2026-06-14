<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Suất Chiếu - CINE STARS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f4f6f9; }
        .wrapper { display: flex; }
        #sidebar { min-width: 260px; max-width: 260px; background: #1e1e2f; color: #fff; min-height: 100vh; }
        #sidebar .sidebar-header { padding: 20px; background: #141423; text-align: center; border-bottom: 1px solid #2b2b40; }
        #sidebar ul li a { padding: 12px 25px; display: block; color: #b3b3cc; text-decoration: none; }
        #sidebar ul li.active > a, #sidebar ul li a:hover { color: #fff; background: #34344d; border-left: 4px solid #ff4757; }
        #content { width: 100%; padding: 30px; }
        .custom-card { background: #fff; border: none; border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.03); }
        .table-poster { width: 45px; height: 60px; object-fit: cover; border-radius: 6px; }
        .badge-room { background-color: #e8f5e9; color: #2e7d32; font-weight: 600; padding: 6px 12px; border-radius: 8px; }
    </style>
</head>
<body>

<div class="wrapper">
    <nav id="sidebar">
        <div class="sidebar-header">
            <h4 class="mb-0 text-danger fw-bold"><i class="bi bi-film me-2"></i>CINE STARS</h4>
        </div>
        <ul class="list-unstyled components">
            <li><a href="${pageContext.request.contextPath}/admin-movies"><i class="bi bi-collection-play-fill me-3"></i>Quản lý phim</a></li>
            <li><a href="${pageContext.request.contextPath}/admin-showtimes"><i class="bi bi-calendar2-event-fill me-3"></i>Quản lý suất chiếu</a></li>
            <li><a href="${pageContext.request.contextPath}/admin-bookings"><i class="bi bi-ticket-perforated-fill me-3"></i>Quản lý đặt vé</a></li>
            <li class="mt-5"><a href="${pageContext.request.contextPath}/movies" class="text-info"><i class="bi bi-box-arrow-up-right me-3"></i>Vào trang User</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold mb-0">Lịch Trình Suất Chiếu</h3>
                <p class="text-muted small mb-0">Cấu hình thời gian, phòng chiếu và giá vé cho từng bộ phim.</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin-showtimes?action=add" class="btn btn-danger fw-semibold px-4 py-2 rounded-pill shadow-sm">
                <i class="bi bi-plus-circle me-2"></i>Thêm lịch chiếu mới
            </a>
        </div>

        <div class="card custom-card p-4">
            <div class="table-responsive">
                <table class="table align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Mã Suất</th>
                            <th>Poster</th>
                            <th>Tên Phim</th>
                            <th>Ngày Chiếu</th>
                            <th>Giờ Chiếu</th>
                            <th>Phòng Chiếu</th>
                            <th>Giá Vé</th>
                            <th class="text-end">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="st" items="${showtimeList}">
                            <tr>
                                <td class="font-monospace fw-bold text-secondary">#${st.id}</td>
                                <td><img src="${st.movie.posterUrl}" class="table-poster" alt="poster"></td>
                                <td><strong class="text-dark">${st.movie.title}</strong></td>
                                <td class="fw-medium">${st.showDate}</td>
                                <td><span class="badge bg-dark px-2 py-1"><i class="bi bi-clock me-1"></i>${st.showTime}</span></td>
                                <td><span class="badge badge-room">${st.roomName}</span></td>
                                <td class="text-danger fw-bold"><fmt:formatNumber value="${st.ticketPrice}" type="currency" currencySymbol="₫"/></td>
                                <td class="text-end">
                                    <a href="${pageContext.request.contextPath}/admin-showtimes?action=delete&id=${st.id}"
                                       class="btn btn-sm btn-outline-danger border-0"
                                       onclick="return confirm('Bạn có chắc muốn hủy suất chiếu này?')">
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

</body>
</html>