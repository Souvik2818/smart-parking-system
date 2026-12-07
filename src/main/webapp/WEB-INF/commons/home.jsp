<!DOCTYPE html>
<head>
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>A&S Parking Services</title>
<meta content='width=device-width, initial-scale=1.0, shrink-to-fit=no'
	name='viewport' />
<!-- Fonts and icons -->
<script src="../assets/js/plugin/webfont/webfont.min.js"></script>
<script>
	WebFont.load({
		google : {
			"families" : [ "Lato:300,400,700,900" ]
		},
		custom : {
			"families" : [ "Flaticon", "Font Awesome 5 Solid",
					"Font Awesome 5 Regular", "Font Awesome 5 Brands",
					"simple-line-icons" ],
			urls : [ '../assets/css/fonts.min.css' ]
		},
		active : function() {
			sessionStorage.fonts = true;
		}
	});
</script>
<link rel="stylesheet" href="../assets/css/bootstrap.min.css">
<link rel="stylesheet" href="../assets/css/atlantis.css">
<link rel="stylesheet" href="../assets/css/custom.css">
<script src="../assets/js/core/jquery-3.5.1.min.js"></script>
<link rel="stylesheet"
	href="https://cdn.datatables.net/1.10.19/css/dataTables.bootstrap.min.css">
</head>
<body>
	<div class="wrapper sidebar_minimize">
		<!-- Main header start -->
		<%@include file="/WEB-INF/commons/header.jsp"%>
		<!-- Main header end -->
		<!-- Sidebar -->
		<%@include file="/WEB-INF/commons/leftnavbar.jsp"%>

		<div class="main-panel">

			<div class="content">
				<div class="panel-header bg-primary-gradient">
					<div class="page-inner py-3">
						<div
							class="d-flex align-items-left align-items-md-center flex-column flex-md-row">
							<div>
								<h2  id="manageDashboard" class="text-blue pb-2 fw-bold">Dashboard</h2>
							</div>
							
						</div>
					</div>
				</div>

				<div class="page-inner">
					<div class="row mt--2">
						<div class="col-md-12">
							<div class="card full-height">
								<div class="card-header">
									<h4 class="card-title"></h4>
									<div class="card-body">
										<div class="modalSpace1">
											<div class="container mt-4">
											    <div class="card shadow-lg rounded p-4 bg-light">
											        <div class="row align-items-center">
											            <div class="col-md-1 text-center">
											                <img src="/assets/img/profile.jpg" class="img-fluid rounded-circle" alt="Admin" width="60">
											            </div>
											            <div class="col-md-11">
											                <h4 class="mb-0">Welcome, <span class="text-primary">Souvik</span> </h4>
											                <p class="text-muted mb-0">You have full access to Manage Slots, bookings, and users.</p>
															
											            </div>
											        </div>
											    </div>
											</div>
											<div class="container mt-4">
											    <div class="row">
											  
											      <!-- Users Card -->
											      <div class="col-md-4">
											        <div class="card text-white bg-primary mb-3">
											          <div class="card-body d-flex align-items-center justify-content-between">
											            <div>
											              <h5 class="card-title text-white ">Total Users</h5>
											              <h3 id="userCount">0</h3>
											            </div>
											            <i class="fas fa-users fa-3x"></i>
											          </div>
											        </div>
											      </div>
											  
											      <!-- Rooms Card -->
											      <div class="col-md-4">
											        <div class="card text-white bg-success mb-3">
											          <div class="card-body d-flex align-items-center justify-content-between">
											            <div>
											              <h5 class="card-title">Total Parking Slots</h5>
											              <h3 id="roomCount">0</h3>
											            </div>
											           <i class="fas fa-parking fa-3x"></i>
											          </div>
											        </div>
											      </div>
											  
											      <!-- Bookings Card -->
											      <div class="col-md-4">
											        <div class="card text-white bg-warning mb-3">
											          <div class="card-body d-flex align-items-center justify-content-between">
											            <div>
											              <h5 class="card-title">Total Bookings</h5>
											              <h3 id="bookingCount">0</h3>
											            </div>
											            <i class="fas fa-calendar-check fa-3x"></i>
											          </div>
											        </div>
											      </div>
											  
											    </div>
											  </div>


											<script>
											$(document).ready(function() {
											    $.get("/getAllUsers", function(users) {
											        $("#userCount").text(users.length);
											    });

											    $.get("/getAllParking", function(rooms) {
											        $("#roomCount").text(rooms.length);
											    });

											    $.get("/getAllBookings", function(bookings) {
											        $("#bookingCount").text(bookings.length);
											    });
											});

											</script>

											<!-- Add styles for seats -->
											<style>
											.seat {
											    display: inline-block;
											    width: 60px;
											    height: 60px;
											    margin: 10px;
											    text-align: center;
											    line-height: 60px;
											    border-radius: 10px;
											    cursor: pointer;
											    font-size: 30px;
											}

											.seat.available {
											    background-color: #28a745;  /* Green for available rooms */
											    color: white;
											}

											.seat.booked {
											    background-color: #6c757d;  /* Grey for booked rooms */
											    color: white;
											}

											.seat.selected {
											    background-color: rgb(27, 27, 30);
											    color: white;
											}
											</style>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>

				</div>

			</div>

		</div>
	</div>
</body>
<script src="../assets/coustomjs/manageData.js"></script>

<script src="../assets/js/core/popper.min.js"></script>
<script src="../assets/js/core/bootstrap.min.js"></script>
<!-- jQuery UI -->
<script
	src="../assets/js/plugin/jquery-ui-1.12.1.custom/jquery-ui.min.js"></script>
<script
	src="../assets/js/plugin/jquery-ui-touch-punch/jquery.ui.touch-punch.min.js"></script>

<!-- jQuery Scrollbar -->
<script
	src="../assets/js/plugin/jquery-scrollbar/jquery.scrollbar.min.js"></script>

<!-- Atlantis JS -->
<script src="../assets/js/atlantis.min.js"></script>

<script
	src="https://cdn.datatables.net/1.10.19/js/jquery.dataTables.min.js"></script>
<script
	src="https://cdn.datatables.net/1.10.19/js/dataTables.bootstrap.min.js"></script>

   <script>
        function logoutAndRedirect() {

            
            // Perform logout actions here if needed
            
            // Redirect to homepage
            window.location.href = '/user/logout';

        }
    </script>

<!-- Data Table End-->
<!-- navbar -->