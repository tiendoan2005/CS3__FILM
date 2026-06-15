package dao;

import model.User;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO implements GeneralUserDAO<User> {
    private static final String REGISTER_USER = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
    private static final String LOGIN_USER = "SELECT * FROM users WHERE username = ? AND password = ?";

    @Override
    public boolean register(User user) throws SQLException {
        try(Connection connection = DBConnection.getConnection();
        PreparedStatement statement = connection.prepareStatement(REGISTER_USER)) {
            statement.setString(1, user.getUsername());
            statement.setString(2, user.getPassword());
            statement.setString(3, user.getEmail());

            return statement.executeUpdate() > 0;
        }
    }

    @Override
    public User login(String username, String password) throws SQLException {
        try(Connection connection = DBConnection.getConnection();
            PreparedStatement statement = connection.prepareStatement(LOGIN_USER)) {
            statement.setString(1, username);
            statement.setString(2, password);
            ResultSet resultSet = statement.executeQuery();
            if(resultSet.next()) {
                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setUsername(resultSet.getString("username"));
                user.setPassword(resultSet.getString("password"));
                user.setEmail(resultSet.getString("email"));
                user.setBalance(resultSet.getDouble("balance"));
                user.setRole(resultSet.getString("role"));

                return user;
            }
        }
        return null;
    }

    // Hàm lấy số dư hiện tại của User
    public double getBalance(int userId) {
        String sql = "SELECT balance FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble("balance");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Hàm trừ tiền trong tài khoản khi đặt vé thành công
    public boolean deductBalance(int userId, double amount) {
        String sql = "UPDATE users SET balance = balance - ? WHERE id = ? AND balance >= ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, amount);
            ps.setInt(2, userId);
            ps.setDouble(3, amount); // Đảm bảo số dư lớn hơn hoặc bằng số tiền cần trừ

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0; // Trả về true nếu trừ tiền thành công
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean addBalance(int userId, double amount) {
        String sql = "UPDATE users SET balance = balance + ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, amount);
            ps.setInt(2, userId);

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0; // Trả về true nếu cộng tiền thành công
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Hàm lấy lại thông tin user mới nhất dựa trên ID (để làm tươi Session)
    public User getUserById(int id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setBalance(rs.getDouble("balance")); // Lấy số dư mới nhất từ DB
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    return user;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean changePassword(int userId,
                                  String oldPassword,
                                  String newPassword) {

        String checkSql =
                "SELECT * FROM users WHERE id=? AND password=?";

        String updateSql =
                "UPDATE users SET password=? WHERE id=?";

        try (
                Connection conn = DBConnection.getConnection()
        ) {

            PreparedStatement check =
                    conn.prepareStatement(checkSql);

            check.setInt(1, userId);
            check.setString(2, oldPassword);

            ResultSet rs = check.executeQuery();

            if (!rs.next()) {
                return false;
            }

            PreparedStatement update =
                    conn.prepareStatement(updateSql);

            update.setString(1, newPassword);
            update.setInt(2, userId);

            return update.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateProfile(User user) {

        String sql =
                "UPDATE users SET username = ?, email = ? WHERE id = ?";

        try (
                Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setInt(3, user.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
