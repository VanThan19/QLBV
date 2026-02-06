package com.users.servlet;

import java.io.IOException;

import org.apache.catalina.connector.Response;

import com.conn.DBConnect;
import com.dao.UserDAO;
import com.entity.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/user_register")
public class UserRegister extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html; charset=UTF-8");

		try {
			String fullName = req.getParameter("fullname");
			String email = req.getParameter("email");
			String password = req.getParameter("password");

			HttpSession session = req.getSession();
			UserDAO dao = new UserDAO(DBConnect.getConn());

			if (dao.checkEmailExists(email)) {
				session.setAttribute("errorMsg", "Email đã được đăng ký!");
				resp.sendRedirect("DangKyUser.jsp");
				return;
			}

			Users u = new Users(fullName, email, password);
			boolean f = dao.UsersRegister(u);

			if (f) {
				session.setAttribute("succMsg", "Đăng ký thành công!");
			} else {
				session.setAttribute("errorMsg", "Đăng ký thất bại!");
			}

			resp.sendRedirect("DangKyUser.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

}
