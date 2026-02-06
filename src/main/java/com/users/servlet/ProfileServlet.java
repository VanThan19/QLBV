package com.users.servlet;

import java.io.IOException;

import com.conn.DBConnect;
import com.dao.UserProfileDAO;
import com.entity.UserProfile;
import com.entity.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("userObj") == null) {
            resp.sendRedirect("users_login.jsp");
            return;
        }

        Users user = (Users) session.getAttribute("userObj");

        UserProfileDAO dao = new UserProfileDAO(DBConnect.getConn());
        UserProfile profile = dao.getProfileByUserId(user.getId());

        if (profile == null) {
            profile = new UserProfile();
            profile.setUserId(user.getId());
            dao.insertProfile(profile);
        }

        req.setAttribute("profile", profile);

        req.getRequestDispatcher("profile.jsp").forward(req, resp);
    }
}
