package com.users.servlet;

import java.io.IOException;

import com.conn.DBConnect;
import com.dao.UserProfileDAO;
import com.entity.UserProfile;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        int userId = Integer.parseInt(req.getParameter("userId"));
        String gender = req.getParameter("gender");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String insurance = req.getParameter("insurance");
        String dob = req.getParameter("dob");

        // Validate phone
        if (phone != null && !phone.isEmpty() && !phone.matches("\\d{9,11}")) {
            session.setAttribute("errorMsg", "Số điện thoại không hợp lệ");
            resp.sendRedirect("profile");
            return;
        }

        UserProfile profile = new UserProfile();
        profile.setUserId(userId);
        profile.setGender(gender);
        profile.setPhone(phone);
        profile.setAddress(address);
        profile.setInsuranceNumber(insurance);

        try {
            profile.setDob(dob == null || dob.isEmpty() ? null : java.sql.Date.valueOf(dob));
        } catch (Exception e) {
            profile.setDob(null);
        }

        UserProfileDAO dao = new UserProfileDAO(DBConnect.getConn());

        boolean result;
        if (dao.profileExists(userId)) {
            result = dao.updateProfile(profile);
        } else {
            result = dao.insertProfile(profile);
        }

        session.setAttribute(
            result ? "succMsg" : "errorMsg",
            result ? "Cập nhật thành công" : "Cập nhật thất bại"
        );

        resp.sendRedirect("profile");
    }
}
