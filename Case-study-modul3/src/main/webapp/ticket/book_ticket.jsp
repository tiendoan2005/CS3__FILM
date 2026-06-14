<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt vé - ${movie.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; padding-top: 20px; }
        .booking-card { border: none; border-radius: 16px; box-shadow: 0 8px 30px rgba(0,0,0,0.08); }
        .movie-thumb { width: 100%; max-height: 280px; object-fit: cover; border-radius: 12px; }

        /* Ẩn nút tròn radio gốc của HTML */
        .date-selector input[type="radio"], .time-selector input[type="radio"] {
            display: none;
        }
        /* Style biến nhãn Label thành nút bấm vuông hiện đại */
        .date-btn {
            display: block; padding: 12px 20px; border: 1px solid #dee2e6;
            border-radius: 10px; background-color: #fff; text-align: center;
            cursor: pointer; transition: all 0.2s ease; font-weight: 500;
        }
        .date-selector input[type="radio"]:checked + .date-btn {
            background-color: #0d6efd; color: #fff; border-color: #0d6efd;
            box-shadow: 0 4px 12px rgba(13, 110, 253, 0.25);
        }
        /* Style nút chọn giờ */
        .time-btn {
            padding: 10px 20px; border: 1px solid #0d6efd; color: #0d6efd;
            border-radius: 8px; background-color: #fff; cursor: pointer;
            transition: all 0.2s ease; font-weight: 600;
        }
        .time-selector input[type="radio"]:checked + .time-btn {
            background-color: #28a745; color: #fff; border-color: #28a745;
            box-shadow: 0 4px 12px rgba(40, 167, 69, 0.25);
        }
    </style>
</head>
<body>

