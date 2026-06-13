package com.pirate_treasure.model;

public class LogEntry {

    private String time;
    private String location;
    private int coins;

    public LogEntry(String time, String location, int coins) {
        this.time = time;
        this.location = location;
        this.coins = coins;
    }

    public String getTime() {
        return time;
    }

    public String getLocation() {
        return location;
    }

    public int getCoins() {
        return coins;
    }

}