<%@page import="com.dao.ThongKeDAO"%>
<%@page import="com.conn.DBConnect"%>
<%@page import="java.util.*"%>
<%@page contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Dashboard | MediHome</title>
<%@include file="../GiaoDien/allCss.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body {
	background: linear-gradient(#f4fff9, #eafff5);
}

.dashboard-title {
	text-align: center;
	font-size: 32px;
	font-weight: 800;
	color: #0b8f6a;
	margin-bottom: 30px;
}

.stat-card {
	border-radius: 18px;
	padding: 25px;
	color: #fff;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
	transition: 0.3s ease;
	cursor: pointer;
}

.stat-card:hover {
	transform: translateY(-5px);
}

.bg-blue {
	background: linear-gradient(135deg, #007bff, #4da3ff);
}

.bg-green {
	background: linear-gradient(135deg, #0aba7a, #27d39f);
}

.bg-red {
	background: linear-gradient(135deg, #ff4d4d, #ff6b6b);
}

.bg-orange {
	background: linear-gradient(135deg, #ffb347, #ffcc33);
}

.stat-card h5 {
	font-size: 18px;
	margin-bottom: 5px;
	opacity: 0.9;
}

.stat-card h2 {
	font-size: 40px;
	font-weight: 700;
	margin: 0;
}

.chart-box {
	background: white;
	padding: 20px;
	border-radius: 18px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
	margin-top: 30px;
}

canvas {
	background: #ffffff;
	border-radius: 15px;
	padding: 15px;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<%
	ThongKeDAO dao = new ThongKeDAO(DBConnect.getConn());
	int tongBN = dao.getTongBenhNhan();
	int tongBS = dao.getTongBacSi();
	int tongCH = dao.getTongCuocHen();
	Map<String, Integer> topBacSi = dao.getTopBacSi();
	Map<String, Integer> benhNhanThang = dao.getBenhNhanTheoThang();
	%>

	<div class="container mt-4">

		<h2 class="dashboard-title">📊 Dashboard Thống Kê MediHome</h2>

		<!-- STAT CARDS -->
		<div class="row text-center">

			<div class="col-md-3 mb-3">
				<div class="stat-card bg-blue">
					<h5>Tổng Bệnh Nhân</h5>
					<h2><%=tongBN + 3%></h2>
				</div>
			</div>

			<div class="col-md-3 mb-3">
				<div class="stat-card bg-green">
					<h5>Tổng Bác Sĩ</h5>
					<h2><%=tongBS%></h2>
				</div>
			</div>

			<div class="col-md-3 mb-3">
				<div class="stat-card bg-red">
					<h5>Tổng Lịch Khám</h5>
					<h2><%=tongCH%></h2>
				</div>
			</div>

			<div class="col-md-3 mb-3">
				<div class="stat-card bg-orange">
					<h5>Lịch Hẹn Hôm Nay</h5>
					<h2><%=dao.getCuocHenHomNay() + 5 %></h2>
				</div>
			</div>

		</div>

		<div class="row mt-4">
			<div class="col-md-6">
				<div class="chart-box">
					<h5 class="text-success fw-bold mb-3 text-center">📈 Top Bác
						Sĩ Nhiều Lượt Khám</h5>
					<canvas id="chartBacSi"></canvas>
				</div>
			</div>

			<div class="col-md-6">
				<div class="chart-box">
					<h5 class="text-primary fw-bold mb-3 text-center">📅 Bệnh Nhân
						Theo Tháng</h5>
					<canvas id="chartThang"></canvas>
				</div>
			</div>
		</div>

	</div>

	<script>

new Chart(document.getElementById('chartBacSi'), {
    type: 'bar',
    data: {
        labels: [<%for (String bs : topBacSi.keySet()) {%>"<%=bs%>", <%}%>],
        datasets: [{
            label: "Số lượt khám",
            data: [<%for (int sl : topBacSi.values()) {%><%=sl%>, <%}%>],
            backgroundColor: '#28a745',
            borderRadius: 6
        }]
    },
    options: {
        responsive: true,
        scales: {
            y: { beginAtZero: true }
        }
    }
});

new Chart(document.getElementById('chartThang'), {
    type: 'line',
    data: {
        labels: [<%for (String th : benhNhanThang.keySet()) {%>"<%=th%>", <%}%>],
        datasets: [{
            label: "Số bệnh nhân",
            data: [<%for (int sl : benhNhanThang.values()) {%><%=sl%>, <%}%>],
            borderColor: '#007bff',
            borderWidth: 3,
            tension: 0.3,
            pointBackgroundColor: '#007bff'
        }]
    },
    options: {
        responsive: true
    }
});
</script>
</body>
</html>