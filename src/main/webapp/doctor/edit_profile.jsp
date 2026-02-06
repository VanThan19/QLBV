<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.entity.BacSiChuyenKhoa"%>
<%@page import="java.util.List"%>
<%@page import="com.conn.DBConnect"%>
<%@page import="com.dao.ChuyenKhoaDAO"%>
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
	background: linear-gradient(135deg, #e9fdf7 0%, #f6fffc 100%);
	font-family: "Segoe UI", sans-serif;
}

.card {
	border-radius: 18px !important;
	border: none !important;
	padding: 25px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}

.section-title {
	font-size: 28px;
	font-weight: 800;
	color: #0b7f6a;
	text-align: center;
	margin-bottom: 18px;
}

.form-control {
	height: 48px;
	font-size: 16px;
	border-radius: 10px;
	border: 1px solid #cdeee5;
}

.btn-primary, .btn-success {
	padding: 12px;
	font-size: 17px;
	font-weight: bold;
	border-radius: 10px !important;
	transition: 0.25s;
}

.btn-primary:hover, .btn-success:hover {
	transform: translateY(-2px);
	opacity: 0.9;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.card {
	animation: fadeIn 0.6s ease;
}
</style>
</head>
<body>
	<c:if test="${empty doctObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>
	<%@include file="navbar.jsp"%>

	<div class="container p-4">
		<div class="row">

			<div class="col-md-4">
				<div class="card">
					<p class="section-title">🔐 Change Password</p>

					<c:if test="${not empty succMsg}">
						<p class="text-center text-success fs-5">${succMsg}</p>
						<c:remove var="succMsg" scope="session" />
					</c:if>

					<c:if test="${not empty errorMsg}">
						<p class="text-center text-danger fs-6">${errorMsg}</p>
						<c:remove var="errorMsg" scope="session" />
					</c:if>

					<form action="../doctorChangePassword" method="post">
						<div class="mb-3">
							<label>New Password</label> <input type="password"
								name="newPassword" class="form-control" required>
						</div>

						<div class="mb-3">
							<label>Old Password</label> <input type="password"
								name="oldPassword" class="form-control" required>
						</div>

						<input type="hidden" value="${doctObj.id}" name="did">

						<button class="btn btn-success col-md-12">Update Password</button>
					</form>
				</div>
			</div>

			<div class="col-md-7 offset-md-1">
				<div class="card">
					<p class="section-title">👨‍⚕️ Edit Profile</p>

					<c:if test="${not empty succMsgd}">
						<p class="text-center text-success fs-5">${succMsgd}</p>
						<c:remove var="succMsgd" scope="session" />
					</c:if>

					<c:if test="${not empty errorMsgd}">
						<p class="text-center text-danger fs-6">${errorMsgd}</p>
						<c:remove var="errorMsgd" scope="session" />
					</c:if>

					<form action="../editProfileDoctor" method="post">

						<div class="mb-3">
							<label>Họ Và Tên</label> <input type="text" name="fullName"
								class="form-control" required value="${doctObj.fullName}">
						</div>

						<div class="mb-3">
							<label>Ngày Sinh</label> <input type="date" name="dob"
								class="form-control" required value="${doctObj.dob}">
						</div>

						<div class="mb-3">
							<label>Trình Độ Chuyên Môn</label> <input type="text"
								name="qualification" class="form-control" required
								value="${doctObj.qualification}">
						</div>

						<div class="mb-3">
							<label>Chuyên Khoa</label> <select name="chuyenKhoa"
								class="form-control" required>
								<option>${doctObj.chuyenKhoa}</option>

								<%
								ChuyenKhoaDAO dao = new ChuyenKhoaDAO(DBConnect.getConn());
								List<BacSiChuyenKhoa> list = dao.getAllSpec();
								for (BacSiChuyenKhoa bs : list) {
								%>
								<option><%=bs.getTenChuyenKhoa()%></option>
								<%
								}
								%>
							</select>
						</div>

						<div class="mb-3">
							<label>Email</label> <input type="text" readonly
								class="form-control" name="email" value="${doctObj.email}">
						</div>

						<div class="mb-3">
							<label>Số Điện Thoại</label> <input type="text" name="mobno"
								class="form-control" value="${doctObj.mobNo}" required
								maxlength="11" pattern="[0-9]{9,11}" inputmode="numeric"
								title="Số điện thoại chỉ được nhập số (9–11 chữ số)"
								oninput="onlyNumber(this)">
						</div>

						<input type="hidden" name="id" value="${doctObj.id}">

						<button class="btn btn-primary">Update Profile</button>
					</form>

				</div>
			</div>

		</div>
	</div>

</body>
</html>