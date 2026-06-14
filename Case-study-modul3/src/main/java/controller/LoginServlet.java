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

@WebServlet(name = "LoginServlet", urlPatterns = "/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            User user = userDAO.login(username, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                // --- ĐOẠN CODE NÂNG CẤP ĐIỀU HƯỚNG THÔNG MINH ---
                // Kiểm tra xem trước đó BookTicketServlet có lưu lại URL đặt vé dở dang không
                String redirectURL = (String) session.getAttribute("redirectAfterLogin");

                if (redirectURL != null) {
                    session.removeAttribute("redirectAfterLogin"); // Xóa bỏ URL tạm sau khi dùng xong
                    response.sendRedirect(redirectURL);            // Đẩy thẳng về trang đặt vé của phim đó
                } else {
                    response.sendRedirect("movies");               // Nếu đăng nhập bình thường thì về trang chủ
                }
                // -----------------------------------------------

            } else {
                request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu sai");
                request.getRequestDispatcher("Jsp_login_register/login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Lỗi đăng nhập", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("Jsp_login_register/login.jsp").forward(request, response);
    }
}