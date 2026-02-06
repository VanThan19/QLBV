<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!-- 🔒 CHẶN TRUY CẬP TRỰC TIẾP -->
<c:if test="${empty sessionScope.userObj}">
    <c:redirect url="users_login.jsp"/>
</c:if>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hồ Sơ Cá Nhân</title>
<%@include file="GiaoDien/allCss.jsp"%>

<style>
.avatar {
    width: 150px;
    height: 150px;
    border-radius: 50%;
    border: 3px solid #28a745;
    object-fit: cover;
}
</style>

<script>
function onlyNumber(input){
    input.value = input.value.replace(/[^0-9]/g,'');
}
</script>
</head>
<body>

<%@include file="GiaoDien/navbar.jsp"%>

<div class="container p-4">
    <h3>Hồ Sơ Cá Nhân</h3>

    <c:if test="${not empty succMsg}">
        <div class="alert alert-success">${succMsg}</div>
        <c:remove var="succMsg" scope="session"/>
    </c:if>

    <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger">${errorMsg}</div>
        <c:remove var="errorMsg" scope="session"/>
    </c:if>

    <hr>

    <div class="text-center mb-3">
        <img class="avatar"
             src="${pageContext.request.contextPath}/${empty profile.avatar ? 'images/default-avatar.png' : profile.avatar}">
    </div>

    <form action="${pageContext.request.contextPath}/uploadAvatar"
          method="post" enctype="multipart/form-data">
        <input type="hidden" name="userId" value="${sessionScope.userObj.id}">
        <input type="file" name="avatar" class="form-control" accept="image/*" required>
        <button class="btn btn-success mt-2">Cập nhật ảnh</button>
    </form>

    <hr>

    <!-- Update profile -->
    <form action="${pageContext.request.contextPath}/updateProfile" method="post">
        <input type="hidden" name="userId" value="${sessionScope.userObj.id}">

        <label>Giới tính</label>
        <input type="text" name="gender" class="form-control" value="${profile.gender}">

        <label>Số điện thoại</label>
        <input type="text" name="phone" class="form-control"
               value="${profile.phone}"
               maxlength="11"
               pattern="[0-9]{9,11}"
               inputmode="numeric"
               oninput="onlyNumber(this)">

        <label>Địa chỉ</label>
        <input type="text" name="address" class="form-control" value="${profile.address}">

        <label>Bảo hiểm y tế</label>
        <input type="text" name="insurance" class="form-control" value="${profile.insuranceNumber}">

        <label>Ngày sinh</label>
        <input type="date" name="dob" class="form-control" value="${profile.dob}">

        <button class="btn btn-success mt-3">Lưu thay đổi</button>
    </form>
</div>

</body>
</html>