<div class="container py-4">
    <div class="card booking-card">
        <div class="card-body p-4 p-md-5">
            <h2 class="text-center fw-bold mb-4 text-dark"><i class="bi bi-ticket-perforated text-danger me-2"></i>MUA VÉ XEM PHIM</h2>

            <div class="row bg-light p-3 rounded-3 mb-4 align-items-center">
                <div class="col-md-3 col-lg-2 mb-3 mb-md-0">
                    <img src="${not empty movie.posterUrl ? movie.posterUrl : 'https://images.unsplash.com/photo-1485846234645-a62644f84728?q=80&w=500'}"
                         class="movie-thumb shadow-sm" alt="${movie.title}">
                </div>
                <div class="col-md-9 col-lg-10">
                    <h3 class="fw-bold text-primary mb-2">${movie.title}</h3>
                    <div class="mb-1 text-secondary small"><i class="bi bi-tags-fill me-1"></i><strong>Thể loại:</strong> ${movie.genre}</div>
                    <div class="text-secondary small"><i class="bi bi-clock-fill me-1"></i><strong>Thời lượng:</strong> ${movie.duration} phút</div>
                </div>
            </div>

            <form action="confirm-booking" method="post">
                <input type="hidden" name="userId" value="${sessionScope.user.id}" />
                <input type="hidden" name="movieId" value="${movie.id}" />

                <div class="mb-4">
                    <h5 class="fw-bold text-dark mb-3"><i class="bi bi-calendar3 me-2 text-primary"></i>1. Chọn ngày xem:</h5>
                    <div class="row row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-6 g-2">
                        <c:forEach var="date" items="${availableDates}" varStatus="status">
                            <div class="col">
                                <label class="date-selector d-block">
                                    <input type="radio" name="showDate" value="${date}" ${status.first ? 'checked' : ''} required>
                                    <span class="date-btn">${date}</span>
                                </label>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <div class="mb-5 border-top pt-4">
                    <h5 class="fw-bold text-dark mb-2"><i class="bi bi-clock me-2 text-success"></i>2. Chọn lịch chiếu & Phòng chiếu:</h5>
                    <p class="text-muted small mb-3">Vui lòng chọn khung giờ thích hợp tại rạp Cine Stars</p>

                    <div class="mb-3">
                        <div class="fw-semibold text-secondary mb-2 small"><i class="bi bi-display me-1"></i>DANH SÁCH SUẤT CHIẾU HIỆN CÓ</div>

                        <div class="d-flex flex-wrap gap-2 time-selector-container">
                            </div>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center border-top pt-4">
                    <a href="movies" class="btn btn-outline-secondary px-4 py-2 rounded-3"><i class="bi bi-arrow-left me-2"></i>Quay lại trang chủ</a>
                    <button type="submit" class="btn btn-success btn-lg px-5 fw-bold rounded-3">TIẾP TỤC CHỌN GHẾ <i class="bi bi-arrow-right ms-2"></i></button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 🔥 1. ĐỌC TẬP DỮ LIỆU SUẤT CHIẾU TỪ TRÊN SERVER XUỐNG JAVASCRIPT MẢNG
    const allShowtimes = [
        <c:forEach var="st" items="${showtimeList}" varStatus="status">
        {
            id: "${st.id}",
            showDate: "${st.showDate}",
            showTime: "${st.showTime}",
            roomName: "${st.roomName}"
        }${!status.last ? ',' : ''}
        </c:forEach>
    ];

    // 🔥 2. HÀM LỌC VÀ HIỂN THỊ GIỜ CHIẾU THEO NGÀY ĐƯỢC CHỌN
    function filterShowtimesByDate() {
            const checkedDateRadio = document.querySelector('input[name="showDate"]:checked');
            const container = document.querySelector('.time-selector-container');

            if (!checkedDateRadio || !container) return;

            const selectedDate = checkedDateRadio.value;

            // Tiến hành lọc danh sách theo ngày
            const filtered = allShowtimes.filter(st => st.showDate === selectedDate);

            if (filtered.length === 0) {
                container.innerHTML = `<p class="text-danger small fw-bold mt-2"><i class="bi bi-exclamation-triangle-fill me-1"></i> Hiện tại ngày này phim chưa có suất chiếu nào. Vui lòng chọn ngày khác!</p>`;
                return;
            }

            // 🔥 ĐÃ SỬA: Thay đổi cách nối chuỗi an toàn, không dùng dấu gạch chéo ngược (\$) tránh lỗi biên dịch JSP
            let htmlContent = "";
            filtered.forEach(st => {
                const formattedTime = st.showTime.length > 5 ? st.showTime.substring(0, 5) : st.showTime;
                htmlContent += `
                    <label class="time-selector">
                        <input type="radio" name="showtimeId" value="` + st.id + `" required>
                        <span class="time-btn">` + formattedTime + ` <small class="fw-normal text-muted">(` + st.roomName + `)</small></span>
                    </label>
                `;
            });

            container.innerHTML = htmlContent;
        }

    // 🔥 3. ĐĂNG KÝ SỰ KIỆN LẮNG NGHE KHI USER THAY ĐỔI Ô CHỌN NGÀY
    document.querySelectorAll('input[name="showDate"]').forEach(radio => {
        radio.addEventListener('change', filterShowtimesByDate);
    });

    // Kích hoạt chạy lần đầu tiên ngay khi load trang để hiển thị suất chiếu của ngày đầu tiên luôn
    document.addEventListener("DOMContentLoaded", filterShowtimesByDate);

    // 4. KIỂM TRA ĐIỀU KIỆN KHI SUBMIT FORM
    document.querySelector('form').addEventListener('submit', function (e) {
        const selectedDate = document.querySelector('input[name="showDate"]:checked');
        const selectedTime = document.querySelector('input[name="showtimeId"]:checked');

        if (!selectedDate && !selectedTime) {
            e.preventDefault();
            alert("⚠️ Vui lòng chọn cả Ngày xem và Suất chiếu trước khi tiếp tục!");
        } else if (!selectedDate) {
            e.preventDefault();
            alert("📅 Bạn chưa chọn Ngày xem phim!");
        } else if (!selectedTime) {
            e.preventDefault();
            alert("⏰ Bạn chưa chọn Khung giờ suất chiếu!");
        }
    });
</script>
</body>
</html>