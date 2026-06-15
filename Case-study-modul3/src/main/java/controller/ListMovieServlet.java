package controller;

import dao.MovieDAO;
import dao.SeatDAO;
import model.Movie;
import model.Seat;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ListMovieServlet", urlPatterns = "/list")
public class ListMovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Movie> movieList = movieDAO.getAllMovies();
        SeatDAO seatDAO = new SeatDAO();

        List<Seat> seats = seatDAO.getSeatsByRoom("Phòng Chiếu 01");

        System.out.println("===== TEST SEAT =====");
        System.out.println("Tổng ghế: " + seats.size());

        for (Seat seat : seats) {
            System.out.println(seat.getSeatCode());
        }

        request.setAttribute("movieList", movieList);

        request.getRequestDispatcher("/jsp_movie/list.jsp").forward(request, response);
    }
}
