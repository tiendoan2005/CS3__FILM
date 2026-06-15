package dao;

import model.Seat;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class SeatDAO {

    public List<Seat> getSeatsByRoom(String roomName) {

        List<Seat> seats = new ArrayList<>();

        String sql =
                "SELECT * FROM seats WHERE room_name = ? ORDER BY seat_code";

        try (
                Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setString(1, roomName);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Seat seat = new Seat();

                seat.setId(rs.getInt("id"));
                seat.setRoomName(rs.getString("room_name"));
                seat.setSeatCode(rs.getString("seat_code"));
                seat.setSeatType(rs.getString("seat_type"));

                seats.add(seat);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return seats;
    }
}