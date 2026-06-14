package model;

public class User {
    private int id;
    private String username;
    private String password;
    private String email;
    private double balance; // Thêm dấu chấm phẩy vào đây để hết lỗi cú pháp
    private String role;

    public User() {} // Đổi dấu ; thành {} cho đúng chuẩn viết block hàm

    // Constructor đầy đủ tham số bao gồm cả số dư tài khoản
    public User(int id, String username, String password, String email, double balance) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.email = email;
        this.balance = balance;
    }

    public User(int id, String username, String password, String email) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.email = email;
    }

    public User(String username, String password, String email) {
        this.username = username;
        this.password = password;
        this.email = email;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // THÊM ĐẦY ĐỦ GETTER VÀ SETTER CHO BALANCE
    public double getBalance() {
        return balance;
    }

    public void setBalance(double balance) {
        this.balance = balance;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
}