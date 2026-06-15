package dao;

import model.Booking;
import model.Movie;
import model.Showtime;
import model.User;
import util.DBConnection;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();

        // Thay thế câu SQL cũ trong hàm getAllBookings() của BookingDAO.java
        String sql = "SELECT b.id, b.user_id, b.showtime_id, b.seat_number, b.total_price, b.booking_date, b.status, " +
                "u.username, s.show_date, s.show_time, m.title " +
                "FROM bookings b " +
                "LEFT JOIN showtimes s ON b.showtime_id = s.id " +
                "LEFT JOIN movies m ON s.movie_id = m.id " +
                "LEFT JOIN users u ON b.user_id = u.id " +
                "ORDER BY b.booking_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setShowtimeId(rs.getInt("showtime_id"));
                booking.setSeatNumber(rs.getString("seat_number"));
                booking.setTotalPrice(rs.getDouble("total_price"));
                booking.setStatus(rs.getString("status"));

                Timestamp bookingTimestamp = rs.getTimestamp("booking_date");
                if (bookingTimestamp != null) {
                    booking.setBookingDate(bookingTimestamp.toLocalDateTime());
                }

                booking.setUserName(rs.getString("username") != null ? rs.getString("username") : "Khách vãng lai");
                booking.setMovieTitle(rs.getString("title") != null ? rs.getString("title") : "Phim đã xóa");

                Date sqlDate = rs.getDate("show_date");
                Time sqlTime = rs.getTime("show_time");
                if (sqlDate != null) {
                    booking.setShowDate(sqlDate.toLocalDate());
                } else {
                    booking.setShowDate(java.time.LocalDate.now()); // Ngày mặc định nếu lỗi DB
                }

                if (sqlTime != null) {
                    booking.setShowTime(sqlTime.toLocalTime());
                } else {
                    booking.setShowTime(java.time.LocalTime.of(0, 0)); // Giờ mặc định nếu lỗi DB
                }

                list.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    // Hủy vé (Cập nhật trạng thái thành 'CANCELLED')
    public void cancelBooking(int bookingId) {
        String sql = "UPDATE bookings SET status = 'CANCELLED' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, bookingId);

            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<String> getBookedSeats(int showtimeId) {

        List<String> bookedSeats = new ArrayList<>();

        String sql =
                "SELECT seat_number " +
                        "FROM bookings " +
                        "WHERE showtime_id = ? " +
                        "AND status = 'SUCCESS'";

        try (
                Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setInt(1, showtimeId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                bookedSeats.add(rs.getString("seat_number"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookedSeats;
    }
}