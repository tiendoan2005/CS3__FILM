package model;

import java.sql.Timestamp;
import java.time.LocalTime;
import java.util.Date;

public class Ticket {
    private int id;
    private int userId;
    private int movieId;
    private Date showDate;
    private Timestamp bookingTime;
    private int showtimeId;
    private String seatNumber;
    private double totalPrice;
    private String roomName;
    private java.time.LocalTime showTime;


    // Thêm 2 thuộc tính bổ trợ để phục vụ hiển thị lịch sử đặt vé
    private String movieTitle;
    private String posterUrl;

    public Ticket() {}

    public Ticket(int userId, int movieId, Date showDate) {
        this.userId = userId;
        this.movieId = movieId;
        this.showDate = showDate;
    }

    // Các Getter và Setter cũ giữ nguyên
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }

    public Date getShowDate() { return showDate; }
    public void setShowDate(Date showDate) { this.showDate = showDate; }

    public Timestamp getBookingTime() { return bookingTime; }
    public void setBookingTime(Timestamp bookingTime) { this.bookingTime = bookingTime; }

    // THÊM CÁC HÀM GETTER / SETTER MỚI VÀO ĐÂY VÀ LỖI TICKETDAO SẼ BIẾN MẤT
    public String getMovieTitle() {
        return movieTitle;
    }

    public void setMovieTitle(String movieTitle) {
        this.movieTitle = movieTitle;
    }

    public String getPosterUrl() {
        return posterUrl;
    }

    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }

    public int getShowtimeId() {
        return showtimeId;
    }

    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public LocalTime getShowTime() {
        return showTime;
    }

    public void setShowTime(LocalTime showTime) {
        this.showTime = showTime;
    }
}