<%@page import="com.entity.TinTuc"%>
<%@include file="GiaoDien/allCss.jsp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
TinTuc t = (TinTuc) request.getAttribute("tin");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%=t.getTieuDe()%></title>

<style>
body {
	background: linear-gradient(180deg, #f3fbff, #ffffff);
	font-family: "Poppins", sans-serif;
}

.detail-wrapper {
	max-width: 1000px;
	margin: 60px auto;
	background: #fff;
	border-radius: 18px;
	padding: 50px 60px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.08);
}

.detail-title {
	font-size: 36px;
	font-weight: 800;
	color: #0a58ca;
	line-height: 1.3;
	margin-bottom: 15px;
}

.detail-meta {
	color: #6c757d;
	font-size: 14px;
	margin-bottom: 25px;
}

.detail-img {
	width: 100%;
	margin: 30px 0;
	border-radius: 14px;
	box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

.detail-content {
	font-size: 18px;
	line-height: 1.9;
	color: #333;
}

.detail-content .lead {
	font-size: 20px;
	font-weight: 500;
	color: #222;
}

.detail-content h2 {
	margin-top: 45px;
	margin-bottom: 18px;
	color: #0b8f6a;
	font-weight: 700;
	font-size: 26px;
	border-left: 5px solid #0b8f6a;
	padding-left: 12px;
}

.content-img {
	width: 100%;
	margin: 35px 0;
	border-radius: 12px;
	box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

.detail-content ul {
	padding-left: 22px;
	margin-top: 10px;
}

.detail-content li {
	margin-bottom: 8px;
}

.detail-content blockquote {
	border-left: 6px solid #0b8f6a;
	background: #f3fff9;
	padding: 22px 26px;
	font-style: italic;
	margin: 40px 0;
	border-radius: 10px;
	color: #055a42;
}

.end-note {
	font-style: italic;
	color: #666;
	margin-top: 40px;
	padding-top: 20px;
	border-top: 1px dashed #ccc;
}

.back-btn {
	display: inline-block;
	margin-top: 35px;
	padding: 12px 28px;
	border-radius: 30px;
	background: linear-gradient(90deg, #0b8f6a, #00b389);
	color: white;
	font-weight: 600;
	text-decoration: none;
	transition: 0.3s;
}

.back-btn:hover {
	transform: translateY(-2px);
	color: #fff;
	background: linear-gradient(90deg, #00b389, #0b8f6a);
}

@media (max-width: 768px) {
	.detail-wrapper {
		padding: 30px 25px;
	}
	.detail-title {
		font-size: 28px;
	}
}
</style>

</head>
<body>

	<%@include file="GiaoDien/navbar.jsp"%>

	<div class="detail-wrapper">

		<h1 class="detail-title"><%=t.getTieuDe()%></h1>

		<img src="<%=t.getAnhDaiDien()%>" class="detail-img">

		<div class="detail-content">
			<%=t.getNoiDung()%>
		</div>

		<a href="index.jsp#news" class="back-btn">← Quay lại trang chủ</a>

	</div>

	<%@include file="GiaoDien/footer.jsp"%>

</body>
</html>
