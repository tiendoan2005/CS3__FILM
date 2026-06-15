package controller;

import dao.BookingDAO;
import dao.MovieDAO;
import dao.SeatDAO;
import model.Movie;
import model.Seat;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ConfirmBookingServlet", urlPatterns = "/confirm-booking")
public class ConfirmBookingServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Đảm bảo đồng bộ hóa font tiếng Việt khi chuyển tiếp dữ liệu
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // 1. Đọc dữ liệu từ form chọn suất chiếu gửi lên
            String userIdStr = request.getParameter("userId");
            String movieIdStr = request.getParameter("movieId");
            String showDate = request.getParameter("showDate");
            String showtimeId = request.getParameter("showtimeId");

            System.out.println("movieId = " + movieIdStr);
            System.out.println("showDate = " + showDate);
            System.out.println("showtimeId = " + showtimeId);

            // Kiểm tra bẫy dữ liệu trống ngay từ vòng ngoài
            if (movieIdStr == null || movieIdStr.trim().isEmpty() ||
                    showtimeId == null || showtimeId.trim().isEmpty()) {
                System.out.println("⚠️ [ConfirmBookingServlet] Phát hiện dữ liệu từ trang chọn ngày giờ truyền sang bị thiếu!");
                response.sendRedirect("movies");
                return;
            }

            int movieId = Integer.parseInt(movieIdStr.trim());

            // 2. Lấy thông tin chi tiết của bộ phim từ DB
            Movie movie = movieDAO.findById(movieId);
            if (movie == null) {
                throw new Exception("Không tìm thấy bộ phim có mã ID: " + movieId);
            }

            // 3. Đóng gói dữ liệu chuyển tiếp sang trang sơ đồ ghế ngồi
            request.setAttribute("movie", movie);
            request.setAttribute("movieId", movieId);
            request.setAttribute("showDate", showDate);
            request.setAttribute("showtimeId", showtimeId);

            SeatDAO seatDAO = new SeatDAO();

            List<Seat> seatList =
                    seatDAO.getSeatsByRoom("Phòng Chiếu 01");

            request.setAttribute("seatList", seatList);

            BookingDAO bookingDAO = new BookingDAO();

            List<String> bookedSeats =
                    bookingDAO.getBookedSeats(
                            Integer.parseInt(showtimeId)
                    );

            request.setAttribute("bookedSeats", bookedSeats);
            request.getRequestDispatcher("ticket/select_seat.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            System.out.println("❌ Lỗi phát sinh tại ConfirmBookingServlet:");
            e.printStackTrace();
            response.sendRedirect("movies");
        }
    }
}