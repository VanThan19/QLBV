<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.entity.BacSiChuyenKhoa"%>
<%@page import="java.util.List"%>
<%@page import="com.conn.DBConnect"%>
<%@page import="com.dao.ChuyenKhoaDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="../GiaoDien/allCss.jsp"%>
<style>
.card-premium {
	background: #ffffff;
	border-radius: 18px;
	padding: 25px;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
	border: none;
}

.table-title {
	font-size: 30px;
	font-weight: 700;
	color: #0b8f6a;
	text-align: center;
	margin-bottom: 20px;
}

.table {
	border-radius: 10px;
	overflow: hidden;
}

.table thead {
	background: #0b8f6a;
	color: white;
}

.table tbody tr {
	transition: 0.2s ease;
}

.table tbody tr:hover {
	background: #e9fff6;
	cursor: pointer;
}

.btn-edit {
	background: #087f56;
	color: white;
	font-weight: 600;
}

.btn-edit:hover {
	background: #066746;
}

.btn-delete {
	background: #e74c3c;
	color: white;
	font-weight: 600;
}

.btn-delete:hover {
	background: #c0392b;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<div class="card-premium">
		<p class="table-title">Chi Tiết Bác Sĩ</p>

		<c:if test="${not empty errorMsg}">
			<p class="fs-4 text-center text-danger">${errorMsg}</p>
			<c:remove var="errorMsg" scope="session" />
		</c:if>

		<c:if test="${not empty succMsg}">
			<p class="fs-4 text-center text-success">${succMsg}</p>
			<c:remove var="succMsg" scope="session" />
		</c:if>

		<table class="table table-bordered align-middle">
			<thead>
				<tr>
					<th>Họ Tên</th>
					<th>Ngày Sinh</th>
					<th>Trình Độ</th>
					<th>Chuyên Khoa</th>
					<th>Email</th>
					<th>Số ĐT</th>
					<th style="width: 140px;">Hoạt Động</th>
				</tr>
			</thead>

			<tbody>
				<%
				DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
				List<Doctor> list = dao.getAllDoctor();
				for (Doctor d : list) {
				%>
				<tr>
					<td><%=d.getFullName()%></td>
					<td><%=d.getDob()%></td>
					<td><%=d.getQualification()%></td>
					<td><%=d.getChuyenKhoa()%></td>
					<td><%=d.getEmail()%></td>
					<td><%=d.getMobNo()%></td>

					<td><a href="edit_doctor.jsp?id=<%=d.getId()%>"
						class="btn btn-sm btn-edit me-1"> <i class="fas fa-edit"></i>
							Edit
					</a> <a href="../deleteDoctor?id=<%=d.getId()%>"
						onclick="return confirm('Bạn có chắc chắn muốn xóa bác sĩ này không?');"
						class="btn btn-sm btn-delete"> <i class="fas fa-trash-alt"></i>
							Delete
					</a></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</div>

</body>
</html>