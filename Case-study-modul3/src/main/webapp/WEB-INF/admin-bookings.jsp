<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Đặt Vé - CINE STARS</title>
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
        .badge-success-custom { background-color: #e8f5e9; color: #2e7d32; font-weight: 600; }
        .badge-danger-custom { background-color: #ffeae6; color: #dd3333; font-weight: 600; }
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
            <li class="active"><a href="${pageContext.request.contextPath}/admin-bookings"><i class="bi bi-ticket-perforated-fill me-3"></i>Quản lý đặt vé</a></li>
            <li class="mt-5"><a href="${pageContext.request.contextPath}/movies" class="text-info"><i class="bi bi-box-arrow-up-right me-3"></i>Vào trang User</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="mb-4">
            <h3 class="fw-bold mb-0">Hệ Thống Đơn Đặt Vé</h3>
            <p class="text-muted small mb-0">Xem danh sách hóa đơn mua vé xem phim và xử lý hủy đơn khi cần thiết.</p>
        </div>

        <div class="card custom-card p-4">
            <div class="table-responsive">
                <table class="table align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Mã Đơn</th>
                            <th>Khách Hàng</th>
                            <th>Bộ Phim</th>
                            <th>Suất Chiếu</th>
                            <th>Ghế Chọn</th>
                            <th>Tổng Tiền</th>
                            <th>Trạng Thái</th>
                            <th class="text-end">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="bk" items="${bookingList}">
                            <tr>
                                <td class="fw-bold text-secondary">#VE${bk.id}</td>

                                <td class="fw-semibold text-dark">${bk.userName}</td>

                                <td class="text-primary fw-bold">${bk.movieTitle}</td>

                                <td>
                                    <span class="badge bg-light text-dark border border-secondary-subtle">
                                        <i class="bi bi-clock me-1"></i>${bk.showTime}
                                    </span>
                                    <span class="small text-muted ms-1">${bk.showDate}</span>
                                </td>

                                <td>
                                    <span class="badge bg-secondary">${bk.seatNumber}</span>
                                </td>

                                <td class="fw-bold text-danger">
                                    <fmt:formatNumber value="${bk.totalPrice}" type="number" pattern="###,###"/> đ
                                </td>

                                <td class="text-center">
                                    <c:choose>
                                        <c:when test="${bk.status eq 'SUCCESS'}">
                                            <span class="badge bg-success-subtle text-success px-3 py-2 rounded-pill fw-bold">Thành công</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger-subtle text-danger px-3 py-2 rounded-pill fw-bold">Đã hủy vé</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="text-end"> <c:if test="${bk.status eq 'SUCCESS'}">
                                        <a href="${pageContext.request.contextPath}/admin-bookings?action=cancel&id=${bk.id}"
                                           class="btn btn-outline-danger btn-sm rounded-3"
                                           onclick="return confirm('Bạn có chắc chắn muốn hủy đơn đặt vé này không?')">
                                            <i class="bi bi-x-circle me-1"></i> Hủy vé
                                        </a>
                                    </c:if>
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