package model;

import java.time.LocalDate;
import java.time.LocalTime;

public class Showtime {
    private int id;
    private int movieId;
    private LocalDate showDate;
    private LocalTime showTime;
    private String roomName;
    private double ticketPrice;

    // Thuộc tính kèm theo để tiện hiển thị UI
    private Movie movie;

    // Constructor đầy đủ
    public Showtime(int id, int movieId, LocalDate showDate, LocalTime showTime, String roomName, double ticketPrice) {
        this.id = id;
        this.movieId = movieId;
        this.showDate = showDate;
        this.showTime = showTime;
        this.roomName = roomName;
        this.ticketPrice = ticketPrice;
    }

    // Constructor dùng khi thêm mới (không cần ID tự tăng)
    public Showtime(int movieId, LocalDate showDate, LocalTime showTime, String roomName, double ticketPrice) {
        this.movieId = movieId;
        this.showDate = showDate;
        this.showTime = showTime;
        this.roomName = roomName;
        this.ticketPrice = ticketPrice;
    }

    // Getters và Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }
    public LocalDate getShowDate() { return showDate; }
    public void setShowDate(LocalDate showDate) { this.showDate = showDate; }
    public LocalTime getShowTime() { return showTime; }
    public void setShowTime(LocalTime showTime) { this.showTime = showTime; }
    public String getRoomName() { return roomName; }
    public void setRoomName(String roomName) { this.roomName = roomName; }
    public double getTicketPrice() { return ticketPrice; }
    public void setTicketPrice(double ticketPrice) { this.ticketPrice = ticketPrice; }
    public Movie getMovie() { return movie; }
    public void setMovie(Movie movie) { this.movie = movie; }
}