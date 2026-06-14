<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch Sử Đặt Vé - CINE STARS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; padding-top: 40px; }
        .history-card { border: none; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); }
        .table img { width: 50px; height: 70px; object-fit: cover; border-radius: 6px; }
    </style>
</head>
<body>

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark"><i class="bi bi-clock-history text-primary me-2"></i>LỊCH SỬ ĐẶT VÉ</h2>
        <a href="movies" class="btn btn-outline-secondary rounded-3"><i class="bi bi-arrow-left me-1"></i> Quay lại trang chủ</a>
    </div>

    <div class="card history-card">
        <div class="card-body p-4">
            <c:choose>
                <c:when test="${empty historyList}">
                    <div class="text-center py-5">
                        <i class="bi bi-ticket-perforated text-muted" style="font-size: 4rem;"></i>
                        <p class="text-secondary mt-3">Bạn chưa thực hiện giao dịch đặt vé nào tại hệ thống rạp Cine Stars.</p>
                        <a href="movies" class="btn btn-primary mt-2">Đặt vé ngay bây giờ</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                            <tr>
                                <th scope="col">Mã Vé</th>
                                <th scope="col">Phim</th>
                                <th scope="col">Ngày Chiếu</th>
                                <th scope="col">Thời Gian Đặt Giao Dịch</th>
                                <th scope="col" class="text-end">Giá Vé</th>
                                <th scope="col" class="text-center">Trạng Thái</th>
                            </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="ticket" items="${historyList}">
                                    <tr>
                                        <td class="fw-bold text-secondary">#CS-${ticket.id}</td>
                                        <td>
                                            <div class="d-flex align-items-center gap-3">
                                                <img src="${ticket.posterUrl}" style="width: 45px; height: 60px; object-fit: cover; border-radius: 6px;">
                                                <div>
                                                    <span class="fw-semibold text-dark d-block">${ticket.movieTitle}</span>
                                                    <small class="text-muted"><i class="bi bi-door-open"></i> ${ticket.roomName}</small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge bg-info text-dark d-block mb-1">${ticket.showDate}</span>
                                            <span class="text-primary fw-bold"><i class="bi bi-clock"></i> ${ticket.showTime}</span>
                                        </td>
                                        <td>
                                            <div class="text-dark fw-semibold">Ghế: <span class="badge bg-dark">${ticket.seatNumber}</span></div>
                                            <div class="text-muted small mt-1">
                                                <i class="bi bi-calendar-check"></i> <fmt:formatDate value="${ticket.bookingTime}" pattern="dd/MM HH:mm"/>
                                            </div>
                                        </td>
                                        <td class="text-end fw-bold text-danger">
                                            <fmt:formatNumber value="${ticket.totalPrice}" pattern="###,###"/> đ
                                        </td>
                                        <td class="text-center">
                                            <span class="badge bg-success-subtle text-success px-3 py-2 rounded-pill fw-bold">Thành công</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>