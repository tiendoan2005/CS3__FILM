<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chọn ghế ngồi - ${movie.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #111; color: #fff; }
        .cinema-container { max-width: 800px; margin: 40px auto; background: #1e1e1e; padding: 30px; border-radius: 16px; box-shadow: 0 8px 32px rgba(0,0,0,0.5); }

        /* Thiết kế màn hình rạp phim */
        .screen {
            height: 10px; width: 80%; background: #0d6efd; margin: 0 auto 50px auto;
            box-shadow: 0 6px 20px rgba(13, 110, 253, 0.7); border-radius: 4px;
        }
        .screen-text { text-align: center; color: #6c757d; font-size: 0.85rem; margin-top: -40px; margin-bottom: 40px; letter-spacing: 4px; }

        /* Bố cục sơ đồ ghế */
        .seating-grid {
            display: grid; grid-template-columns: repeat(8, 1fr); gap: 12px; justify-content: center; margin-bottom: 4px;
        }

        /* Ẩn checkbox mặc định, biến label thành ô ghế */
        .seat-option input[type="checkbox"] { display: none; }
        .seat {
            display: block; aspect-ratio: 1; background-color: #444; border-radius: 6px;
            cursor: pointer; transition: all 0.2s ease; text-align: center;
            line-height: 45px; font-weight: bold; font-size: 0.85rem; color: #bbb;
        }
        .seat:hover { background-color: #666; color: #fff; }

        /* Trạng thái ghế đang được click chọn */
        .seat-option input[type="checkbox"]:checked + .seat {
            background-color: #28a745 !important; color: #fff; transform: scale(1.1);
            box-shadow: 0 0 10px rgba(40, 167, 69, 0.5);
        }

        /* Trạng thái ghế đã có người khác mua (Màu đỏ, khóa click) */
        .seat.occupied { background-color: #dc3545 !important; color: #fff; cursor: not-allowed; opacity: 0.6; }

        /* Chú thích loại ghế */
        .legend-item { display: flex; align-items: center; gap: 8px; font-size: 0.9rem; }
        .legend-box { width: 20px; height: 20px; border-radius: 4px; }
    </style>
</head>
<body>

<div class="container">
    <div class="cinema-container">

        <c:if test="${not empty walletError}">
            <div class="alert alert-danger alert-dismissible fade show shadow-sm rounded-3 mb-4" role="alert">
                <div class="d-flex align-items-center">
                    <i class="bi bi-exclamation-triangle-fill fs-4 me-3 text-danger"></i>
                    <div>
                        <h5 class="alert-heading fw-bold mb-1">Thanh toán thất bại!</h5>
                        <p class="mb-0 small text-secondary">${walletError}</p>
                    </div>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <div class="modal fade text-dark" id="depositModal" tabindex="-1" aria-labelledby="depositModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 shadow-lg" style="border-radius: 16px;">
                    <div class="modal-header bg-warning text-dark border-0 py-3" style="border-top-left-radius: 16px; border-top-right-radius: 16px;">
                        <h5 class="modal-title fw-bold" id="depositModalLabel"><i class="bi bi-database-fill-add me-2"></i>NẠP TIỀN HỆ THỐNG</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <form action="${pageContext.request.contextPath}/deposit" method="post">
                        <div class="modal-body p-4">
                            <input type="hidden" name="userId" value="${sessionScope.user.id}">
                            <p class="text-muted small mb-3">Nhập số tiền bạn muốn nạp thêm vào ví điện tử Cine Stars để tiếp tục đặt vé.</p>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Số tiền nạp (đ):</label>
                                <div class="input-group input-group-lg">
                                    <span class="input-group-text bg-light fw-bold text-success">VND</span>
                                    <input type="number" class="form-control text-success fw-bold" name="amount" min="10000" step="10000" value="200000" required>
                                </div>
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

        <h3 class="text-center fw-bold text-warning mb-2">MÀN HÌNH CHỌN GHẾ</h3>
        <p class="text-center text-muted small mb-4">${movie.title} | Ngày: ${showDate}</p>

        <div class="screen"></div>
        <div class="screen-text">MÀN HÌNH CHÍNH</div>

        <form action="save-booking" method="post" id="bookingForm">
            <input type="hidden" name="userId" value="${sessionScope.user.id}">

            <input type="hidden" name="movieId" value="${not empty movie.id ? movie.id : movieId}">

            <input type="hidden" name="showDate" value="${showDate}">
            <input type="hidden" name="showtimeId" value="${showtimeId}">
            <input type="hidden" name="movieTitle" value="${not empty movie.title ? movie.title : movieTitle}">

            <div class="seating-grid mx-auto" style="max-width: 500px;">

                <c:forEach items="${seatList}" var="seat">

                    <label class="seat-option">

                        <c:set var="isBooked" value="false"/>

                        <c:forEach items="${bookedSeats}" var="booked">
                            <c:if test="${booked == seat.seatCode}">
                                <c:set var="isBooked" value="true"/>
                            </c:if>
                        </c:forEach>

                        <input type="checkbox"
                               name="selectedSeats"
                               value="${seat.seatCode}"
                               ${isBooked ? 'disabled' : ''}>

                        <span class="seat ${isBooked ? 'occupied' : ''}">
                            ${seat.seatCode}
                        </span>

                    </label>


                </c:forEach>

            </div>

            <div class="d-flex justify-content-center gap-4 my-5 border-top border-bottom border-secondary py-3">
                <div class="legend-item"><div class="legend-box" style="background: #444;"></div> Còn trống</div>
                <div class="legend-item"><div class="legend-box" style="background: #28a745;"></div> Đang chọn</div>
                <div class="legend-item"><div class="legend-box" style="background: #dc3545;"></div> Đã bán</div>
            </div>

            <div class="row align-items-center">
                <div class="col-sm-6 text-center text-sm-start mb-3 mb-sm-0">
                    <div class="text-secondary">Ghế đã chọn: <span id="displaySeats" class="text-warning fw-bold">Chưa chọn</span></div>
                    <div class="fs-4 fw-bold">Tổng tiền: <span id="displayPrice" class="text-success">0</span> đ</div>
                </div>
                <div class="row align-items-center">

                    <div class="col-sm-4 text-center text-sm-start mb-3 mb-sm-0">
                        <a href="${pageContext.request.contextPath}/movies"
                           class="btn btn-outline-warning">
                            <i class="bi bi-house-door-fill"></i>
                            Trang chủ
                        </a>
                    </div>

                    <div class="col-sm-4 text-center mb-3 mb-sm-0">
                        <div class="text-secondary">
                            Ghế đã chọn:
                            <span id="displaySeats" class="text-warning fw-bold">
                                Chưa chọn
                            </span>
                        </div>

                        <div class="fs-4 fw-bold">
                            Tổng tiền:
                            <span id="displayPrice" class="text-success">0</span> đ
                        </div>
                    </div>

                    <div class="col-sm-4 text-center text-sm-end">
                        <button type="submit"
                                class="btn btn-warning btn-lg px-5 fw-bold text-dark rounded-3"
                                id="btnSubmit"
                                disabled>
                            XÁC NHẬN ĐẶT VÉ
                            <i class="bi bi-check-circle-fill ms-1"></i>
                        </button>
                    </div>

                </div>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const pricePerSeat = 95000;
    const checkboxes = document.querySelectorAll('.seat-option input[type="checkbox"]');
    const displaySeats = document.getElementById('displaySeats');
    const displayPrice = document.getElementById('displayPrice');
    const btnSubmit = document.getElementById('btnSubmit');

    checkboxes.forEach(cb => {
        cb.addEventListener('change', () => {
            const selected = Array.from(checkboxes)
                .filter(c => c.checked)
                .map(c => c.value);

            if(selected.length > 0) {
                displaySeats.innerText = selected.join(', ');
                displayPrice.innerText = (selected.length * pricePerSeat).toLocaleString('vi-VN');
                btnSubmit.removeAttribute('disabled');
            } else {
                displaySeats.innerText = "Chưa chọn";
                displayPrice.innerText = "0";
                btnSubmit.setAttribute('disabled', 'true');
            }
        });
    });

    document.addEventListener("DOMContentLoaded", function () {
        // Kiểm tra xem thẻ Alert báo lỗi tài khoản có đang tồn tại trên giao diện không
        const hasWalletError = ${not empty walletError ? 'true' : 'false'};

        if (hasWalletError) {
            // Khởi tạo và kích hoạt modal nạp tiền của Bootstrap 5 ngay khi vừa load lại trang
            const depositModalEl = document.getElementById('depositModal');
            if (depositModalEl) {
                const depositModal = new bootstrap.Modal(depositModalEl);
                depositModal.show();
            }
        }
    });
</script>
</body>
</html>