package controller;

import dao.TicketDAO;
import dao.UserDAO;
import model.Ticket;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SaveBookingServlet", urlPatterns = "/save-booking")
public class SaveBookingServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final TicketDAO ticketDAO = new TicketDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Đặt mã hóa UTF-8 để nhận thông báo tiếng Việt không lỗi font
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Lấy chuỗi thô từ request trước để kiểm tra rỗng
        String userIdStr = request.getParameter("userId");
        String movieIdStr = request.getParameter("movieId");
        String showtimeIdStr = request.getParameter("showtimeId");
        String showDateStr = request.getParameter("showDate");
        String movieTitle = request.getParameter("movieTitle");
        String[] selectedSeats = request.getParameterValues("selectedSeats");

        try {
            // 🔥 1. ĐOẠN KIỂM TRA AN TOÀN: Chống dứt điểm lỗi NumberFormatException ""
            if (userIdStr == null || userIdStr.trim().isEmpty() ||
                    movieIdStr == null || movieIdStr.trim().isEmpty() ||
                    showtimeIdStr == null || showtimeIdStr.trim().isEmpty()) {

                System.out.println("❌ [SaveBookingServlet Error] Dữ liệu Form truyền sang bị rỗng!");
                System.out.println("userId: [" + userIdStr + "] | movieId: [" + movieIdStr + "] | showtimeId: [" + showtimeIdStr + "]");

                // Giữ người dùng ở lại trang chọn ghế và hiện thông báo lỗi hệ thống
                request.setAttribute("walletError", "Hệ thống không nhận diện được Mã Phim hoặc Suất Chiếu. Vui lòng quay lại Trang Chủ và thử đặt vé lại!");
                request.setAttribute("showDate", showDateStr);
                request.setAttribute("showtimeId", showtimeIdStr);
                request.getRequestDispatcher("ticket/select_seat.jsp").forward(request, response);
                return;
            }

            // Đã an toàn -> Tiến hành ép kiểu dữ liệu số
            int userId = Integer.parseInt(userIdStr.trim());
            int movieId = Integer.parseInt(movieIdStr.trim());
            int showtimeId = Integer.parseInt(showtimeIdStr.trim());

            // 2. Kiểm tra danh sách ghế chọn
            int totalSeats = (selectedSeats != null) ? selectedSeats.length : 0;
            if (totalSeats == 0) {
                request.setAttribute("walletError", "Vui lòng chọn ít nhất một vị trí ghế ngồi trước khi thanh toán!");
                request.getRequestDispatcher("ticket/select_seat.jsp").forward(request, response);
                return;
            }

            double pricePerSeat = 95000.0;
            double totalAmount = totalSeats * pricePerSeat;

            // 3. Kiểm tra số dư tài khoản của khách hàng
            double currentBalance = userDAO.getBalance(userId);
            if (currentBalance < totalAmount) {
                request.setAttribute("walletError", "Tài khoản không đủ tiền! Số dư của bạn là: " +
                        String.format("%,.0f", currentBalance) + "đ. Bạn cần thêm tiền để thực hiện giao dịch.");

                // Đẩy ngược lại các dữ liệu cần thiết để giữ trạng thái trang chọn ghế
                request.setAttribute("showDate", showDateStr);
                request.setAttribute("showtimeId", showtimeIdStr);
                request.setAttribute("movieTitle", movieTitle);

                request.getRequestDispatcher("ticket/select_seat.jsp").forward(request, response);
                return;
            }

            // 4. Đủ tiền -> Tiến hành trừ tiền trong Database
            boolean paymentSuccess = userDAO.deductBalance(userId, totalAmount);

            if (paymentSuccess) {
                // Đồng bộ số dư mới vào Session để Header cập nhật hiển thị ngay lập tức
                HttpSession session = request.getSession();
                User userInSession = (User) session.getAttribute("user");
                if (userInSession != null) {
                    userInSession.setBalance(currentBalance - totalAmount);
                }

                // 5. Lưu từng ghế thành từng vé tương ứng vào bảng 'bookings'
                if (selectedSeats != null) {
                    for (String seat : selectedSeats) {
                        Ticket ticket = new Ticket();
                        ticket.setUserId(userId);
                        ticket.setMovieId(movieId);
                        ticket.setShowtimeId(showtimeId);
                        ticket.setSeatNumber(seat);
                        ticket.setTotalPrice(pricePerSeat);

                        ticketDAO.save(ticket); // Hãy đảm bảo TicketDAO.save ghi vào bảng 'bookings'
                    }
                }

                request.setAttribute("message", "Đặt vé thành công! Tài khoản đã trừ " + String.format("%,.0f", totalAmount) + "đ.");
                request.getRequestDispatcher("ticket/booking_success.jsp").forward(request, response);
            } else {
                throw new Exception("Lỗi hệ thống trong quá trình trừ tiền tài khoản.");
            }

        } catch (Exception e) {
            System.out.println("❌ Lỗi nghiêm trọng phát sinh tại SaveBookingServlet:");
            e.printStackTrace();
            response.sendRedirect("movies");
        }
    }
}