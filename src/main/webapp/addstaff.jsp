<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Registration</title>
<link rel="stylesheet" type="text/css" href="CSS/addform.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
</head>
<body>

	<div class="container">
		<div class="form-box login">
			<form method="post" action="AddStaffServlet">
				<h1>Staff Registration</h1>
				<br>
				<div class="input-box">
					<input type="text" id="sfname" name="sfname" placeholder="First name" required>
				</div>
				<div class="input-box">
					<input type="text" id="slname" name="slname" placeholder="Last name" required>
				</div>
				<div class="input-box">
					<input type="email" id="email" name="email" placeholder="E-mail" required>
				</div>
				<div class="input-box">
					<input type="password" id="password" name="password" placeholder="Password" required>
				</div>
				<div class="input-box">
					<select id="role" name="role" required>
						<option value="" disabled selected>Select Role</option>
						<option value="customeragent">Customer Agent</option>
						<option value="doctor">Doctor</option>
					</select>
				</div>
				<br>
				<button type="submit" class="btn">Submit</button>
			</form>
		</div>
	</div>

</body>
</html>
