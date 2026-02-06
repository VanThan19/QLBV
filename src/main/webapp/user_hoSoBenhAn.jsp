<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hồ Sơ Bệnh Án | MediHome</title>
<%@include file="../GiaoDien/allCss.jsp"%>

<style>

body {
	background: url("../images/bg_medi.jpg") no-repeat center center/cover;
}

body::before {
	position: fixed;
	content: "";
	inset: 0;
	backdrop-filter: blur(6px);
	background: rgba(255, 255, 255, 0.55);
	z-index: -1;
}

.record-card {
	background: #fff;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
	animation: fadeIn 0.5s ease;
}

.title {
	font-size: 32px;
	font-weight: 800;
	color: #0b8f6a;
	text-align: center;
}

.table {
	border-radius: 14px;
	overflow: hidden;
}

.table thead {
	background: #0b8f6a !important;
	color: white !important;
}

.table tbody tr:hover {
	background: #ecfff8 !important;
	transition: 0.2s;
}

.btn-pdf {
	border-radius: 10px;
	padding: 5px 12px;
	font-size: 14px;
	border-color: #0b8f6a !important;
	color: #0b8f6a !important;
}

.btn-pdf:hover {
	background: #0b8f6a !important;
	color: #fff !important;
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

	<%@include file="../GiaoDien/navbar.jsp"%>

	<div class="container mt-5 mb-5">

		<div class="record-card">

			<h2 class="title mb-4">🩺 Hồ Sơ Bệnh Án</h2>

			<c:if test="${empty recordList}">
				<p class="text-center text-muted fs-5">Chưa có hồ sơ bệnh án
					nào.</p>
			</c:if>

			<c:if test="${not empty recordList}">
				<div class="table-responsive">
					<table class="table table-hover text-center align-middle">
						<thead>
							<tr>
								<th>Ngày Tạo</th>
								<th>Bác Sĩ</th>
								<th>Ngày Khám</th>
								<th>Triệu Chứng</th>
								<th>Chẩn Đoán</th>
								<th>Toa Thuốc</th>
								<th>Tái Khám</th>
								<th>Kết Quả Xét Nghiệm</th>
							</tr>
						</thead>

						<tbody>
							<c:forEach var="r" items="${recordList}">
								<tr>
									<td><fmt:formatDate value="${r.createdAt}"
											pattern="dd/MM/yyyy HH:mm" /></td>
									<td>${r.doctorName}</td>
									<td>${r.appointmentDate}</td>
									<td>${r.symptoms}</td>
									<td>${r.diagnosis}</td>
									<td>${r.medicine}</td>
									<td><fmt:formatDate value="${r.nextAppointment}"
											pattern="dd/MM/yyyy" /></td>

									<td><c:choose>
											<c:when test="${not empty r.pdfResult}">
												<a href="${pageContext.request.contextPath}/${r.pdfResult}"
													target="_blank" class="btn btn-outline-success btn-pdf">
													📄 Xem PDF </a>
											</c:when>
											<c:otherwise>
												<span class="text-muted">Chưa có</span>
											</c:otherwise>
										</c:choose></td>
								</tr>
							</c:forEach>
						</tbody>

					</table>
				</div>
			</c:if>

		</div>
	</div>

</body>
</html>
