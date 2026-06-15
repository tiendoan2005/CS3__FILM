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

@WebServlet("/edit-profile")
public class EditProfileServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user =
                (User) session.getAttribute("user");

        if(user == null){
            response.sendRedirect("login");
            return;
        }

        User freshUser =
                userDAO.getUserById(user.getId());

        request.setAttribute("userProfile", freshUser);

        request.getRequestDispatcher(
                        "./jsp_movie/edit-profile.jsp")
                .forward(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user =
                (User) session.getAttribute("user");

        String username =
                request.getParameter("username");

        String email =
                request.getParameter("email");

        User updateUser = new User();

        updateUser.setId(user.getId());
        updateUser.setUsername(username);
        updateUser.setEmail(email);

        boolean success =
                userDAO.updateProfile(updateUser);

        if(success){

            user.setUsername(username);
            user.setEmail(email);

            session.setAttribute("user", user);

            response.sendRedirect("profile");

        }else{
            request.setAttribute("error",
                    "Cập nhật thất bại");

            doGet(request,response);
        }
    }
}
