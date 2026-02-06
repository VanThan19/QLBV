package com.tintuc.servlet;

import java.io.IOException;

import com.conn.DBConnect;
import com.dao.TinTucDAO;
import com.entity.TinTuc;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/chiTietTin")
public class NewsDetailServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));

        TinTucDAO dao = new TinTucDAO(DBConnect.getConn());
        TinTuc tin = dao.getTinTucById(id);

        req.setAttribute("tin", tin);

        req.getRequestDispatcher("chiTietTin.jsp").forward(req, resp);
	}
	

}
