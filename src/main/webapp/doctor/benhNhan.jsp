<%@page import="com.conn.DBConnect"%>
<%@page import="com.entity.CuocHen"%>
<%@page import="java.util.List"%>
<%@page import="com.dao.CuocHenDAO"%>
<%@page import="com.entity.Doctor"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="../GiaoDien/allCss.jsp"%>
<style type="text/css">
body {
	background: #f4fdfb;
	font-family: "Segoe UI", sans-serif;
}

.card {
	border-radius: 18px !important;
	padding: 25px;
	box-shadow: 0 6px 22px rgba(0, 0, 0, 0.08);
	border: none;
}

.page-title {
	font-size: 30px;
	font-weight: 800;
	text-align: center;
	color: #0b7f6a;
	margin-bottom: 25px;
}

.table {
	border-collapse: separate;
	border-spacing: 0 12px;
}

.table thead th {
	font-weight: 700;
	color: #0b7f6a;
	background: #e9fdf7;
	border: none !important;
	padding: 14px;
}

.table tbody tr {
	background: #ffffff;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

.table tbody tr td, .table tbody tr th {
	padding: 15px;
	vertical-align: middle;
	border-top: none !important;
}

.table tbody tr:hover {
	transform: scale(1.01);
	transition: 0.2s;
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
}

.btn-outline-success {
	border-radius: 8px !important;
	font-weight: 600;
}

.btn-warning {
	border-radius: 8px !important;
	font-weight: 600;
}

.btn-secondary {
	border-radius: 8px !important;
}
</style>
</head>
<body>
	<c:if test="${empty doctObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>

	<%@include file="navbar.jsp"%>

	<div class="container p-4">
		<div class="card">
			<p class="page-title">Chi Tiết Bệnh Nhân</p>

			<c:if test="${not empty errorMsg}">
				<p class="text-center text-danger fs-5">${errorMsg}</p>
				<c:remove var="errorMsg" scope="session" />
			</c:if>

			<c:if test="${not empty succMsg}">
				<p class="text-center text-success fs-5">${succMsg}</p>
				<c:remove var="succMsg" scope="session" />
			</c:if>

			<table class="table">
				<thead>
					<tr>
						<th>Họ Và Tên</th>
						<th>Giới Tính</th>
						<th>Tuổi</th>
						<th>Ngày Hẹn</th>
						<th>Email</th>
						<th>Số ĐT</th>
						<th>Bệnh Tật</th>
						<th>Trạng Thái</th>
						<th>Hoạt Động</th>
					</tr>
				</thead>

				<tbody>
					<%
					Doctor d = (Doctor) session.getAttribute("doctObj");
					CuocHenDAO dao = new CuocHenDAO(DBConnect.getConn());
					List<CuocHen> list = dao.getAllCuocHenByDoctorLogin(d.getId());
					for (CuocHen h : list) {
					%>
					<tr>
						<th><%=h.getFullName()%></th>
						<td><%=h.getGioiTinh()%></td>
						<td><%=h.getAge()%></td>
						<td><%=h.getNgayHen()%></td>
						<td><%=h.getEmail()%></td>
						<td><%=h.getSdt()%></td>
						<td><%=h.getBenhTat()%></td>
						<td><%=h.getTrangThai()%></td>

						<td>
							<%
							if ("Đã xác nhận".equalsIgnoreCase(h.getTrangThai()) || "Hoàn thành".equalsIgnoreCase(h.getTrangThai())) {
							%> <a
							href="${pageContext.request.contextPath}/doctor/add_benh_an.jsp?cuocHenId=<%=h.getId()%>&userId=<%=h.getUserId()%>"
							class="btn btn-sm btn-outline-success">Nhập hồ sơ</a> <%
                                 } else if ("Pending".equalsIgnoreCase(h.getTrangThai())) {
                                         %> <a href="../updateTrangThai?id=<%=h.getId()%>" class="btn btn-sm btn-warning">Xác nhận</a> <%
                                 } else {
                                  %>
							<button class="btn btn-sm btn-secondary" disabled>Không
								khả dụng</button> <%
                                  }
                               %>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</div>
</body>
</html>