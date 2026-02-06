<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User page</title>
<%@include file="GiaoDien/allCss.jsp"%>
<style>

body {
	background: url("images/anhnenadmin.webp");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	min-height: 100vh;
}

body::before {
	content: "";
	position: fixed;
	inset: 0;
	background: rgba(255, 255, 255, 0.55);
	backdrop-filter: blur(6px);
	z-index: -1;
}

.login-card {
	background: #fff;
	width: 480px;
	padding: 45px 50px;
	margin: 120px auto;
	border-radius: 22px;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.15);
	animation: fadeIn .6s ease;
}

.login-title {
	font-size: 30px;
	font-weight: 800;
	text-align: center;
	color: #0b7f6a;
	margin-bottom: 25px;
}

.input-group-text {
	background: #e0fff4;
	border: none;
	font-size: 20px;
	color: #0b7f6a;
}

.form-control {
	height: 50px;
	font-size: 17px;
	border-radius: 12px;
	border: 1px solid #c6eee2;
}

.btn-login {
	width: 100%;
	background: #0b8f6a;
	color: white;
	font-size: 20px;
	padding: 12px;
	border-radius: 12px;
	font-weight: bold;
	transition: .3s;
}

.btn-login:hover {
	background: #087f56;
	transform: translateY(-2px);
}

.register-link {
	font-weight: 600;
	color: #0077cc;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(12px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>
<body>
	<%@include file="GiaoDien/navbar.jsp"%>

	<div class="login-card">

		<p class="login-title">👤 User Login</p>

		<c:if test="${not empty succMsg}">
			<p class="text-center text-success fs-5">${succMsg}</p>
			<c:remove var="succMsg" scope="session" />
		</c:if>

		<c:if test="${not empty errorMsg}">
			<p class="text-center text-danger fs-5">${errorMsg}</p>
			<c:remove var="errorMsg" scope="session" />
		</c:if>

		<form action="userLogin" method="post">

			<div class="input-group mb-3">
				<span class="input-group-text"><i class="fas fa-envelope"></i></span>
				<input required name="email" type="email" class="form-control" placeholder="Nhập email của bạn">
			</div>

			<div class="input-group mb-4">
				<span class="input-group-text"><i class="fas fa-lock"></i></span> 
				<input required name="password" type="password" class="form-control" placeholder="Nhập mật khẩu">
			</div>

			<button type="submit" class="btn-login">Login</button>
		</form>

		<p class="text-center mt-3">
			Bạn chưa có tài khoản? <a href="DangKyUser.jsp" class="register-link">Đăng
				ký ngay</a>
		</p>

	</div>

</body>
</html>