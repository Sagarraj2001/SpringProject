<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Details</title>
<style>
body {
	font-family: Arial, Helvetica, sans-serif;
	background: linear-gradient(135deg, #6a11cb, #2575fc);
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh; 
	margin: 0;
}

.card {
	background-color: #ffffff;
	padding: 30px 50px;
	border-radius: 10px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
	text-align: center;
	min-width: 300px;
}

h2 {
	color: #333333;
	margin-bottom: 20px;
	font-size: 28px;
}

p {
	font-size: 18px;
	color: #555555;
	margin: 10px 0;
}

strong {
	color: #000000;
}
</style>
</head>
<body>
	<div class="card">
		<h2>Leave Details Submitted</h2>
		<p>
			<strong>Leave Reason</strong> ${reason}
		</p>
		<p>
			<strong>Start Date:</strong> ${sDate}
		</p>
		<p>
			<strong>End Date:</strong> ${eDate}
		</p>
		<p>
			<strong>Leave Type:</strong> ${leave}
		</p>
	</div>
</body>
</html>
