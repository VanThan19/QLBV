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
<title>Thêm Bác Sĩ</title>
<%@include file="../GiaoDien/allCss.jsp"%>

<style>

body {
    background: linear-gradient(#f0fffa, #eafff4);
    font-family: "Poppins", sans-serif;
}

.page-wrapper {
    width: 90%;
    max-width: 1400px;
    margin: 50px auto;
    display: flex;
    justify-content: space-between;
    gap: 40px;
}

.form-container {
    flex: 1.2;
    background: #ffffff;
    border-radius: 20px;
    padding: 40px 45px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
}

.form-title {
    text-align: center;
    font-size: 30px;
    font-weight: 700;
    color: #0b8f6a;
    margin-bottom: 25px;
}

.form-label {
    font-weight: 600;
    color: #0b8f6a;
    margin-top: 10px;
}

.form-control {
    border-radius: 12px;
    padding: 10px 15px;
    height: 45px;
    border: 1px solid #cdeee5;
    transition: 0.25s;
}

.form-control:focus {
    border-color: #0b8f6a;
    box-shadow: 0 0 8px rgba(11, 143, 106, 0.3);
}

.btn-submit {
    width: 100%;
    background: #0b8f6a;
    border: none;
    padding: 12px;
    font-size: 18px;
    font-weight: 600;
    margin-top: 20px;
    border-radius: 10px;
    color: white;
    transition: 0.3s ease;
}

.btn-submit:hover {
    background: #087f56;
    transform: translateY(-2px);
}

.form-image {
    flex: 1;
    display: flex;
    justify-content: center;
}

.form-image img {
    width: 100%;
    max-width: 500px;
    border-radius: 18px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.12);
    object-fit: cover;
}

@media(max-width: 992px) {
    .page-wrapper {
        flex-direction: column;
        text-align: center;
    }
}
</style>

</head>
<body>

<%@include file="navbar.jsp"%>

<div class="page-wrapper">

    <div class="form-container">

        <p class="form-title">➕ Thêm Bác Sĩ</p>

        <c:if test="${not empty errorMsg}">
            <div class="alert alert-danger text-center">${errorMsg}</div>
            <c:remove var="errorMsg" scope="session"/>
        </c:if>

        <c:if test="${not empty succMsg}">
            <div class="alert alert-success text-center">${succMsg}</div>
            <c:remove var="succMsg" scope="session"/>
        </c:if>

        <form action="../addDoctor" method="post">

            <label class="form-label">Họ Và Tên</label>
            <input type="text" name="fullName" required class="form-control"/>

            <label class="form-label">Ngày Sinh</label>
            <input type="date" name="dob" required class="form-control"/>

            <label class="form-label">Trình Độ Chuyên Môn</label>
            <input type="text" name="qualification" required class="form-control"/>

            <label class="form-label">Chuyên Khoa</label>
            <select name="chuyenKhoa" class="form-control" required>
                <option value="">-- Chọn chuyên khoa --</option>

                <%
                    ChuyenKhoaDAO dao = new ChuyenKhoaDAO(DBConnect.getConn());
                    List<BacSiChuyenKhoa> list = dao.getAllSpec();
                    for (BacSiChuyenKhoa bs : list) {
                %>
                <option><%= bs.getTenChuyenKhoa() %></option>
                <% } %>
            </select>

            <label class="form-label">Email</label>
            <input type="email" name="email" required class="form-control"/>

            <label class="form-label">Số Điện Thoại</label>
            <input type="number" name="mobno" required class="form-control"/>

            <label class="form-label">Password</label>
            <input type="password" name="password" required class="form-control"/>

            <button class="btn-submit">Thêm Bác Sĩ</button>

        </form>
    </div>

    <div class="form-image">
        <img src="../images/bacsidaumat.png" alt="Doctor Illustration">
    </div>

</div>

</body>
</html>
