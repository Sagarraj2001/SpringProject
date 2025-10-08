<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Signup</title>
<style type="text/css">
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: "Poppins", sans-serif;
	background: linear-gradient(135deg, #6a11cb, #2575fc);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.container {
	background-color: #ffffff;
	padding: 40px 35px;
	border-radius: 15px;
	box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
	width: 380px;
	transition: transform 0.3s ease;
}

.container:hover {
	transform: translateY(-5px);
}

h2 {
	text-align: center;
	color:black;
	font-size: 26px;
	margin-bottom: 25px;
	letter-spacing: 1px;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: 600;
	color:black;
}

input[type="text"], input[type="number"], input[type="date"] {
	width: 100%;
	padding: 12px;
	margin-top: 8px;
	border-radius: 8px;
	border: 1px solid #ccc;
	outline: none;
	font-size: 14px;
	transition: all 0.3s ease;
}

input:focus {
	border-color: #2575fc;
	box-shadow: 0 0 6px rgba(37, 117, 252, 0.3);
}

button {
	width: 100%;
	padding: 12px;
	background: linear-gradient(135deg, #6a11cb, #2575fc);
	border: none;
	color: white;
	border-radius: 8px;
	font-size: 16px;
	margin-top: 25px;
	cursor: pointer;
	font-weight: 600;
	transition: background 0.3s ease, transform 0.2s ease;
}

button:hover {
	background: linear-gradient(135deg, #2575fc, #6a11cb);
	transform: translateY(-2px);
}

@media ( max-width : 480px) {
	.container {
		width: 90%;
		padding: 25px 20px;
	}
	h2 {
		font-size: 22px;
	}
}
</style>
</head>
<body>

	<div class="container">
		<h2>Employee Leave Form </h2>
		<form action="submitLeave" method="post">
			<label for="">Employee Id</label> 
			<input type="number" id="id" name="eid" placeholder="enter id" required>
			<label for="leavetype">Leave Type</label> 
			<input type="text" id="leave" name="leave" placeholder="leave type" required>
			<label for="startDate">Start Date</label> 
			<input type="date" id="date" name="sDate" placeholder="start Date" required>
			<label for="EndDate">End Date</label> 
			<input type="date" id="date" name="eDate" placeholder="end Date" required>
			<label for="reason">Reason</label> 
			<input type="text" id="reason" name="reason" placeholder="give reason" required>
			<button type="submit">Submit</button>
		</form>
	</div>

</body>
</html>
