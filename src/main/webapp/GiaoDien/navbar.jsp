<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">
		<a class="navbar-brand" href="index.jsp"><i
			class="fa-solid fa-hospital"></i>MEDI HOME</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav ms-auto mb-2 mb-lg-0">

				<c:if test="${empty userObj }">

					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="admin_login.jsp"><i
							class="fa-solid fa-right-to-bracket"></i>Admin</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="doctor_login.jsp">Doctor</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="userCuocHen.jsp">Lịch Hẹn</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="users_login.jsp">User</a></li>

				</c:if>



				<c:if test="${not empty userObj }">
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="userCuocHen.jsp">LỊCH HẸN</a></li>

					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="xemCuocHen.jsp">XEM LỊCH HẸN</a></li>

					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="goiYBacSi.jsp">GỢI Ý BÁC SĨ</a></li>

					<li class="nav-item"><a class="nav-link active"
						href="userHoSoBenhAn">HỒ SƠ BỆNH ÁN</a></li>

					

					<div class="dropdown">
						<button class="btn btn-success dropdown-toggle" type="button"
							id="dropdownMenuButton1" data-bs-toggle="dropdown"
							aria-expanded="false">
							<i class="fa-solid fa-user"></i> ${userObj.fullName }
						</button>
						<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
							<li><a href="${pageContext.request.contextPath}/profile">Hồ sơ cá nhân</a></li>
							<li><a class="dropdown-item" href="changepassword.jsp">Change
									Password</a></li>
							<li><a class="dropdown-item" href="userLogout">Logout</a></li>

						</ul>
					</div>


				</c:if>



			</ul>

		</div>
	</div>
</nav>