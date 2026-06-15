package model;

public class Seat {

    private int id;
    private String roomName;
    private String seatCode;
    private String seatType;

    public Seat() {
    }

    public Seat(int id, String roomName, String seatCode, String seatType) {
        this.id = id;
        this.roomName = roomName;
        this.seatCode = seatCode;
        this.seatType = seatType;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public String getSeatCode() {
        return seatCode;
    }

    public void setSeatCode(String seatCode) {
        this.seatCode = seatCode;
    }

    public String getSeatType() {
        return seatType;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }
}