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

@WebServlet(name = "ChangePasswordServlet", urlPatterns = "/change-password")
public class ChangePasswordServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra đăng nhập bảo mật
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Mở giao diện đổi mật khẩu (Sửa đường dẫn phù hợp với cấu trúc file jsp của bạn)
        request.getRequestDispatcher("WEB-INF/change-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User userInSession = (User) session.getAttribute("user");

        if (userInSession == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Lấy dữ liệu từ form đổi mật khẩu
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Logic 1: Kiểm tra mật khẩu cũ nhập vào có khớp với mật khẩu đang dùng không
        if (!userInSession.getPassword().equals(currentPassword)) {
            request.setAttribute("error", "Mật khẩu hiện tại không chính xác!");
            request.getRequestDispatcher("WEB-INF/change-password.jsp").forward(request, response);
            return;
        }

        // Logic 2: Kiểm tra mật khẩu mới và mật khẩu xác nhận có trùng nhau không
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu mới và xác nhận mật khẩu không trùng khớp!");
            request.getRequestDispatcher("WEB-INF/change-password.jsp").forward(request, response);
            return;
        }

        // Logic 3: Mật khẩu mới không được trùng mật khẩu cũ
        if (currentPassword.equals(newPassword)) {
            request.setAttribute("error", "Mật khẩu mới không được trùng với mật khẩu cũ!");
            request.getRequestDispatcher("WEB-INF/change-password.jsp").forward(request, response);
            return;
        }

        // Thực hiện cập nhật vào DB
        boolean isUpdated = userDAO.changePassword(userInSession.getId(), newPassword);

        if (isUpdated) {
            // Cập nhật lại mật khẩu mới cho đối tượng User trong Session hiện tại
            userInSession.setPassword(newPassword);
            session.setAttribute("user", userInSession);

            // Tạo thông báo thành công hiển thị ở trang chủ
            session.setAttribute("message", "🎉 Đổi mật khẩu thành công!");
            response.sendRedirect(request.getContextPath() + "/movies");
        } else {
            request.setAttribute("error", "Có lỗi hệ thống xảy ra. Vui lòng thử lại sau!");
            request.getRequestDispatcher("WEB-INF/change-password.jsp").forward(request, response);
        }
    }
}