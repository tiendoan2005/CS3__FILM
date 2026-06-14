<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm suất chiếu mới</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .form-container { max-width: 600px; margin: 50px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
    </style>
</head>
<body>

<div class="container">
    <div class="form-container">
        <h2 class="text-center fw-bold mb-4">🎬 Lên Lịch Suất Chiếu Mới</h2>

        <form action="${pageContext.request.contextPath}/admin-showtimes?action=create" method="post">

            <div class="mb-3">
                <label for="movieId" class="form-label fw-bold">Chọn bộ phim</label>
                <select class="form-select" id="movieId" name="movieId" required>
                    <option value="" selected disabled>-- Chọn phim đang có ở rạp --</option>
                    <c:forEach var="movie" items="${movieList}">
                        <option value="${movie.id}">${movie.title} (${movie.duration} phút)</option>
                    </c:forEach>
                </select>
            </div>

            <div class="mb-3">
                <label for="roomName" class="form-label fw-bold">Phòng chiếu</label>
                <select class="form-select" id="roomName" name="roomName" required>
                    <option value="Phòng Chiếu 01">Phòng Chiếu 01 (2D Standard)</option>
                    <option value="Phòng Chiếu 02">Phòng Chiếu 02 (2D Standard)</option>
                    <option value="Phòng Chiếu 03 VIP">Phòng Chiếu 03 (3D VIP)</option>
                    <option value="Phòng Chiếu IMAX">Phòng Chiếu IMAX Premium</option>
                </select>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label for="showDate" class="form-label fw-bold">Ngày chiếu</label>
                    <input type="date" class="form-control" id="showDate" name="showDate" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label for="showTime" class="form-label fw-bold">Giờ chiếu</label>
                    <input type="time" class="form-control" id="showTime" name="showTime" required>
                </div>
            </div>

            <div class="mb-3">
                <label for="ticketPrice" class="form-label fw-bold">Giá vé gốc (VNĐ)</label>
                <input type="number" class="form-control" id="ticketPrice" name="ticketPrice" placeholder="Ví dụ: 80000" min="0" required>
            </div>

            <div class="d-grid mt-4">
                <button type="submit" class="btn btn-danger fw-bold py-2">➕ Xác Nhận Thêm Suất Chiếu</button>
            </div>
        </form>

        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/admin-showtimes" class="btn btn-secondary">⬅️ Quay lại danh sách</a>
        </div>
    </div>
</div>

</body>
</html>