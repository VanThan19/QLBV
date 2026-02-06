<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Gợi ý bác sĩ phù hợp | MediHome</title>
<%@include file="GiaoDien/allCss.jsp"%>

<style>

body {
	background: url("images/bg_medi.jpg") no-repeat center center/cover;
	background-attachment: fixed;
}

body::before {
	content: "";
	position: fixed;
	inset: 0;
	background: rgba(255, 255, 255, 0.55);
	backdrop-filter: blur(6px);
	z-index: -1;
}

.suggest-card {
	background: #fff;
	padding: 40px;
	border-radius: 18px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
	animation: fadeIn 0.5s ease;
}

.form-control {
	height: 50px;
	border-radius: 12px;
	border: 1px solid #d3efe7;
	font-size: 16px;
	padding-left: 15px;
}

.btn-find {
	background: #0b8f6a;
	color: #fff;
	padding: 12px 35px;
	font-size: 18px;
	border-radius: 10px;
	font-weight: 600;
	transition: 0.3s;
}

.btn-find:hover {
	background: #087f56;
	transform: translateY(-2px);
}

.table {
	border-radius: 12px;
	overflow: hidden;
}

.table thead {
	background: #0b8f6a;
	color: #fff;
}

.table-hover tbody tr:hover {
	background: #e8fff7;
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

	<%@include file="GiaoDien/navbar.jsp"%>

	<div class="container mt-5 mb-5">
		<div class="suggest-card">

			<h2 class="text-center text-success fw-bold">🔍 Gợi ý bác sĩ phù
				hợp</h2>
			<p class="text-center text-muted">Nhập triệu chứng để hệ thống tự
				động tìm chuyên khoa và bác sĩ phù hợp nhất cho bạn.</p>
			
			<form action="<%=request.getContextPath()%>/suggestDoctor"
				method="post" class="mt-4">

				<label class="fw-bold">Triệu chứng:</label>

				<div class="input-group mb-4">
					<span class="input-group-text bg-success text-white"> <i
						class="fas fa-stethoscope"></i>
					</span> <input type="text" name="trieuChung" id="trieuChung"
						class="form-control"
						placeholder="Ví dụ: đau đầu, ho nhiều, khó thở, đau mắt..."
						required>
				</div>

				<div class="text-center">
					<button type="submit" class="btn-find">
						<i class="fas fa-search"></i> Tìm bác sĩ
					</button>
				</div>
			</form>

			<c:if test="${not empty errorMsg}">
				<div class="alert alert-danger mt-4 text-center">${errorMsg}</div>
			</c:if>

			<c:if test="${not empty listDoc}">
				<hr class="mt-5">

				<h4 class="text-primary fw-bold">
					Kết quả gợi ý cho triệu chứng: <span class="text-success">"${trieuChung}"</span>
				</h4>

				<table class="table table-hover mt-3">
					<thead>
						<tr>
							<th>#</th>
							<th>Tên bác sĩ</th>
							<th>Chuyên khoa</th>
							<th>Email</th>
							<th>Số điện thoại</th>
							<th>Đặt lịch</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="d" items="${listDoc}" varStatus="loop">
							<tr>
								<td>${loop.index + 1}</td>
								<td>${d.fullName}</td>
								<td>${d.chuyenKhoa}</td>
								<td>${d.email}</td>
								<td>${d.mobNo}</td>
								<td><a href="userCuocHen.jsp?doctor=${d.fullName}"
									class="btn btn-outline-success btn-sm"> <i
										class="fas fa-calendar-check"></i> Đặt lịch
								</a></td>
							</tr>
						</c:forEach>
					</tbody>

				</table>
			</c:if>

		</div>
	</div>

</body>
</html>
