package model;

import java.time.LocalDate;

public class Movie {
    private int id;
    private String title;
    private String genre;
    private int duration;
    private String description;
    private LocalDate startDate;
    private LocalDate endDate;
    private String posterUrl; // Thêm trường này để lưu link ảnh poster

    // Constructor đầy đủ tham số (dùng khi lấy dữ liệu từ DB lên)
    public Movie(int id, String title, String genre, int duration, String description, LocalDate startDate, LocalDate endDate, String posterUrl) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        this.duration = duration;
        this.description = description;
        this.startDate = startDate;
        this.endDate = endDate;
        this.posterUrl = posterUrl;
    }

    // Constructor không có ID (dùng khi Thêm mới phim - ID tự tăng)
    public Movie(String title, String genre, int duration, String description, LocalDate startDate, LocalDate endDate, String posterUrl) {
        this.title = title;
        this.genre = genre;
        this.duration = duration;
        this.description = description;
        this.startDate = startDate;
        this.endDate = endDate;
        this.posterUrl = posterUrl;
    }

    // Constructor mặc định không tham số (Nên có trong mô hình Java Bean)
    public Movie() {
    }


    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDate endDate) {
        this.endDate = endDate;
    }

    public String getPosterUrl() {
        return posterUrl;
    }

    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }
}