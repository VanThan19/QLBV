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
body {
	background: linear-gradient(#f5fffb, #effff8);
}

.form-box {
	background: #ffffff;
	padding: 35px 40px;
	border-radius: 20px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
	margin-top: 30px;
	transition: 0.3s ease;
}

.form-box:hover {
	transform: translateY(-3px);
}

.form-title {
	font-size: 28px;
	font-weight: 700;
	color: #0b8f6a;
	text-align: center;
	margin-bottom: 25px;
}

.form-label {
	font-weight: 600;
	color: #087f5b;
}

.form-control {
	border-radius: 10px;
	padding: 10px 15px;
	height: 46px;
	border: 1px solid #cdeee5;
	transition: 0.25s ease;
}

.form-control:focus {
	border-color: #0b8f6a;
	box-shadow: 0 0 8px rgba(11, 143, 106, 0.3);
}

.btn-update {
	width: 100%;
	background: #0b8f6a;
	border: none;
	padding: 12px;
	font-size: 18px;
	font-weight: 600;
	border-radius: 10px;
	color: white;
	transition: 0.3s ease;
}

.btn-update:hover {
	background: #087f56;
	transform: translateY(-2px);
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<div class="col-md-4 offset-md-4">
		<div class="form-box">

			<p class="form-title">✏️ Edit Doctor</p>

			<c:if test="${not empty errorMsg}">
				<p class="text-center text-danger fs-5">${errorMsg}</p>
				<c:remove var="errorMsg" scope="session" />
			</c:if>

			<c:if test="${not empty succMsg}">
				<p class="text-center text-success fs-5">${succMsg}</p>
				<c:remove var="succMsg" scope="session" />
			</c:if>

			<%
			int id = Integer.parseInt(request.getParameter("id"));
			DoctorDAO dao2 = new DoctorDAO(DBConnect.getConn());
			Doctor d = dao2.getDoctorById(id);
			%>

			<form action="../updateDoctor" method="post">
				<label class="form-label">Họ Và Tên</label>
				 <input type="text" name="fullName" class="form-control mb-3"
					value="<%=d.getFullName()%>" required /> 
					<label class="form-label">Ngày Sinh</label> <input type="date" name="dob" class="form-control mb-3"
					value="<%=d.getDob()%>" required /> 
					<label class="form-label">Trình Độ Chuyên Môn</label> <input type="text" name="qualification"
					class="form-control mb-3" value="<%=d.getQualification()%>"
					required />
					 <label class="form-label">Chuyên Khoa</label> 
					 <select name="chuyenKhoa" class="form-control mb-3" required>
					<option selected><%=d.getChuyenKhoa()%></option>
					<%
					ChuyenKhoaDAO dao = new ChuyenKhoaDAO(DBConnect.getConn());
					List<BacSiChuyenKhoa> list = dao.getAllSpec();
					for (BacSiChuyenKhoa ck : list) {
					%>
					<option><%=ck.getTenChuyenKhoa()%></option>
					<%
					}
					%>
				</select> 
				<label class="form-label">Email</label> 
				<input type="email" name="email" class="form-control mb-3" value="<%=d.getEmail()%>"
					required /> 
					<label class="form-label">Số Điện Thoại</label> 
					<input type="text" name="mobno" class="form-control mb-3"
					value="<%=d.getMobNo()%>" required maxlength="11"
					pattern="[0-9]{9,11}" inputmode="numeric"
					title="Số điện thoại chỉ được nhập số (9–11 chữ số)"
					oninput="this.value=this.value.replace(/[^0-9]/g,'')" /> 
					<label class="form-label">Password</label> 
					<input type="password" name="password" class="form-control mb-4"
					value="<%=d.getPassword()%>" required /> 
					<input type="hidden" name="id" value="<%=d.getId()%>" />
				<button class="btn-update">Cập Nhật</button>

			</form>

		</div>
	</div>

</body>
</html>