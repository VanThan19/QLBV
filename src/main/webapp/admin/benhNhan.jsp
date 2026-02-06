<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.entity.CuocHen"%>
<%@page import="java.util.List"%>
<%@page import="com.conn.DBConnect"%>
<%@page import="com.dao.CuocHenDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="../GiaoDien/allCss.jsp"%>
<style>
body {
	background: linear-gradient(#f5fffb, #effff8);
}

.card-premium {
	background: #ffffff;
	border-radius: 18px;
	padding: 25px;
	margin: 20px;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
	border: none;
}

.table-title {
	font-size: 30px;
	font-weight: 700;
	text-align: center;
	color: #0b8f6a;
	margin-bottom: 20px;
}

.table {
	border-radius: 12px;
	overflow: hidden;
}

.table thead {
	background: #0b8f6a;
	color: white;
	font-size: 16px;
}

.table tbody tr {
	transition: 0.25s ease;
}

.table tbody tr:hover {
	background: #e9fff7;
}

tbody th {
	font-weight: 600;
	color: #066f52;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<div class="card-premium">
		<p class="table-title">Chi Tiết Bệnh Nhân</p>

		<table class="table table-bordered align-middle">
			<thead>
				<tr>
					<th>Họ Và Tên</th>
					<th>Giới Tính</th>
					<th>Tuổi</th>
					<th>Ngày Hẹn</th>
					<th>Email</th>
					<th>Số ĐT</th>
					<th>Bệnh Tật</th>
					<th>Tên Bác Sĩ</th>
					<th>Địa Chỉ</th>
					<th>Trạng Thái</th>
				</tr>
			</thead>

			<tbody>
				<%
				CuocHenDAO dao = new CuocHenDAO(DBConnect.getConn());
				DoctorDAO dao2 = new DoctorDAO(DBConnect.getConn());
				List<CuocHen> list = dao.getAllCuocHen();

				for (CuocHen h : list) {
					Doctor d = dao2.getDoctorById(h.getDoctorId());
				%>

				<tr>
					<th><%=h.getFullName()%></th>
					<td><%=h.getGioiTinh()%></td>
					<td><%=h.getAge()%></td>
					<td><%=h.getNgayHen()%></td>
					<td><%=h.getEmail()%></td>
					<td><%=h.getSdt()%></td>
					<td><%=h.getBenhTat()%></td>
					<td><%=d.getFullName()%></td>
					<td><%=h.getDiaChi()%></td>
					<td><%=h.getTrangThai()%></td>
				</tr>

				<%
				}
				%>
			</tbody>
		</table>

	</div>

</body>
</html>