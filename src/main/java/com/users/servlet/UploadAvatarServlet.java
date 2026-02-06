package com.users.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import com.conn.DBConnect;
import com.dao.UserProfileDAO;
import com.entity.UserProfile;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/uploadAvatar")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 15
)
public class UploadAvatarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int userId = Integer.parseInt(req.getParameter("userId"));
        Part filePart = req.getPart("avatar");

        if (filePart == null || filePart.getSize() == 0) {
            resp.sendRedirect("profile");
            return;
        }

        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String ext = fileName.substring(fileName.lastIndexOf("."));
        String newName = "user_" + userId + "_" + System.currentTimeMillis() + ext;

        String uploadPath = getServletContext().getRealPath("/") + "user-avatars";
        File dir = new File(uploadPath);
        if (!dir.exists()) dir.mkdirs();

        filePart.write(uploadPath + File.separator + newName);

        String dbPath = "user-avatars/" + newName;

        UserProfileDAO dao = new UserProfileDAO(DBConnect.getConn());

        if (!dao.profileExists(userId)) {
            UserProfile p = new UserProfile();
            p.setUserId(userId);
            dao.insertProfile(p);
        }

        dao.updateAvatar(userId, dbPath);

        resp.sendRedirect("profile");
    }
}
