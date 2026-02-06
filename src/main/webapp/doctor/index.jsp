<%@page import="com.entity.Doctor"%>
<%@page import="com.conn.DBConnect"%>
<%@page import="com.dao.DoctorDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Dashboard</title>
<%@include file="../GiaoDien/allCss.jsp"%>

<style>

body {
	background: #f4fdfb;
	font-family: "Segoe UI", sans-serif;
}

.page-title {
	font-size: 32px;
	font-weight: 800;
	color: #0b7f6a;
	text-align: center;
	margin-top: 25px;
}

.stat-card {
	background: #ffffff;
	padding: 35px 20px;
	border-radius: 18px;
	text-align: center;
	transition: 0.3s ease;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
	border-left: 6px solid #0b8f6a;
}

.stat-card:hover {
	transform: translateY(-7px);
	box-shadow: 0 12px 28px rgba(0, 0, 0, 0.12);
}

.stat-icon {
	font-size: 48px;
	color: #0b8f6a;
	opacity: 0.9;
}

.stat-title {
	font-size: 22px;
	font-weight: 700;
	margin-top: 12px;
	color: #0a6450;
}

.stat-number {
	font-size: 30px;
	font-weight: 900;
	margin-top: 5px;
	color: #0a7f5c;
}

.container {
	margin-top: 40px;
}
</style>
</head>

<body>

	<c:if test="${empty doctObj}">
		<c:redirect url="../doctor_login.jsp" />
	</c:if>

	<%@include file="navbar.jsp"%>

	<p class="page-title">Bảng Điều Khiển Bác Sĩ</p>

	<%
	Doctor d = (Doctor) session.getAttribute("doctObj");
	DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
	%>

	<div class="container">
		<div class="row justify-content-center">

			<div class="col-md-4 m-3">
				<div class="stat-card">
					<i class="fas fa-user-md stat-icon"></i>
					<div class="stat-title">Tổng Bác Sĩ</div>
					<div class="stat-number"><%=dao.countDoctor()%></div>
				</div>
			</div>

			<div class="col-md-4 m-3">
				<div class="stat-card">
					<i class="far fa-calendar-check stat-icon"></i>
					<div class="stat-title">Tổng Cuộc Hẹn</div>
					<div class="stat-number"><%=dao.countCuocHenTheoId(d.getId())%></div>
				</div>
			</div>

		</div>
	</div>

</body>
</html>
