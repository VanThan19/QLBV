<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>admin page</title>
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
    -webkit-backdrop-filter: blur(6px);
    z-index: -1;
}

.login-area {
	display: flex;
	justify-content: center;
	margin-top: 100px; /* cách navbar */
}

.login-card {
	background: #ffffff;
	padding: 50px 55px;
	border-radius: 25px;
	width: 520px; /* <<< TO HƠN */
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
	animation: fadeIn 0.6s ease;
}

.login-title {
	font-size: 32px;
	font-weight: 800;
	text-align: center;
	color: #0b8f6a;
	margin-bottom: 25px;
}

.input-group-text {
	background: #e0fff4;
	border: none;
	color: #0b8f6a;
	font-size: 20px;
}

.form-control {
	height: 52px; /* TO HƠN */
	font-size: 17px;
	border-radius: 12px;
	border: 1px solid #cdeee5;
	padding-left: 15px;
}

.btn-login {
	width: 100%;
	background: #0b8f6a;
	font-size: 20px;
	font-weight: 700;
	padding: 14px;
	border-radius: 12px;
	color: white;
	transition: 0.3s;
}

.btn-login:hover {
	background: #087f56;
	transform: translateY(-2px);
}

.create-link a {
	font-size: 16px;
	font-weight: 600;
}

@
keyframes fadeIn {
	from {opacity: 0;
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
	<%@include file="GiaoDien/navbar.jsp"%>

	<div class="login-area">
		<div class="login-card">

			<p class="login-title">🔐 Admin Login</p>

			<c:if test="${not empty succMsg}">
				<p class="text-center text-success fs-5">${succMsg}</p>
				<c:remove var="succMsg" scope="session" />
			</c:if>

			<c:if test="${not empty errorMsg}">
				<p class="text-center text-danger fs-5">${errorMsg}</p>
				<c:remove var="errorMsg" scope="session" />
			</c:if>

			<form action="adminLogin" method="post">

				<div class="input-group mb-3">
					<span class="input-group-text"><i class="fas fa-envelope"></i></span>
					<input type="email" name="email" class="form-control" required
						placeholder="Email address">
				</div>

				<div class="input-group mb-3">
					<span class="input-group-text"><i class="fas fa-lock"></i></span> <input
						type="password" name="password" class="form-control" required
						placeholder="Password">
				</div>

				<button class="btn-login">Login</button>

			</form>

			<p class="text-center mt-3">
				Don't have an account? <a href="#" class="text-primary">Create
					one</a>
			</p>

		</div>
	</div>

</body>
</html>