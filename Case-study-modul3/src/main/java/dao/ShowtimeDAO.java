package dao;

import model.Movie;
import model.Showtime;
import util.DBConnection;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class ShowtimeDAO {

    // Lấy toàn bộ suất chiếu kèm thông tin phim để hiển thị lên Dashboard Admin
    public List<Showtime> getAllShowtimes() {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title, m.poster_url FROM showtimes s " +
                "JOIN movies m ON s.movie_id = m.id " +
                "ORDER BY s.show_date DESC, s.show_time ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {// Chú ý sửa lại hàm của bạn nếu viết khác

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Showtime st = new Showtime(
                        rs.getInt("id"),
                        rs.getInt("movie_id"),
                        rs.getDate("show_date").toLocalDate(),
                        rs.getTime("show_time").toLocalTime(),
                        rs.getString("room_name"),
                        rs.getDouble("ticket_price")
                );
                // Đổ thêm thông tin phim đi kèm
                Movie m = new Movie();
                m.setId(rs.getInt("movie_id"));
                m.setTitle(rs.getString("title"));
                m.setPosterUrl(rs.getString("poster_url"));
                st.setMovie(m);

                list.add(st);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Thêm suất chiếu mới
    public void insertShowtime(Showtime st) {
        String sql = "INSERT INTO showtimes (movie_id, show_date, show_time, room_name, ticket_price) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, st.getMovieId());
            stmt.setDate(2, Date.valueOf(st.getShowDate()));
            stmt.setTime(3, Time.valueOf(st.getShowTime()));
            stmt.setString(4, st.getRoomName());
            stmt.setDouble(5, st.getTicketPrice());
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Xóa suất chiếu
    public void deleteShowtime(int id) {
        String sql = "DELETE FROM showtimes WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Lấy danh sách suất chiếu của RIÊNG một bộ phim cụ thể (Dùng cho trang đặt vé User)
    public List<Showtime> getShowtimesByMovieId(int movieId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title, m.poster_url FROM showtimes s " +
                "JOIN movies m ON s.movie_id = m.id " +
                "WHERE s.movie_id = ? " +
                "ORDER BY s.show_date ASC, s.show_time ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, movieId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Showtime st = new Showtime(
                        rs.getInt("id"),
                        rs.getInt("movie_id"),
                        rs.getDate("show_date").toLocalDate(),
                        rs.getTime("show_time").toLocalTime(),
                        rs.getString("room_name"),
                        rs.getDouble("ticket_price")
                );
                Movie m = new Movie();
                m.setId(rs.getInt("movie_id"));
                m.setTitle(rs.getString("title"));
                m.setPosterUrl(rs.getString("poster_url"));
                st.setMovie(m);

                list.add(st);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}