<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>
<style type="text/css">
body {
	background: linear-gradient(135deg, #6a11cb, #2575fc);
	text-align: center;
}

h1 {
	color: red;
	font-size: 50px;
}

p {
	color: white;
	font-size: 30px;
}
</style>
</head>
<body>
	<h1>Employee Details</h1>
	<p>Name : ${eName}</p>
	<p>Id : ${eid}</p>
	<p>Salary : ${eSalary}</p>
</body>
</html>