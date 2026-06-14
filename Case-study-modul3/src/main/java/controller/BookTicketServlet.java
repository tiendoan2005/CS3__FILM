package controller;

import dao.MovieDAO;
import model.Movie;
import model.Showtime;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "BookTicketServlet", urlPatterns = "/book-ticket")
public class BookTicketServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. KIỂM TRA BẢO MẬT: Người dùng đã đăng nhập chưa?
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            // Lưu lại link kèm ID phim họ đang định đặt để đăng nhập xong quay lại trang này ngay
            String movieId = request.getParameter("movieId");
            String originalURL = request.getContextPath() + "/book-ticket?movieId=" + movieId;
            session.setAttribute("redirectAfterLogin", originalURL);

            // Gửi thông báo nhắc nhở ra giao diện đăng nhập
            request.setAttribute("message", "Vui lòng đăng nhập tài khoản Cine Stars để thực hiện đặt vé!");

            // Đẩy người dùng về trang login (đúng cấu trúc thư mục của bạn)
            request.getRequestDispatcher("Jsp_login_register/login.jsp").forward(request, response);
            return; // Ngắt luồng, không cho thực hiện các lệnh lấy thông tin phim ở dưới
        }

        // 2. NẾU ĐÃ ĐĂNG NHẬP: Tiếp tục xử lý luồng hiển thị ngày chiếu phim
        String movieId = request.getParameter("movieId");
        if (movieId == null || movieId.isEmpty()) {
            response.sendRedirect("movies");
            return;
        }

        int idMovie = Integer.parseInt(movieId);
        MovieDAO movieDAO = new MovieDAO();
        Movie movie = movieDAO.findById(idMovie);
        request.setAttribute("movie", movie);

        // ==================== 🔥 ĐOẠN SỬA ĐỔI BỔ SUNG LỖI THIẾU DỮ LIỆU ====================
        // Khởi tạo ShowtimeDAO và lấy danh sách suất chiếu thực tế mà Admin đã tạo cho phim này
        dao.ShowtimeDAO showtimeDAO = new dao.ShowtimeDAO();
        List<Showtime> showtimeList = showtimeDAO.getShowtimesByMovieId(idMovie);

        // Đẩy danh sách suất chiếu này sang file JSP (Giúp khắc phục lỗi biến trống trơn)
        request.setAttribute("showtimeList", showtimeList);
        // =================================================================================

        // 3. Lấy ra danh sách các ngày KHÁC NHAU từ các suất chiếu thực tế thay vì chạy vòng lặp ảo
        // Việc này giúp giao diện User chỉ hiển thị những ngày nào thực sự có lịch chiếu từ Admin
        List<String> availableDates = new ArrayList<>();
        for (Showtime st : showtimeList) {
            String dateStr = st.getShowDate().toString();
            if (!availableDates.contains(dateStr)) {
                availableDates.add(dateStr);
            }
        }

        // Nếu phim này chưa có suất chiếu nào ở DB, dùng tạm khoảng ngày của phim để không bị lỗi giao diện trống ngày
        if (availableDates.isEmpty()) {
            LocalDate startLocal = movie.getStartDate();
            LocalDate endLocal = movie.getEndDate();
            if (startLocal != null && endLocal != null) {
                for (LocalDate date = startLocal; !date.isAfter(endLocal); date = date.plusDays(1)) {
                    availableDates.add(date.toString());
                }
            }
        }
        request.setAttribute("availableDates", availableDates);

        request.getRequestDispatcher("ticket/book_ticket.jsp").forward(request, response);
    }
}