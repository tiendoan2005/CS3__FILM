<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Sửa phim - CINE STARS</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background-color: #f4f6f9; }
    .main-card { border: none; border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); background: #fff; }
    .poster-preview { width: 100%; max-height: 400px; object-fit: cover; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.15); }
    .preview-container { position: sticky; top: 30px; background: #f8f9fa; border-radius: 12px; padding: 20px; text-align: center; border: 1px dashed #dee2e6; }
  </style>
</head>
<body>

<div class="container mt-5 mb-5">
  <div class="card main-card p-4 p-md-5">
    <h2 class="mb-4 text-center fw-bold text-dark"><i class="bi bi-pencil-square text-primary me-2"></i>✏️ Sửa thông tin phim</h2>

    <form action="${pageContext.request.contextPath}/admin-movies?action=edit" method="post" enctype="multipart/form-data" class="row g-4">
      <input type="hidden" name="id" value="${movie.id}">

      <input type="hidden" name="oldPosterUrl" value="${movie.posterUrl}">

      <div class="col-lg-8">
        <div class="mb-3">
          <label for="title" class="form-label fw-bold">Tiêu đề</label>
          <input type="text" class="form-control" id="title" name="title" value="${movie.title}" required>
        </div>

        <div class="mb-3">
          <label for="genre" class="form-label fw-bold">Thể loại</label>
          <input type="text" class="form-control" id="genre" name="genre" value="${movie.genre}" required>
        </div>

        <div class="mb-3">
          <label for="duration" class="form-label fw-bold">Thời lượng (phút)</label>
          <input type="number" class="form-control" id="duration" name="duration" value="${movie.duration}" required>
        </div>

        <div class="mb-3">
          <label for="posterFile" class="form-label fw-bold text-primary"><i class="bi bi-image me-1"></i>Chọn ảnh Poster từ máy tính</label>
          <input type="file" class="form-control" id="posterFile" name="posterFile" accept="image/*">
          <div class="form-text">Hỗ trợ các định dạng ảnh: .jpg, .jpeg, .png, .webp. Nếu không chọn file mới, hệ thống sẽ giữ lại ảnh cũ.</div>
        </div>

        <div class="row">
          <div class="col-md-6 mb-3">
            <label for="startDate" class="form-label fw-bold">Ngày bắt đầu đặt vé</label>
            <input type="date" class="form-control" id="startDate" name="startDate" value="${movie.startDate}" required>
          </div>
          <div class="col-md-6 mb-3">
            <label for="endDate" class="form-label fw-bold">Ngày kết thúc đặt vé</label>
            <input type="date" class="form-control" id="endDate" name="endDate" value="${movie.endDate}" required>
          </div>
        </div>

        <div class="mb-3">
          <label for="description" class="form-label fw-bold">Mô tả cốt truyện</label>
          <textarea class="form-control" id="description" name="description" rows="4" required>${movie.description}</textarea>
        </div>

        <div class="d-flex justify-content-between border-top pt-3">
        <a href="${pageContext.request.contextPath}/admin-movies" class="btn btn-secondary">⬅️ Quay lại</a>
          <button type="submit" class="btn btn-primary fw-bold px-4">💾 Cập nhật thay đổi</button>
        </div>
      </div>

      <div class="col-lg-4">
        <div class="preview-container">
          <div class="fw-bold text-secondary small mb-3"><i class="bi bi-eye me-1"></i>POSTER HIỆN TẠI / XEM TRƯỚC</div>

          <img id="imgPreview"
               src="${not empty movie.posterUrl ? (movie.posterUrl.startsWith('http') ? movie.posterUrl : pageContext.request.contextPath.concat('/images/').concat(movie.posterUrl)) : 'https://images.unsplash.com/photo-1485846234645-a62644f84728?q=80&w=500'}"
               class="poster-preview"
               alt="Poster">

          <div class="mt-2 text-muted small fw-bold" id="previewTitle">${movie.title}</div>
        </div>
      </div>
    </form>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // 🔥 JAVASCRIPT: TỰ ĐỘNG HIỂN THỊ ẢNH NGAY KHI BẠN CHỌN FILE TỪ FOLDER
  const fileInput = document.getElementById('posterFile');
  const imgPreview = document.getElementById('imgPreview');
  const titleInput = document.getElementById('title');
  const previewTitle = document.getElementById('previewTitle');

  fileInput.addEventListener('change', function() {
    const file = this.files[0];
    if (file) {
      const reader = new FileReader();
      reader.onload = function(e) {
        imgPreview.src = e.target.result; // Gán dữ liệu ảnh tạm thời vào thẻ img
      }
      reader.readAsDataURL(file);
    }
  });

  titleInput.addEventListener('input', function() {
    previewTitle.innerText = this.value.trim() !== "" ? this.value : "Tên phim";
  });
</script>
</body>
</html>