package com.event.controller;

import com.event.bean.Event;
import com.event.bean.User;
import com.event.dao.EventDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/events")
public class EventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDao eventDao = new EventDao();

    // This method handles adding events (same as before)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addEvent(request, response);
        }
    }

    // ** NEW: This method will handle deleting events **
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            deleteEvent(request, response);
        }
    }
    
    private void deleteEvent(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Security check: ensure user is an admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null || !"admin".equals(((User) session.getAttribute("user")).getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int eventId = Integer.parseInt(request.getParameter("id"));
            if (eventDao.deleteEventById(eventId)) {
                // Redirect back to the dashboard with a success message
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?message=Event deleted successfully");
            } else {
                // Redirect with an error message
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=Failed to delete event");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=Invalid event ID");
        }
    }

    // This method is the same as before
    private void addEvent(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        if (!"admin".equals(currentUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp");
            return;
        }

        Event newEvent = new Event();
        newEvent.setName(request.getParameter("eventName"));
        newEvent.setEventDate(Date.valueOf(request.getParameter("eventDate")));
        newEvent.setLocation(request.getParameter("location"));
        newEvent.setDescription(request.getParameter("description"));
        newEvent.setCreatedBy(currentUser.getId());

        if (eventDao.addEvent(newEvent)) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?message=Event added successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/add-event.jsp?error=Failed to add event");
        }
    }
}

