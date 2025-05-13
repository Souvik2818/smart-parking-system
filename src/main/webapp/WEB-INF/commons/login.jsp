<html lang="en">
<link rel="stylesheet" href="../assets/css/login.css">
<script src="https://code.jquery.com/jquery-3.2.1.min.js"></script>
<link rel="stylesheet" href="../assets/css/bootstrap.min.css">
<script src="../assets/js/core/bootstrap.min.js"></script>
</head>
<body>
	<div class="container">
		<div class="row">
			<div class="col-md-8 offset-md-2">
				<div class="login-form">
					<!-- 	<form> -->
					<div class="form-group">
						<label for="exampleInputEmail1">Role </label> <select
							class="form-control" id="role">
							<option selected>Select UserType</option>
							<option value="ADMIN">ADMIN</option>
							<option value="USER">USER</option>
						</select>
					</div>
					<div class="form-group">
						<label for="exampleInputEmail1">Enter Your E-mail </label> <input
							type="email" class="form-control" id="username"
							aria-describedby="emailHelp" placeholder="Enter UserName">
						<small id="emailHelp" class="form-text text-muted">We'll
							never share your email with anyone else.</small>
					</div>
					<div class="form-group">
						<label for="exampleInputPassword1">Password</label> <input
							type="password" class="form-control" id="password"
							placeholder="Password">
					</div>
					<div>
						<button type="submit" class="btn btn-primary" id='loginbtn'>Submit</button>
					</div>
					<div style="padding-top: 13px;">
						<button type="submit" class="btn btn-success" id='usersignup'>
							SIGNUP</button>
					</div>

					<!-- </form> -->
					<div class="forgot">
						<a href="#">Forgot your password?</a>
					</div>
				</div>

			</div>
		</div>
	</div>
</body>


<script>

$("#usersignup").click(function() {

 	$(".modalSpace").load("/addUser", function() {
	 	let res=$("#addUser").modal();
		$("#btnSave").click(function() {
			
			if(addUserValidation()){
				saveUser();
			}
			
		});  
		
	}); 
});



//Email validation
function validateEmail(email) {
    var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/; 
    return emailRegex.test(email);
}


	$(function() {
		$(".btn").click(function() {
			$(".form-signin").toggleClass("form-signin-left");
			$(".form-signup").toggleClass("form-signup-left");
			$(".frame").toggleClass("frame-long");
			$(".signup-inactive").toggleClass("signup-active");
			$(".signin-active").toggleClass("signin-inactive");
			$(".forgot").toggleClass("forgot-left");
			$(this).removeClass("idle").addClass("active");
		});
	});

	$(function() {
		$(".btn-signup").click(function() {
			$(".nav").toggleClass("nav-up");
			$(".form-signup-left").toggleClass("form-signup-down");
			$(".success").toggleClass("success-left");
			$(".frame").toggleClass("frame-short");
		});
	});

	$(function() {
		$(".btn-signin").click(function() {
			$(".btn-animate").toggleClass("btn-animate-grow");
			$(".welcome").toggleClass("welcome-left");
			$(".cover-photo").toggleClass("cover-photo-down");
			$(".frame").toggleClass("frame-short");
			$(".profile-photo").toggleClass("profile-photo-down");
			$(".btn-goback").toggleClass("btn-goback-up");
			$(".forgot").toggleClass("forgot-fade");
		});
	});
</script>

<script type="text/javascript">

function loginValidation() {
	if ($("#role").val() == "Select UserType") {
	    alert("Please Select Role");
	    return false;
	  }

	if ($("#username").val() == "") {
	    alert("Please Provide Your E-mail");
	    return false;
	  }

	if ($("#password").val() == "") {
	    alert("Please Provide password");
	    return false;
	  }

	  return true;
}


	$("#loginbtn").click(function() {	
	
		if(loginValidation()){

		var reqData = {
			role : $("#role").val(),
			userName : $("#username").val(),
			password : $("#password").val()
		}
		console.log(JSON.stringify(reqData));
		$.ajax({
			type : "POST",
			url : "login",
			cache : false,
			dataType : "json",
			data : JSON.stringify(reqData),
			contentType : 'application/json',
			success : function(response) {
				console.log(JSON.stringify(response));
				localStorage.setItem("userId", response.id);
				localStorage.setItem("role", response.role);
				localStorage.setItem("userName", response.userName);
				localStorage.setItem("profilePicture", response.profilePicture);
								
				if($("#role").val()=='ADMIN'){
					var surl = '<%=request.getContextPath()%>/home';
	                window.location.replace(surl);
					}

				if($("#role").val()=='USER'){
					var surl = '<%=request.getContextPath()%>/user/home';
	                window.location.replace(surl);
				}

			},
			error : function(xhr, status, error) {
				alert('Please Provide Valid Credentials');
				var surl = '<%=request.getContextPath()%>/';
				window.location.replace(surl);
			}
		});

	}

	});

</script>

<div class="modalSpace"></div>
<script
	src="<%=request.getContextPath()%>/assets/coustomjs/manageUsers.js"></script>