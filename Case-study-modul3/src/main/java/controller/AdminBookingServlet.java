package controller;

import dao.BookingDAO;
import model.Booking;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminBookingServlet", urlPatterns = "/admin-bookings")
public class AdminBookingServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "list":
                List<Booking> bookingList = bookingDAO.getAllBookings();
                request.setAttribute("bookingList", bookingList);
                request.getRequestDispatcher("WEB-INF/admin-bookings.jsp").forward(request, response);
                break;

            case "cancel":
                int id = Integer.parseInt(request.getParameter("id"));
                bookingDAO.cancelBooking(id);
                // Hủy xong điều hướng lộn về trang danh sách vé
                response.sendRedirect(request.getContextPath() + "/admin-bookings");
                break;
        }
    }
}