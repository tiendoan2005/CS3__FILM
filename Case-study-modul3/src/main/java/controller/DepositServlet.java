package controller;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "DepositServlet", urlPatterns = "/deposit")
public class DepositServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        try {
            // 1. Lấy dữ liệu từ form gửi lên
            int userId = Integer.parseInt(request.getParameter("userId"));
            double amount = Double.parseDouble(request.getParameter("amount"));

            // Kiểm tra số tiền tối thiểu
            if (amount < 10000) {
                session.setAttribute("message", "⚠️ Số tiền nạp tối thiểu là 10.000đ!");
                response.sendRedirect(request.getContextPath() + "/movies");
                return;
            }

            // 2. Gọi DAO thực thi lệnh cộng tiền trong Database
            boolean isSuccess = userDAO.addBalance(userId, amount);

            if (isSuccess) {
                // 1. Lấy lại đối tượng User với đầy đủ thông tin và số dư mới nhất từ Database
                User updatedUser = userDAO.getUserById(userId);

                if (updatedUser != null) {
                    // 2. Ghi đè đối tượng User mới này vào Session
                    // Việc này giúp tất cả các trang JSTL dùng ${sessionScope.user.balance} lập tức nhận số tiền mới
                    session.setAttribute("user", updatedUser);
                }

                // Đẩy thông báo thành công vào SESSION
                session.setAttribute("message", "🎉 Nạp tiền thành công! Đã cộng " +
                        String.format("%,.0f", amount) + "đ vào ví điện tử của bạn.");
            } else {
                session.setAttribute("message", "❌ Giao dịch thất bại! Đã có lỗi hệ thống xảy ra.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "❌ Đã xảy ra lỗi trong quá trình xử lý nạp tiền.");
        }

        // 4. CHUYỂN HƯỚNG BẰNG REDIRECT (Sửa lỗi trang trắng tinh và tránh lặp từ khóa F5)
        response.sendRedirect(request.getContextPath() + "/movies");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/movies");
    }
}