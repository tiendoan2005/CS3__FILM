package controller;

import model.Movie;
import dao.MovieDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;

@WebServlet(name = "AdminMovieServlet", urlPatterns = "/admin-movies")
// 🔥 BẮT BUỘC: Thêm cấu hình xử lý File Multipart (Giới hạn dung lượng khoảng 5MB)
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
        maxFileSize = 1024 * 1024 * 5,       // 5 MB
        maxRequestSize = 1024 * 1024 * 10    // 10 MB
)
public class AdminMovieServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    // 🔥 BỔ SUNG HÀM DOGET VÀO TRONG CLASS ADMINMOVIESERVLET.JAVA
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Đặt mã hóa tiếng Việt cho dữ liệu
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // 🔥 ĐÃ SỬA: Khi không có action hoặc action=list, đều dẫn về trang giao diện này
        if (action == null || "list".equals(action)) {
            try {
                // 1. Lấy danh sách phim từ Database đổ vào danh sách truyền sang JSP
                java.util.List<model.Movie> movieList = movieDAO.getAllMovies();
                request.setAttribute("movieList", movieList);

                // 2. Chuyển tiếp (Forward) sang đúng file giao diện đẹp bạn vừa gửi
                request.getRequestDispatcher("/WEB-INF/admin-dashboard.jsp").forward(request, response);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
        }
        // Nhánh xử lý khi Admin bấm nút Sửa phim
        else if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                model.Movie movie = movieDAO.findById(id);
                request.setAttribute("movie", movie);

                // Chuyển tới trang sửa nằm trong thư mục jsp_movie
                request.getRequestDispatcher("jsp_movie/edit.jsp").forward(request, response);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin-movies");
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String title = request.getParameter("title");
                String genre = request.getParameter("genre");
                int duration = Integer.parseInt(request.getParameter("duration"));

                String startDateStr = request.getParameter("startDate");
                String endDateStr = request.getParameter("endDate");

                String oldPosterUrl = request.getParameter("oldPosterUrl");
                String description = request.getParameter("description");

                String posterUrl = oldPosterUrl;

                // 🔥 CHUẨN 1: Đổi thành "posterFile" để trùng khớp 100% với thuộc tính name trong file edit.jsp của bạn
                Part filePart = request.getPart("posterFile");

                if (filePart != null && filePart.getSize() > 0) {
                    String appPath = request.getServletContext().getRealPath("");
                    String savePath = appPath + File.separator + "images";

                    File fileSaveDir = new File(savePath);
                    if (!fileSaveDir.exists()) {
                        fileSaveDir.mkdir();
                    }

                    String originalName = getFileName(filePart);
                    String extension = originalName.substring(originalName.lastIndexOf("."));

                    String fileName = id + extension;
                    String filePath = savePath + File.separator + fileName;

                    filePart.write(filePath);
                    posterUrl = "images/" + fileName;
                }

                java.time.LocalDate startDate = java.time.LocalDate.parse(startDateStr);
                java.time.LocalDate endDate = java.time.LocalDate.parse(endDateStr);

                Movie movie = new Movie(id, title, genre, duration, description, startDate, endDate, posterUrl);
                System.out.println("====== KIỂM TRA ĐƯỜNG DẪN TRƯỚC KHI LƯU ======");
                System.out.println("-> Giá trị posterUrl sẽ lưu xuống DB: " + posterUrl);
                System.out.println("===============================================");
                movieDAO.update(movie);

                response.sendRedirect(request.getContextPath() + "/admin-movies");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/admin-movies?error=true");
            }
        }
    }

    // Hàm phụ trợ trích xuất chính xác tên file từ Header của Part gửi lên
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "default.png";
    }
}