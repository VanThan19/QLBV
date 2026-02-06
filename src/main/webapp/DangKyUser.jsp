<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="GiaoDien/allCss.jsp"%>
<style>
body {
	background: url("images/anhnenadmin.webp") no-repeat center center/cover;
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

.register-card {
	background: #fff;
	width: 480px;
	padding: 45px 50px;
	margin: 120px auto;
	border-radius: 22px;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.15);
	animation: fadeIn .6s ease;
}

.register-title {
	font-size: 30px;
	font-weight: 800;
	text-align: center;
	margin-bottom: 25px;
	color: #0b7f6a;
}

.input-group-text {
	background: #e0fff4;
	border: none;
	color: #0b7f6a;
	font-size: 20px;
}

.form-control {
	height: 50px;
	border-radius: 12px;
	border: 1px solid #c6eee2;
	font-size: 17px;
}

.btn-register {
	width: 100%;
	background: #0b8f6a;
	color: white;
	font-size: 20px;
	padding: 12px;
	border-radius: 12px;
	font-weight: 700;
	transition: 0.3s;
}

.btn-register:hover {
	background: #087f56;
	transform: translateY(-2px);
}

.login-link {
	font-weight: 600;
	color: #0077cc;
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
</style>
</head>
<body>

	<div class="register-card">

		<p class="register-title">📝 User Register</p>

		<c:if test="${not empty succMsg}">
			<p class="text-center text-success fs-5">${succMsg}</p>
			<c:remove var="succMsg" scope="session" />
		</c:if>

		<c:if test="${not empty errorMsg}">
			<p class="text-center text-danger fs-5">${errorMsg}</p>
			<c:remove var="errorMsg" scope="session" />
		</c:if>

		<form action="${pageContext.request.contextPath}/user_register"
			method="post">

			<div class="input-group mb-3">
				<span class="input-group-text"><i class="fas fa-user"></i></span> <input
					type="text" name="fullname" required class="form-control"
					placeholder="Họ và tên">
			</div>

			<div class="input-group mb-3">
				<span class="input-group-text"><i class="fas fa-envelope"></i></span>
				<input type="email" name="email" required class="form-control"
					placeholder="Địa chỉ email">
			</div>

			<div class="input-group mb-4">
				<span class="input-group-text"><i class="fas fa-lock"></i></span> <input
					type="password" name="password" required class="form-control"
					placeholder="Mật khẩu">
			</div>

			<button type="submit" class="btn-register">Register</button>
		</form>

		<p class="text-center mt-3">
			Đã có tài khoản? <a href="users_login.jsp" class="login-link">Đăng
				nhập ngay</a>
		</p>

	</div>

</body>
</html>