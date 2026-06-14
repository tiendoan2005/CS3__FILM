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

@WebServlet(name = "ProfileServlet", urlPatterns = "/profile")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Kiểm tra trạng thái đăng nhập từ Session
        HttpSession session = request.getSession();
        User userInSession = (User) session.getAttribute("user");

        if (userInSession == null) {
            // Nếu chưa đăng nhập, đá người dùng về trang đăng nhập luôn
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            // 2. Luôn truy vấn lại thông tin mới nhất từ DB (tránh dữ liệu tĩnh cũ bị sai lệch số dư)
            User freshUser = userDAO.getUserById(userInSession.getId());

            if (freshUser == null) {
                response.sendRedirect(request.getContextPath() + "/logout");
                return;
            }

            // 3. Đẩy đối tượng user mới vào request để hiển thị ngoài JSP
            request.setAttribute("userProfile", freshUser);

            // 4. Forward sang trang profile.jsp
            // Lưu ý: Nếu bạn để profile.jsp ở thư mục ngoài, hãy sửa đường dẫn thành "profile.jsp"
            request.getRequestDispatcher("WEB-INF/profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/movies");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Tạm thời chức năng xem thông tin chỉ dùng phương thức GET
        doGet(request, response);
    }
}