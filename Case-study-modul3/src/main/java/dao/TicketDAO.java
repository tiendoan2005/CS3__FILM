package dao;

import model.Ticket;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TicketDAO implements GeneralTicketDAO<Ticket> {

    // 1. 🔥 ĐÃ SỬA: Đổi tên bảng từ tickets sang bookings để đồng bộ với Admin
    private static final String INSERT_INTO_BOOKING =
            "INSERT INTO bookings (user_id, showtime_id, seat_number, total_price, status) VALUES (?, ?, ?, ?, ?)";

    @Override
    // Trong TicketDAO.java
    public void save(Ticket ticket) throws SQLException {
        String sql = "INSERT INTO bookings (user_id, showtime_id, seat_number, total_price, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, ticket.getUserId());
            statement.setInt(2, ticket.getShowtimeId()); // Đảm bảo gán đúng
            statement.setString(3, ticket.getSeatNumber());
            statement.setDouble(4, ticket.getTotalPrice());
            statement.setString(5, "SUCCESS");

            statement.executeUpdate();
        }
    }
    // 2. 🔥 ĐÃ SỬA: Đổi hàm lấy lịch sử từ bảng bookings và kết nối qua bảng showtimes để lấy thông tin phim
    public List<Ticket> getTicketsByUserId(int userId) {
        List<Ticket> list = new ArrayList<>();
        String sql = "SELECT b.id, b.user_id, b.showtime_id, b.booking_date, b.total_price, b.status, b.seat_number, " +
                "s.show_date, s.show_time, s.room_name, m.title, m.poster_url " +
                "FROM bookings b " +
                "JOIN showtimes s ON b.showtime_id = s.id " +
                "JOIN movies m ON s.movie_id = m.id " +
                "WHERE b.user_id = ? " +
                "ORDER BY b.booking_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Ticket ticket = new Ticket();
                ticket.setId(rs.getInt("id"));
                ticket.setUserId(rs.getInt("user_id"));
                ticket.setShowtimeId(rs.getInt("showtime_id"));
                ticket.setShowDate(rs.getDate("show_date"));
                // Chú ý: Đổi cột từ booking_time (bảng tickets) thành booking_date (bảng bookings)
                ticket.setBookingTime(rs.getTimestamp("booking_date"));
                ticket.setMovieTitle(rs.getString("title"));
                ticket.setPosterUrl(rs.getString("poster_url"));
                // Lấy thêm tổng tiền thực tế từ DB để hiển thị động thay vì viết cứng 95k
                ticket.setTotalPrice(rs.getDouble("total_price"));
                ticket.setSeatNumber(rs.getString("seat_number"));
                ticket.setRoomName(rs.getString("room_name"));
                ticket.setShowTime(rs.getTime("show_time").toLocalTime());

                list.add(ticket);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}