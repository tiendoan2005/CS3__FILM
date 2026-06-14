package controller;

import dao.MovieDAO;
import dao.ShowtimeDAO;
import model.Movie;
import model.Showtime;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@WebServlet(name = "AdminShowtimeServlet", urlPatterns = "/admin-showtimes")
public class AdminShowtimeServlet extends HttpServlet {

    private final ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    private final MovieDAO movieDAO = new MovieDAO(); // Dùng để lấy list phim thả vào thẻ <select>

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
                List<Showtime> showtimeList = showtimeDAO.getAllShowtimes();
                request.setAttribute("showtimeList", showtimeList);
                request.getRequestDispatcher("WEB-INF/admin-showtimes.jsp").forward(request, response);
                break;

            case "add":
                // Lấy danh sách phim hiện có để Admin chọn phim muốn tạo suất chiếu
                List<Movie> movieList = movieDAO.getAllMovies();
                request.setAttribute("movieList", movieList);
                request.getRequestDispatcher("jsp_movie/create-showtime.jsp").forward(request, response);
                break;

            case "delete":
                int id = Integer.parseInt(request.getParameter("id"));
                showtimeDAO.deleteShowtime(id);
                response.sendRedirect(request.getContextPath() + "/admin-showtimes");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            int movieId = Integer.parseInt(request.getParameter("movieId"));
            LocalDate showDate = LocalDate.parse(request.getParameter("showDate"));
            // Định dạng giờ từ HTML5 input type="time" thường là HH:mm, ta bổ sung thêm giây :00 nếu cần
            String timeStr = request.getParameter("showTime");
            if(timeStr.length() == 5) timeStr += ":00";
            LocalTime showTime = LocalTime.parse(timeStr);

            String roomName = request.getParameter("roomName");
            double ticketPrice = Double.parseDouble(request.getParameter("ticketPrice"));

            Showtime newShowtime = new Showtime(movieId, showDate, showTime, roomName, ticketPrice);
            showtimeDAO.insertShowtime(newShowtime);

            response.sendRedirect(request.getContextPath() + "/admin-showtimes");
        }
    }
}