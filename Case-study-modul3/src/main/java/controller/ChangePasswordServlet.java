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

@WebServlet("/change-password")
public class ChangePasswordServlet
        extends HttpServlet {

    private UserDAO userDAO =
            new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                        "/WEB-INF/change-password.jsp")
                .forward(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession();

        User user =
                (User) session.getAttribute("user");

        String oldPassword =
                request.getParameter("oldPassword");

        String newPassword =
                request.getParameter("newPassword");

        String confirmPassword =
                request.getParameter("confirmPassword");

        if(!newPassword.equals(confirmPassword)){

            request.setAttribute(
                    "error",
                    "Mật khẩu xác nhận không khớp");

            doGet(request,response);
            return;
        }

        boolean success =
                userDAO.changePassword(
                        user.getId(),
                        oldPassword,
                        newPassword);

        if(success){

            request.setAttribute(
                    "success",
                    "Đổi mật khẩu thành công");

        }else{

            request.setAttribute(
                    "error",
                    "Mật khẩu cũ không đúng");
        }

        doGet(request,response);
    }
}