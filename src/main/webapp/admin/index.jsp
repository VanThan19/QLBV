<%@page import="com.conn.DBConnect"%>
<%@page import="com.dao.DoctorDAO"%>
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
<style>
body {
	background: linear-gradient(#f5fffb, #e9fff7);
	min-height: 100vh;
}

.dashboard-title {
	text-align: center;
	font-size: 32px;
	font-weight: 700;
	color: #0b8f6a;
	margin-bottom: 40px;
}

.card-premium {
	background: #ffffff;
	border-radius: 18px;
	padding: 25px;
	text-align: center;
	transition: 0.25s ease-in-out;
	cursor: pointer;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.07);
	border-top: 4px solid #0b8f6a;
}

.card-premium:hover {
	transform: translateY(-6px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
}

.card-premium i {
	font-size: 45px;
	color: #0b8f6a;
	margin-bottom: 10px;
}

.card-premium p {
	font-size: 20px;
	font-weight: 600;
	color: #0b8f6a;
}

.card-premium span {
	display: block;
	font-size: 26px;
	margin-top: 3px;
	font-weight: bold;
	color: #087f56;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>


	<c:if test="${empty adminObj }">
		<c:redirect url="../admin_login.jsp"></c:redirect>
	</c:if>


	<div class="container p-5">

		<p class="dashboard-title">Bảng Điều Khiển Quản Trị</p>

		<c:if test="${not empty errorMsg}">
			<p class="fs-4 text-center text-danger">${errorMsg}</p>
			<c:remove var="errorMsg" scope="session" />
		</c:if>

		<c:if test="${not empty succMsg}">
			<p class="fs-4 text-center text-success">${succMsg}</p>
			<c:remove var="succMsg" scope="session" />
		</c:if>

		<%
		DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
		%>

		<div class="row justify-content-center">

			<div class="col-md-3 m-3">
				<div class="card-premium">
					<i class="fas fa-user-md"></i>
					<p>Bác Sĩ</p>
					<span><%=dao.countDoctor()%></span>
				</div>
			</div>

			<div class="col-md-3 m-3">
				<div class="card-premium">
					<i class="fas fa-users"></i>
					<p>Người Dùng</p>
					<span><%=dao.countUser() %></span>
				</div>
			</div>

			<div class="col-md-3 m-3">
				<div class="card-premium">
					<i class="fas fa-calendar-check"></i>
					<p>Tổng Số Cuộc Hẹn</p>
					<span><%=dao.countCuocHen()%></span>
				</div>
			</div>

			<div class="col-md-3 m-3" data-bs-toggle="modal"
				data-bs-target="#exampleModal">
				<div class="card-premium">
					<i class="fas fa-stethoscope"></i>
					<p>Bác Sĩ Chuyên Khoa</p>
					<span><%=dao.countBacSiChuyenKhoa()%></span>
				</div>
			</div>

		</div>

	</div>


	<div class="modal fade" id="exampleModal" tabindex="-1"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Close"></button>
				</div>
				<div class="modal-body">

					<form action="../add_ck" method="post">

						<div class="form-group">
							<label>Nhập Tên Chuyên Khoa</label> <input type="text"
								name="nameCK" class="form-control">
						</div>
						<div class="text-center mt-3">

							<button type="submit" class="btn btn-primary">Thêm</button>

						</div>

					</form>

				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Đóng</button>

				</div>
			</div>
		</div>
	</div>

</body>
</html>