package controller;

import dao.TicketDAO;
import model.Ticket;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "BookingHistoryServlet", urlPatterns = "/booking-history")
public class BookingHistoryServlet extends HttpServlet {

    private final TicketDAO ticketDAO = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Kiểm tra bảo mật xem họ đăng nhập chưa
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login");
            return;
        }

        // 2. Lấy danh sách vé đã đặt từ DB lên bằng ID người dùng
        List<Ticket> historyList = ticketDAO.getTicketsByUserId(currentUser.getId());

        // 3. Đẩy dữ liệu ra trang hiển thị lịch sử
        request.setAttribute("historyList", historyList);
        request.getRequestDispatcher("ticket/booking_history.jsp").forward(request, response);
    }
}