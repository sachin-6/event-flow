package com.event.dao;

import com.event.bean.Event;
import com.event.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDao {

    // Method to get ALL events
    public List<Event> getAllEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT * FROM events ORDER BY event_date DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setName(rs.getString("name"));
                event.setEventDate(rs.getDate("event_date"));
                event.setLocation(rs.getString("location"));
                event.setDescription(rs.getString("description"));
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    // Method to get a SINGLE event by its ID
    public Event getEventById(int eventId) {
        Event event = null;
        String sql = "SELECT * FROM events WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                event = new Event();
                event.setId(rs.getInt("id"));
                event.setName(rs.getString("name"));
                event.setEventDate(rs.getDate("event_date"));
                event.setLocation(rs.getString("location"));
                event.setDescription(rs.getString("description"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return event;
    }

    // ** MISSING METHOD: Method to ADD a new event **
    public boolean addEvent(Event event) {
        String sql = "INSERT INTO events (name, event_date, location, description, created_by) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, event.getName());
            stmt.setDate(2, event.getEventDate());
            stmt.setString(3, event.getLocation());
            stmt.setString(4, event.getDescription());
            stmt.setInt(5, event.getCreatedBy());
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ** MISSING METHOD: Method to DELETE an event by its ID **
    public boolean deleteEventById(int eventId) {
        String sql = "DELETE FROM events WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, eventId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

